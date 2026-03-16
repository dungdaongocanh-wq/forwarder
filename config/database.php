<?php
// Cấu hình kết nối database
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', ''); // XAMPP mặc định không có password
define('DB_NAME', 'forwarder_db');

// Tạo kết nối
function getDBConnection() {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    
    // Kiểm tra kết nối
    if ($conn->connect_error) {
        die("Kết nối thất bại: " . $conn->connect_error);
    }
    
    // Set charset UTF-8
    $conn->set_charset("utf8mb4");
    
    return $conn;
}

// Bắt đầu session
session_start();

// Hàm kiểm tra đăng nhập
function checkLogin() {
    if (!isset($_SESSION['user_id'])) {
        header("Location: /forwarder/login.php");
        exit();
    }
}

// Hàm kiểm tra quyền admin
function checkAdmin() {
    if (!isset($_SESSION['role']) || $_SESSION['role'] !== 'admin') {
        die("Bạn không có quyền truy cập!");
    }
}
// Thêm vào sau hàm checkAdmin()

// Hàm kiểm tra không phải staff (admin + user được vào)
function checkNotStaff() {
    if (!isset($_SESSION['role']) || $_SESSION['role'] === 'staff') {
        header("Location: /forwarder/shipments/index.php");
        exit();
    }
}

// Hàm lấy role hiện tại
function isAdmin() {
    return isset($_SESSION['role']) && $_SESSION['role'] === 'admin';
}
function isStaff() {
    return isset($_SESSION['role']) && $_SESSION['role'] === 'staff';
}
function isUser() {
    return isset($_SESSION['role']) && $_SESSION['role'] === 'user';
}
// Hàm tạo Job No tự động
function generateJobNo($conn) {
    $year = date('Y');
    $month = date('m');
    
    // Lấy hoặc tạo counter cho tháng hiện tại
    $stmt = $conn->prepare("SELECT counter FROM job_no_counter WHERE year = ? AND month = ?");
    $stmt->bind_param("ii", $year, $month);
    $stmt->execute();
    $result = $stmt->get_result();
    
    if ($result->num_rows > 0) {
        // Đã có counter, tăng lên 1
        $row = $result->fetch_assoc();
        $counter = $row['counter'] + 1;
        
        $stmt_update = $conn->prepare("UPDATE job_no_counter SET counter = ? WHERE year = ? AND month = ?");
        $stmt_update->bind_param("iii", $counter, $year, $month);
        $stmt_update->execute();
        $stmt_update->close();
    } else {
        // Chưa có counter, tạo mới
        $counter = 1;
        $stmt_insert = $conn->prepare("INSERT INTO job_no_counter (year, month, counter) VALUES (?, ?, ?)");
        $stmt_insert->bind_param("iii", $year, $month, $counter);
        $stmt_insert->execute();
        $stmt_insert->close();
    }
    
    $stmt->close();
    
    // Format: JOB-YYYYMM-0001
    $job_no = sprintf("JOB-%s%s-%04d", $year, $month, $counter);
    
    return $job_no;
}
?>