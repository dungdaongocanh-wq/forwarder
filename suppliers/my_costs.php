<?php
require_once '../config/database.php';
checkLogin();

// Chỉ staff có supplier_id mới vào được
if (!isStaff() || empty($_SESSION['supplier_id'])) {
    header("Location: ../shipments/index.php");
    exit();
}

$supplier_id = intval($_SESSION['supplier_id']);
$conn = getDBConnection();

// Lấy thông tin NCC
$sup = $conn->query("SELECT * FROM suppliers WHERE id=$supplier_id")->fetch_assoc();

// Lấy danh sách chi phí
$stmt = $conn->prepare("
    SELECT sc.*,
           cc.code, cc.description AS cc_desc,
           s.job_no, s.hawb, s.customs_declaration_no, s.arrival_date
    FROM shipment_costs sc
    JOIN cost_codes cc ON sc.cost_code_id = cc.id
    JOIN shipments s   ON sc.shipment_id  = s.id
    WHERE sc.supplier_id = ?
      AND s.deleted_at IS NULL
    ORDER BY s.created_at DESC, sc.id
");
$stmt->bind_param("i", $supplier_id);
$stmt->execute();
$costs = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);

$total = array_sum(array_column($costs, 'total_amount'));
$conn->close();
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi phí của tôi - Forwarder System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .table thead th { font-size:.78rem; white-space:nowrap; }
        .table tbody td { font-size:.82rem; vertical-align:middle; }
        .job-link { font-weight:700; color:#0d6efd; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="../shipments/index.php"><i class="bi bi-box-seam"></i> Forwarder System</a>
        <ul class="navbar-nav ms-auto">
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                    <i class="bi bi-person-circle"></i> <?php echo htmlspecialchars($_SESSION['full_name']); ?>
                </a>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="../logout.php"><i class="bi bi-box-arrow-right"></i> Đăng xuất</a></li>
                </ul>
            </li>
        </ul>
    </div>
</nav>

<div class="container-fluid mt-3 pb-5">
    <div class="d-flex align-items-center gap-3 mb-3">
        <span class="badge bg-warning text-dark fs-5 px-3">
            <?php echo htmlspecialchars($sup['short_name']); ?>
        </span>
        <h4 class="mb-0"><?php echo htmlspecialchars($sup['supplier_name']); ?></h4>
        <div class="ms-auto text-end">
            <div class="text-danger fw-bold fs-5"><?php echo number_format($total, 0, ',', '.'); ?> VND</div>
            <small class="text-muted"><?php echo count($costs); ?> khoản phí</small>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-bordered table-hover mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>#</th>
                            <th>Job No</th>
                            <th>HAWB</th>
                            <th>Tờ khai</th>
                            <th>Ngày lô hàng</th>
                            <th>Mã CP</th>
                            <th>Nội dung</th>
                            <th class="text-center">SL</th>
                            <th class="text-end">Đơn giá</th>
                            <th class="text-center">VAT%</th>
                            <th class="text-end">Thành tiền</th>
                            <th>Ghi chú</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($costs)): ?>
                        <tr>
                            <td colspan="12" class="text-center py-4 text-muted">
                                <i class="bi bi-inbox fs-1"></i>
                                <p class="mt-2">Chưa có chi phí nào.</p>
                            </td>
                        </tr>
                        <?php else: ?>
                        <?php foreach ($costs as $i => $c): ?>
                        <tr>
                            <td class="text-muted"><?php echo $i + 1; ?></td>
                            <td>
                                <a href="../shipments/view.php?id=<?php echo $c['shipment_id']; ?>"
                                   class="job-link"><?php echo htmlspecialchars($c['job_no']); ?></a>
                            </td>
                            <td><small><?php echo htmlspecialchars($c['hawb']); ?></small></td>
                            <td><small><?php echo htmlspecialchars($c['customs_declaration_no'] ?? '—'); ?></small></td>
                            <td><small>
                                <?php echo $c['arrival_date']
                                    ? date('d/m/Y', strtotime($c['arrival_date']))
                                    : '—'; ?>
                            </small></td>
                            <td><span class="badge bg-danger"><?php echo htmlspecialchars($c['code']); ?></span></td>
                            <td><?php echo htmlspecialchars($c['cc_desc']); ?></td>
                            <td class="text-center"><?php echo number_format($c['quantity'], 2, ',', '.'); ?></td>
                            <td class="text-end"><?php echo number_format($c['unit_price'], 0, ',', '.'); ?></td>
                            <td class="text-center"><?php echo number_format($c['vat'], 1, ',', '.'); ?>%</td>
                            <td class="text-end fw-bold text-danger"><?php echo number_format($c['total_amount'], 0, ',', '.'); ?></td>
                            <td><small class="text-muted"><?php echo htmlspecialchars($c['notes'] ?? ''); ?></small></td>
                        </tr>
                        <?php endforeach; ?>
                        <tr class="table-danger fw-bold">
                            <td colspan="10" class="text-end">
                                TỔNG PHẢI TRẢ
                                <span class="badge bg-warning text-dark ms-1">
                                    <?php echo htmlspecialchars($sup['short_name']); ?>
                                </span> :
                            </td>
                            <td class="text-end text-danger"><?php echo number_format($total, 0, ',', '.'); ?></td>
                            <td></td>
                        </tr>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<footer class="bg-white text-center py-2 border-top">
    <small class="text-muted">&copy; <?php echo date('Y'); ?> Forwarder System</small>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>