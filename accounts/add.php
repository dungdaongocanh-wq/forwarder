<?php
require_once '../config/database.php';
checkLogin();
checkAdmin();

$error = '';
$conn = getDBConnection();
$suppliers = $conn->query("SELECT id, short_name, supplier_name FROM suppliers WHERE status='active' ORDER BY short_name");

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $username    = trim($_POST['username']);
    $password    = $_POST['password'];
    $confirm_password = $_POST['confirm_password'];
    $full_name   = trim($_POST['full_name']);
    $email       = trim($_POST['email']);
    $role        = $_POST['role'];
    $status      = $_POST['status'];
    $supplier_id = ($role === 'staff' && !empty($_POST['supplier_id']))
                   ? intval($_POST['supplier_id']) : null;

    if (empty($username) || empty($password) || empty($full_name)) {
        $error = 'Vui lòng nhập đầy đủ thông tin bắt buộc!';
    } elseif ($password !== $confirm_password) {
        $error = 'Mật khẩu xác nhận không khớp!';
    } elseif (strlen($password) < 6) {
        $error = 'Mật khẩu phải có ít nhất 6 ký tự!';
    } else {
        $stmt = $conn->prepare("SELECT id FROM accounts WHERE username = ?");
        $stmt->bind_param("s", $username);
        $stmt->execute();
        if ($stmt->get_result()->num_rows > 0) {
            $error = 'Tên đăng nhập đã tồn tại!';
        } else {
            $stmt = $conn->prepare("INSERT INTO accounts (username, password, full_name, email, role, status, supplier_id, created_by) VALUES (?, MD5(?), ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssssssii", $username, $password, $full_name, $email, $role, $status, $supplier_id, $_SESSION['user_id']);
            if ($stmt->execute()) {
                header("Location: index.php?success=added");
                exit();
            } else {
                $error = 'Có lỗi xảy ra: ' . $conn->error;
            }
        }
        $stmt->close();
    }
}
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm Tài khoản - Forwarder System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="../dashboard.php"><i class="bi bi-box-seam"></i> Forwarder System</a>
    </div>
</nav>
<div class="container mt-4">
    <div class="row">
        <div class="col-md-6 offset-md-3">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0"><i class="bi bi-plus-circle"></i> Thêm Tài khoản mới</h5>
                </div>
                <div class="card-body">
                    <?php if ($error): ?>
                        <div class="alert alert-danger"><?php echo $error; ?></div>
                    <?php endif; ?>
                    <form method="POST">
                        <div class="mb-3">
                            <label class="form-label">Tên đăng nhập <span class="text-danger">*</span></label>
                            <input type="text" name="username" class="form-control" required
                                   value="<?php echo isset($_POST['username']) ? htmlspecialchars($_POST['username']) : ''; ?>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" name="full_name" class="form-control" required
                                   value="<?php echo isset($_POST['full_name']) ? htmlspecialchars($_POST['full_name']) : ''; ?>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control"
                                   value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Mật khẩu <span class="text-danger">*</span></label>
                            <input type="password" name="password" class="form-control" required minlength="6">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Xác nhận mật khẩu <span class="text-danger">*</span></label>
                            <input type="password" name="confirm_password" class="form-control" required minlength="6">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Quyền</label>
                            <select name="role" class="form-select" id="roleSelect" onchange="toggleSupplier()">
                                <option value="user"  <?php echo (($_POST['role'] ?? '') == 'user')  ? 'selected' : ''; ?>>User (Nhân viên)</option>
                                <option value="staff" <?php echo (($_POST['role'] ?? '') == 'staff') ? 'selected' : ''; ?>>Staff (Nhân viên/NCC)</option>
                                <option value="admin" <?php echo (($_POST['role'] ?? '') == 'admin') ? 'selected' : ''; ?>>Admin (Quản trị viên)</option>
                            </select>
                        </div>
                        <!-- Chỉ hiện khi role = staff -->
                        <div class="mb-3" id="supplierWrap" style="display:none">
                            <label class="form-label">
                                <i class="bi bi-truck"></i> Liên kết Nhà cung cấp
                                <small class="text-muted">(tùy chọn)</small>
                            </label>
                            <select name="supplier_id" class="form-select">
                                <option value="">-- Không liên kết --</option>
                                <?php
                                $sup_selected = intval($_POST['supplier_id'] ?? 0);
                                while ($sup = $suppliers->fetch_assoc()): ?>
                                    <option value="<?php echo $sup['id']; ?>"
                                        <?php echo $sup_selected == $sup['id'] ? 'selected' : ''; ?>>
                                        <?php echo htmlspecialchars($sup['short_name'] . ' — ' . $sup['supplier_name']); ?>
                                    </option>
                                <?php endwhile; ?>
                            </select>
                            <small class="text-muted">
                                <i class="bi bi-info-circle"></i>
                                Nếu chọn, tài khoản này sẽ thấy được danh sách chi phí của NCC đó.
                            </small>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Trạng thái</label>
                            <select name="status" class="form-select">
                                <option value="active">Hoạt động</option>
                                <option value="inactive">Khóa</option>
                            </select>
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="index.php" class="btn btn-secondary"><i class="bi bi-arrow-left"></i> Quay lại</a>
                            <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Tạo tài khoản</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function toggleSupplier() {
    const role = document.getElementById('roleSelect').value;
    document.getElementById('supplierWrap').style.display = (role === 'staff') ? 'block' : 'none';
}
// Chạy khi load trang (nếu POST lại)
toggleSupplier();
</script>
</body>
</html>
<?php $conn->close(); ?>