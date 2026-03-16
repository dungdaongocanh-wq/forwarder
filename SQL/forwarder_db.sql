-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 04:30 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `forwarder_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`id`, `username`, `password`, `full_name`, `email`, `role`, `status`, `created_at`, `updated_at`, `created_by`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 'Administrator', '', 'admin', 'active', '2026-03-03 16:28:13', '2026-03-03 16:48:20', NULL),
(2, 'linh', 'e10adc3949ba59abbe56e057f20f883e', 'Vũ Thuỳ Linh', 'linh@dnaexpress.vn', 'admin', 'active', '2026-03-04 09:16:07', '2026-03-04 09:16:07', 1),
(3, 'nam', 'e10adc3949ba59abbe56e057f20f883e', 'Đào Ngọc Xuân Nam', 'nam@dnaexpress.vn', 'user', 'active', '2026-03-04 09:16:43', '2026-03-04 09:16:43', 1),
(4, 'Log', 'e10adc3949ba59abbe56e057f20f883e', 'Nhân Viên Log', 'lipro.logistics@gmail.com', 'user', 'active', '2026-03-04 09:17:22', '2026-03-04 09:17:22', 1),
(5, 'dung', 'e10adc3949ba59abbe56e057f20f883e', 'Đào Ngọc Anh Dũng', 'dung@dnaexpress.vn', 'admin', 'active', '2026-03-04 09:17:47', '2026-03-04 09:17:47', 1);

-- --------------------------------------------------------

--
-- Table structure for table `arrival_cost_codes`
--

CREATE TABLE `arrival_cost_codes` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `default_currency` enum('USD','EUR','VND') NOT NULL DEFAULT 'USD',
  `default_unit_price` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `arrival_cost_codes`
--

INSERT INTO `arrival_cost_codes` (`id`, `code`, `description`, `notes`, `default_currency`, `default_unit_price`, `status`, `created_at`, `updated_at`) VALUES
(1, 'FREIGHT', 'Cước vận chuyển quốc tế', 'Mã đặc biệt — tự động điền POL/POD/VSL từ lô hàng', 'USD', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:45:55'),
(2, 'EXW', 'Phí tại đầu xuất (EXW)', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(3, 'HANDLING', 'Phí xử lý hàng hóa', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(4, 'DO', 'Phí lệnh giao hàng (D/O)', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(5, 'STORAGE', 'Phí lưu kho', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(6, 'CFS', 'Phí kho CFS', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(7, 'THC', 'Phụ phí xếp dỡ tại cảng (THC)', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(8, 'CUSTOMS', 'Phí khai báo hải quan', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(9, 'TRUCKING', 'Phí vận chuyển nội địa', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(10, 'INSURANCE', 'Phí bảo hiểm hàng hóa', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(11, 'DOC', 'Phí chứng từ', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30'),
(12, 'INSPECTION', 'Phí kiểm tra hàng hóa', NULL, 'VND', 0.0000, 'active', '2026-03-09 09:45:55', '2026-03-09 09:53:30');

-- --------------------------------------------------------

--
-- Table structure for table `arrival_notice_charges`
--

CREATE TABLE `arrival_notice_charges` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `charge_group` enum('foreign','local') NOT NULL DEFAULT 'local',
  `cost_code` varchar(50) NOT NULL DEFAULT '',
  `charge_type` enum('foreign','domestic') NOT NULL COMMENT 'foreign=Phí nước ngoài, domestic=Phí trong nước',
  `cost_code_id` int(11) DEFAULT NULL,
  `description` varchar(255) NOT NULL DEFAULT '',
  `currency` enum('USD','VND','EUR') DEFAULT 'USD',
  `unit_price` decimal(15,2) DEFAULT 0.00,
  `quantity` decimal(10,2) DEFAULT 1.00,
  `amount` decimal(18,4) NOT NULL DEFAULT 0.0000,
  `sum_amount` decimal(15,2) DEFAULT 0.00,
  `exchange_rate` decimal(12,2) DEFAULT 0.00,
  `amount_vnd` decimal(18,2) NOT NULL DEFAULT 0.00,
  `vnd_amount` decimal(15,2) DEFAULT 0.00,
  `vat` decimal(5,2) DEFAULT 0.00,
  `total_vnd` decimal(15,2) DEFAULT 0.00,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `notes` varchar(500) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `arrival_notice_charges`
--

INSERT INTO `arrival_notice_charges` (`id`, `shipment_id`, `charge_group`, `cost_code`, `charge_type`, `cost_code_id`, `description`, `currency`, `unit_price`, `quantity`, `amount`, `sum_amount`, `exchange_rate`, `amount_vnd`, `vnd_amount`, `vat`, `total_vnd`, `sort_order`, `created_at`, `updated_at`, `notes`) VALUES
(37, 21, 'foreign', 'CIC', 'foreign', NULL, 'Hoa Don', 'USD', 11.00, 1.00, 11.0000, 0.00, 25000.00, 275000.00, 0.00, 0.00, 275000.00, 0, '2026-03-09 02:33:49', '2026-03-09 02:33:49', ''),
(38, 21, 'local', 'CIC', 'foreign', NULL, 'CIC', 'USD', 11.00, 1.00, 11.0000, 0.00, 25000.00, 275000.00, 0.00, 0.00, 275000.00, 1, '2026-03-09 02:33:49', '2026-03-09 02:33:49', ''),
(41, 32, 'foreign', 'FREIGHT', 'foreign', NULL, 'Cước vận chuyển quốc tế HAN - HCM, Chuyến tàu/bay: KE0361/27FEB', 'USD', 25.00, 100.00, 2500.0000, 0.00, 25000.00, 62500000.00, 0.00, 0.00, 62500000.00, 0, '2026-03-09 03:26:34', '2026-03-09 03:26:34', ''),
(42, 32, 'local', 'DO', 'foreign', NULL, 'Phí lệnh giao hàng (D/O)', 'USD', 50.00, 1.00, 50.0000, 0.00, 25000.00, 1250000.00, 0.00, 8.00, 1350000.00, 1, '2026-03-09 03:26:34', '2026-03-09 03:26:34', '');

-- --------------------------------------------------------

--
-- Table structure for table `arrival_notice_rates`
--

CREATE TABLE `arrival_notice_rates` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `usd_rate` decimal(12,2) DEFAULT 0.00,
  `eur_rate` decimal(12,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cost_codes`
--

CREATE TABLE `cost_codes` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `description` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cost_codes`
--

INSERT INTO `cost_codes` (`id`, `code`, `description`, `notes`, `status`, `created_at`, `created_by`) VALUES
(1, 'THC', 'Phí xử lý xếp dỡ tại cảng', 'Phí xử lý tại cảng', 'active', '2026-03-03 17:41:23', 1),
(2, 'DOC', 'Phí Chứng Từ', 'Phí chứng từ', 'active', '2026-03-03 17:41:23', 1),
(3, 'STORAGE', 'Storage Fee', 'Phí lưu kho', 'active', '2026-03-03 17:41:23', 1),
(4, 'CUSTOMS', 'Phí Dịch Vụ Khai Báo Hải Quan Điện Tử', 'Phí thông quan', 'active', '2026-03-03 17:41:23', 1),
(5, 'DELIVERY', 'Delivery Fee', 'Phí giao hàng', 'active', '2026-03-03 17:41:23', 1),
(6, 'TRUCKING', 'Phí Vận Chuyển Đường Bộ', 'Phí vận chuyển đường bộ', 'active', '2026-03-03 17:41:23', 1),
(7, 'HANDLING', 'Phí Xử Lý Hàng Hoá', 'Phí xếp dỡ', 'active', '2026-03-03 17:41:23', 1),
(8, 'INSURANCE', 'Insurance Fee', 'Phí bảo hiểm', 'active', '2026-03-03 17:41:23', 1),
(9, 'CIC', 'Phí Dịch Vụ Kiểm Hoá', 'Phí kiểm tra hải quan', 'active', '2026-03-03 17:41:23', 1),
(10, 'SEAL', 'Seal Fee', 'Phí niêm phong', 'active', '2026-03-03 17:41:23', 1),
(11, 'OTH', 'Chi Phí Khác', '', 'active', '2026-03-04 15:53:50', 5),
(12, 'CTS', 'Hải Quan Giám Sát', '', 'active', '2026-03-04 15:54:23', 5),
(13, 'CO', 'Phí Dịch Vụ Làm C/O', '', 'active', '2026-03-04 19:16:49', 5);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `tax_code` varchar(50) NOT NULL,
  `address` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `short_name` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `company_name`, `tax_code`, `address`, `email`, `short_name`, `phone`, `contact_person`, `status`, `created_at`, `updated_at`, `created_by`) VALUES
(4, 'CÔNG TY TNHH DNA EXPRESS VIỆT NAM', '0107514537', 'Cụm công nghiệp Hạp Lĩnh, Phường Hạp Lĩnh, Tỉnh Bắc Ninh, Việt Nam', 'linh@dnaexpress.vn; ketoan.dnaexpress@gmail.com', 'DNA', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(5, 'CÔNG TY TNHH ĐẦU TƯ THƯƠNG MẠI VÀ DỊCH VỤ KỸ THUẬT HOÀNG MINH', '0107502926', 'Thôn 3, Xã Sơn Đồng, Thành phố Hà Nội, Việt Nam', 'import5.hoangminh@gmail.com; import7.hoangminh@gmail.com; import9.hoangminh@gmail.com; import1.hoang', 'HOANG MINH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(6, 'CÔNG TY TNHH MỘT THÀNH VIÊN VÀNG BẠC ĐÁ QUÝ NGÂN HÀNG THƯƠNG MẠI CỔ PHẨN CÔNG THƯƠNG VIỆT NAM', '0105011873', 'Tầng 6, Trung tâm thương mại Chợ Cửa Nam, số 34 Phố Cửa Nam, Phường Cửa Nam, TP Hà Nội, Việt Nam', 'ANHNHT@vietinbankgold.vn; HA.BUITHANH@vietinbankgold.vn', 'VIETIN', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:25:16', 5),
(7, 'CÔNG TY CỔ PHẦN THÁI UYÊN', '0104781118', 'Tầng 2 GHKD SO01 Toà CT03(A3) Vinhomes Gardenia, phường Cầu Diễn, quận Nam Từ Liêm, thành phố Hà Nội, Việt Nam', 'lan.phung@thaiuyen.com.vn', 'THAI UYEN', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(8, 'CÔNG TY CỔ PHẦN GIAO NHẬN VẬN TẢI KEPLER', '0106931418', 'Tầng 6, Tòa nhà số 169 Nguyễn Ngọc Vũ, Phường Yên Hòa, TP Hà Nội, Việt Nam', 'account@keplerlogistics.com.vn', 'KEPLER', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(9, 'CHI NHÁNH TỔNG CÔNG TY CỔ PHẦN MAY VIỆT TIẾN – MS VTEC SHIPPING HẢI PHÒNG', '0300401524-040', 'SỐ 5 LÝ TỰ TRỌNG, PHƯỜNG HOÀNG VĂN THỤ, QUẬN HỒNG BÀNG, THÀNH PHỐ HẢI PHÒNG, VIỆT NAM', 'phan.thi.thanh.hang@msvtec.com.vn', 'VTEC HP', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:25:16', 5),
(10, 'Công Ty TNHH Dịch Vụ Kỹ Thuật Hàng Hải Toàn Cầu', '0311517908', '49/63/35 Tổ 3, ấp 6, Xã Đông Thạnh, Huyện Hóc Môn, Thành phố Hồ Chí Minh, Việt Nam', 'accountancy@gmtsco.com', 'HANG HAI TOAN CAU', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(11, 'SMOOTH INTERNATIONAL LOGISTICS LTD', '', '', '', 'SMOOTH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(12, 'CÔNG TY CỔ PHẦN VẬN TẢI BIỂN GLOBAL PACIFIC', '0305020272', 'Phòng 2-3, Tầng 10, Riverfront Financial Centre, 3A-3B Tôn Đức Thắng, Phường Sài Gòn, TP Hồ Chí Minh, Việt Nam', 'purchase.pct@tanker.com.vn', 'PCT', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(13, 'CÔNG TY CỔ PHẦN THIẾT BỊ VÀ VẬT TƯ Y TẾ ÁNH LINH', '0106849393', 'Số 81, ngõ Thái Thịnh 2, phố Thái Thịnh, phường Thịnh Quang, Q. Đống Đa, TP. Hà Nội', 'anhlinhhealthcare@gmail.com; Hoa.vikomes@gmail.com; vikomes.cs@gmail.com; vikomes.kt@gmail.com;', 'ANH LINH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(14, 'CÔNG TY TNHH SCAN GLOBAL LOGISTICS VIỆT NAM', '0311824673', 'Tầng 16, Tòa nhà L\'mak, Số 68 Phan Đăng Lưu, Phường Đức Nhuận, Thành phố Hồ Chí Minh, Việt Nam', 'adiep@scangl.com; hnguy@scangl.com; hnnth@scangl.com; hnthu@scangl.com; seaair.han@scangl.com', 'SCAN', '', '', 'active', '2026-03-04 09:24:22', '2026-03-05 15:19:25', 5),
(15, 'CÔNG TY TNHH GIAO NHẬN VẬN TẢI TOÀN CẦU HELLMANN (VN)', '0311014654 ', 'Số 30, Đường Phan Thúc Duyện , Phường 4, Quận Tân Bình, Thành phố Hồ Chí Minh, Việt Nam', '', 'HELLMANN / BằNG', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(16, 'CÔNG TY CỔ PHẦN XNK THÀNH THÁI KINH BẮC', '0110874265', 'A44 - TT2 khu đô thị Văn Quán - Yên Phúc, Phường Hà Đông, TP Hà Nội, Việt Nam', 'thanhthailog.acc@gmail.com; thanhthai.log@gmail.com', 'THANH THAI', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(17, 'VIKOMES TECHNICAL SERVICE CO., LTD', '0109924257', 'NO. 46 MOI STREET, HAU DUONG HAMLET, KIM CHUNG WARD, DONG ANH DIST., HANOI CITY, VIETNAM', '', 'VIKOMES', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(18, 'CÔNG TY TNHH GLOBAL LOGISTICS SOLUTION', '0315556432', '59/18 Phú Lộc, Phường Tân Hòa, Thành phố Hồ Chí Minh, Việt Nam.', 'cindy@glsvn.com', 'GLS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(19, 'Công ty TNHH giao nhận Smartchain', '0108912957', 'V1-B04 Khu Đô Thị An Hưng, Phường Dương Nội, Thành phố Hà Nội, Việt Nam', 'hoadon.smartchain@gmail.com', 'SMARTCHAIN', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(20, 'CÔNG TY CỔ PHẦN NOSCO SHIPYARD', '5701302368', 'Thôn 4, Xã Tiền Phong, Thị xã Quảng Yên, Tỉnh Quảng Ninh, Việt Nam', 'kien.pham@halongdockyard.com; einvoice@nosco-shipyard.com', 'NOSCO', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(21, 'CÔNG TY TNHH XUẤT NHẬP KHẨU DNN VIỆT NAM', '0109664721', 'Nhà vườn CH25, Khu nhà ở để bán 136 Hồ Tùng Mậu, Phường Phú Diễn, TP Hà Nội, Việt Nam', 'import5.hoangminh@gmail.com; import7.hoangminh@gmail.com; import9.hoangminh@gmail.com; import1.hoang', 'DNN', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(22, 'CHI NHÁNH CÔNG TY TNHH TSL NETWORKS VIETNAM TẠI HÀ NỘI', '0313950049-001', 'Tầng 4, Tòa nhà IDMC, số 21 Duy Tân, Phường Cầu Giấy, Thành phố Hà Nội, Việt Nam.', 'han@tslnws.co.kr', 'TSL', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(23, 'CÔNG TY TNHH CHUYỂN GIAO CÔNG NGHỆ CAO QUỐC TẾ', '0107295758', 'Tầng 3A, Tòa nhà Lidaco – Vinaconex 7, số 19 Đại Từ, phường Định Công, Thành phố Hà Nội, Việt Nam', 'accounting@iltech.com.vn; info@iltech.com.vn; chinhpham@iltech.com.vn', 'ILTECH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(24, 'CÔNG TY CỔ PHẦN CÔNG NGHỆ NGUYỄN VINH', '0109009145', 'Số 9/102 Tô Vĩnh Diện, Phường Khương Đình, TP Hà Nội, Việt Nam', 'ngochung26nt@gmail.com; tlphuongthao2701@gmail.com; Loan@nguyenvinh.vn', 'NGUYEN VINH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(25, 'CHI NHÁNH TỔNG CÔNG TY CỔ PHẦN MAY VIỆT TIẾN – XÍ NGHIỆP DỊCH VỤ GIAO NHẬN HÀNG HÓA XUẤT NHẬP KHẨU MS VTEC SHIPPING', '0300401524-034', 'Số 63 Xuân Hồng, Phường Bảy Hiền, TP Hồ Chí Minh, Việt Nam', 'phan.thi.thanh.hang@msvtec.com.vn', 'VTEC', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(26, 'CÔNG TY TNHH WOO SUNG FREIGHT (VIỆT NAM)', '0106684536', 'Tầng 8, HH3, KĐT Mỹ Đình - Mễ Trì, Phường Từ Liêm, TP Hà Nội, Việt Nam', 'oprt@wsf.com.vn; hanoi@wsf.com.vn; acct@wsf.com.vn', 'WOOSUNG', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(27, 'CÔNG TY TNHH VẬN TẢI BIỂN CHÂU Á THÁI BÌNH DƯƠNG', '0109512704', 'Tầng 7, Tòa nhà 29 Huỳnh Thúc Kháng, Phường Láng, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'ASP / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(28, 'CÔNG TY CỔ PHẦN THƯƠNG MẠI VÀ VẬN TẢI BIỂN SNT', '0201871889', 'Số 32 An Đà Nội, Phường Đằng Giang, Quận Ngô Quyền, Thành phố Hải Phòng, Việt Nam', 'accounting@snt-jsc.vn', 'SNT', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(29, 'CÔNG TY TNHH DỊCH VỤ VẬN TẢI DẦU KHÍ OVTRANS', '0109132082', 'Tầng 5, số 130 Quán Thánh, P. Quán Thánh,Q. Ba Đình,TP. Hà Nội, Việt Nam', 'id@s-mail.io', 'OVTRANS / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(30, 'CÔNG TY TNHH RAON', '0700806187', 'Khu công nghiệp Đồng Văn I, Phường Đồng Văn, Tỉnh Ninh Bình, Việt Nam.', 'raonltd@gmail.com', 'RAON', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(31, 'CÔNG TY TNHH THƯƠNG MẠI NCA (VN)', '0314057896', 'Tầng 8, Tòa nhà W Building, số 100 Nguyễn Thị Minh Khai, Phường Võ Thị Sáu, Quận 3, Thành phố Hồ Chí Minh, Việt Nam', 'hoang.dv@nca.com.vn; tuyen.nguyen@nca.com.vn; nbprvn@meinvoice.vn', 'NCA', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(32, 'CÔNG TY TNHH VẬN TẢI DẦU KHÍ HÀ TRANG', '0109988726', 'Số 75, ngõ 119, đường Giáp Bát, phường Tương Mai, TP Hà Nội', 'purchase1@hatrangpetrol.com; id@s-mail.io', 'HA TRANG / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(33, 'CÔNG TY TNHH VẬN TẢI DẦU KHÍ VIỆT MỸ', '0109531880', 'Tầng 29, tòa Đông, Lotte Center Hà Nội, 54 Liễu Giai, Phường Cống Vị, Quận Ba Đình, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'VIET MY / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(34, 'CÔNG TY CỔ PHẦN THƯƠNG MẠI DỊCH VỤ HÀNG HẢI HƯNG PHÁT', '0310647460', 'Tầng 9, Tòa nhà Minori, 67A Trương Định, Phường Bạch Mai, Thành Phố Hà Nội, Việt Nam', 'id@s-mail.io', 'HUNG PHAT / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(35, 'CÔNG TY TNHH VẬN TẢI BIỂN OCEAN EXPRESS', '0110572514', 'Tầng 4, toà nhà Anh Minh, số 36 Hoàng Cầu, Phường Ô Chợ Dừa,Thành phố Hà Nội, Việt Nam.', 'id@s-mail.io', 'OCEAN EXPRESS / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(36, 'CÔNG TY TNHH VẬN TẢI DẦU KHÍ SAO VIỆT', '0109132188', 'Tầng 3, tòa nhà Viet Tower, số 1 phố Thái Hà, Phường Trung Liệt, Quận Đống Đa, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'SAO VIET / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(37, 'CÔNG TY TNHH VẬN TẢI DẦU KHÍ OPEC', '0107695234', 'Số 24 Phùng Khắc Khoan, Phường Phạm Đình Hổ, Quận Hai Bà Trưng, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'OPEC / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(38, 'CôNG TY TNHH KINH DOANH KHí HóA LỏNG LạNG SơN', '4900790647', 'Thôn Yên Thượng - Xã Yên Trạch - Huyện Cao Lộc - Lạng Sơn', 'id@s-mail.io', 'LANG SON / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(39, 'CÔNG TY TNHH KTM VIỆT NAM', '2300856116', 'Tầng 4, số 76 đường Lý Thái Tổ, Phường Võ Cường, Tỉnh Bắc Ninh, Việt Nam', 'hoadonktmvietnam@gmail.com', 'KTM', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(40, 'CÔNG TY TNHH VẬN TẢI DẦU KHÍ PHƯƠNG ĐÔNG', '0109823280', 'Tầng 6, Sky City Tower A, số 88 Láng Hạ, Phường Láng Hạ, Quận Đống Đa, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'PHUONG DONG / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(41, 'CÔNG TY TNHH GAS VENUS', '0105162576', 'Tầng 6, The Imperial Suites, 01-N1, ngõ 40 đường Vạn Bảo, Phường Liễu Giai, Quận Ba Đình, Thành phố Hà Nội, Việt Nam', 'id@s-mail.io', 'GAS VENUS / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(42, 'CÔNG TY TNHH TOFAST EXPRESS & LOGISTICS', '0110067448', 'SN 17 Ngõ 61 Phùng Chí Kiên, Tổ 24, Phường Nghĩa Đô, TP Hà Nội', 'tofastvn@gmail.com; \ntofast@tofastlogis.vn; cs.tofastvn@gmail.com', 'TOFAST', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(43, 'CÔNG TY TNHH HUTEC VINA', '2301110793', 'Tầng 4, Số 76 đường Lý Thái Tổ, Phường Võ Cường, Thành phố Bắc Ninh, Tỉnh Bắc Ninh, Việt Nam', 'infor.hutecvina@gmail.com', 'HUTECH', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(44, 'CÔNG TY TNHH ĐẦU TƯ THƯƠNG MẠI XÂY DỰNG XUẤT NHẬP KHẨU THANH PHONG', '0201898947', 'Số 155 Trần Nguyên Hãn, Phường Trần Nguyên Hãn, Quận Lê Chân, Thành phố Hải Phòng, Việt Nam', 'account@thanhphonglogistics.com', 'THANH PHONG', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(45, 'CÔNG TY TNHH GIAO NHẬN VẬN TẢI HÀNG HÓA QUỐC TẾ VIVA', '0104921728', 'Số 27 phố Trần Điền, Phường Khương Mai, Quận Thanh Xuân, Thành phố Hà Nội, Việt Nam', 'acct.group@vici.com.vn', 'VIVA', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(46, 'CÔNG TY TNHH ECTM', '2500728496', 'Số 32, đường Nguyễn Viết Xuân, Phường Vĩnh Phúc, Tỉnh Phú Thọ', 'hoadonectm@gmail.com', 'ECTM', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(47, 'CôNG TY TNHH MTV NBC PACIFIC', '0901034572', 'Đường A2 - Khu A - Khu công nghiệp Phố Nối A, Xã Lạc Hồng, Huyện Văn Lâm, Tỉnh Hưng Yên, Việt Nam', 'chuthiphuonghoa93@gmail.com', 'NBC', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(48, 'CÔNG TY TNHH THIÊN AN HÒA BÌNH', '5400351153', 'Xóm Thia, Phường Tân Hòa, Tỉnh Phú Thọ, Việt Nam', 'purchase@thienanhoabinh.com', 'THIEN AN / FGAS', '', '', 'active', '2026-03-04 09:24:22', '2026-03-04 09:24:22', 5),
(51, 'CÔNG TY TNHH INTEGRATED AIRCARGO MANAGEMENT SERVICES VIETNAM', '0317678884', 'Số 372/3, đường Điện Biên Phủ, Phường Gia Định,Thành phố Hồ Chí Minh, Việt Nam', 'CSSGN@IAMSG.NET', 'INTEGRATED', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(52, 'CÔNG TY TNHH ĐIỆN TỬ JINGYU VIỆT NAM', '0110465061', 'TẦNG 6, TÒA NHÀ VIỆT Á, SỐ 9 DUY TÂN, PHƯỜNG CẦU GIẤY, THÀNH PHỐ HÀ NỘI , VIỆT NAM', 'congtyjingyu@gmail.com', 'JINGYU', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(53, 'CÔNG TY TNHH THƯƠNG MẠI DỊCH VỤ CÔNG NGHIỆP QUANG MINH', '0110283230', 'Thôn Chi Đông 2, Xã Quang Minh, Thành phố Hà Nội, Việt Nam', 'Sales88.QuangminhJSC@gmail.com', 'QUANG MINH', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(54, 'CÔNG TY TNHH XNK PHƯỚC AN LOGISTICS', '3703332149', 'Số 52/2, Khu phố Bình Hoà 1, Phường Tân Khánh, Thành phố Hồ Chí Minh, Việt Nam', '', 'PHUOC AN', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(55, 'CÔNG TY TNHH NỘI THẤT NGŨ KIM GUO HAO VIỆT NAM', '1001255637', 'Khu C, Cụm công nghiệp Quỳnh Giao, Xã Minh Thọ, Tỉnh Hưng Yên, Việt Nam', '', 'GUO HAO', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(56, 'CÔNG TY TNHH CÔNG NGHỆ MỚI NGUYỄN VINH', '0106599545', 'Số 9/102 Tô Vĩnh Diện, Phường Khương Đình, TP Hà Nội, Việt Nam', 'ngochung26nt@gmail.com; tlphuongthao2701@gmail.com; Loan@nguyenvinh.vn', 'NGUYEN VINH NEW', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(57, 'CÔNG TY TNHH THIẾT BỊ TỰ ĐỘNG HÓA NHẬT MINH PHÁT', '2500701039', 'Số nhà 79, ngõ 1, TDP Trại Cúp, Xã Bình Tuyền, Tỉnh Phú Thọ, Việt Nam', 'nhatminhphatt@gmail.com', 'NHAT MINH PHAT', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(58, 'CÔNG TY TNHH VẬN TẢI QUỐC TẾ TWT VIETNAM', '0316116000', 'Tầng 7 tòa nhà AS Building, số 236-238 Nguyễn Công Trứ, Phường Bến Thành, Thành Phố Hồ Chí Minh, Việt Nam', 'cs@twtindochina.com; twthcmacct2@twtindochina.com', 'TWT', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(59, 'CÔNG TY TNHH SỬA CHỮA TÀU BIỂN B&B', '0319141171', 'Văn phòng 01, Tầng 09, Tòa nhà Pearl Plaza, số 561A Điện Biên Phủ, Phường Thạnh Mỹ Tây, TP Hồ Chí Minh, Việt Nam', '', 'B&B', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(60, 'CÔNG TY TNHH CHARLES KENDALL FREIGHT (VIETNAM)', '0110703460', 'Phòng 806, tầng 8, tòa nhà Thăng Long, số 96 Ngụy Như Kon Tum, Phường Thanh Xuân, TP Hà Nội, Việt Nam', 'ckf-hanoi@charleskendall.com', 'KENDALL', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 19:44:23', 5),
(61, 'CôNG TY TNHH NộI THấT GUO HAO VIệT NAM', '0801419931', 'LÔ ĐẤT XN4 VÀ MỘT PHẦN LÔ ĐẤT XN6, KCN LAI CÁCH, KM49, QUỐC LỘ 5, P VIỆT HÒA, TP HẢI PHÒNG, VIỆT NAM', '', 'GUO HAO HP', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(62, 'Liên danh MC  HDEC  CC1', '3101104794', 'Thôn Vĩnh Sơn, Xã Phú Trạch, Tỉnh Quảng Trị, Việt Nam', 'f2200057@hdec.co.kr; nguyenvantrong@hdec.co.kr; kieutrinhtunu@hdec.co.kr', 'HDEC', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(63, 'CÔNG TY TNHH SẢN XUẤT VÀ THƯƠNG MẠI AGS', '0111118159', 'A14-BT2, Trần Văn Cẩn, KĐT Mỹ Đình 2, Phường Từ Liêm, TP Hà Nội, Việt Nam', '', 'AGS', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(64, 'CÔNG TY TNHH HANSA MEYER GLOBAL VIỆT NAM', '0314235154', 'Tầng 5, 89 Pasteur, Phường Sài Gòn, Thành phố Hồ Chí Minh, Việt Nam', '', 'HANSA', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(65, 'CÔNG TY TNHH PEACE - LON VIETNAM', '1102066932', 'Lô C8b-2, đường Ngang 4, Khu công nghiệp Phú An Thạnh, Xã Bến Lức, Tỉnh Tây Ninh, Việt Nam', 'DUONGHUY.TUAN@PEACE-LON.VN', 'PEACE', '', '', 'active', '2026-03-04 09:25:16', '2026-03-04 09:25:16', 5),
(66, 'CHI NHÁNH HÀ NỘI - CÔNG TY CỔ PHẦN 25 FIT', '0315700823-010', '', '', '25 FIT', '', '', 'active', '2026-03-04 14:07:02', '2026-03-05 15:20:34', 3);

-- --------------------------------------------------------

--
-- Table structure for table `job_no_counter`
--

CREATE TABLE `job_no_counter` (
  `id` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `month` int(11) NOT NULL,
  `counter` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `job_no_counter`
--

INSERT INTO `job_no_counter` (`id`, `year`, `month`, `counter`) VALUES
(1, 2026, 3, 108);

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

CREATE TABLE `shipments` (
  `id` int(11) NOT NULL,
  `job_no` varchar(50) NOT NULL,
  `hawb` varchar(50) DEFAULT NULL,
  `mawb` varchar(50) DEFAULT NULL,
  `customs_declaration_no` varchar(50) DEFAULT NULL,
  `weight` decimal(12,2) DEFAULT NULL,
  `packages` int(11) DEFAULT NULL,
  `gw` decimal(12,2) DEFAULT 0.00,
  `cw` decimal(12,2) DEFAULT NULL,
  `shipper` varchar(255) DEFAULT NULL,
  `cnee` varchar(255) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `vessel_flight` varchar(100) DEFAULT NULL,
  `pol` varchar(50) DEFAULT NULL,
  `pod` varchar(50) DEFAULT NULL,
  `arrival_date` date DEFAULT NULL,
  `warehouse` varchar(100) DEFAULT NULL,
  `cont_seal` varchar(255) DEFAULT NULL,
  `status` enum('pending','in_transit','arrived','cleared','delivered','cancelled') DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `invoice_no` varchar(50) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `is_locked` enum('yes','no') DEFAULT 'no',
  `email_sent` enum('no','yes') NOT NULL DEFAULT 'no',
  `arrival_sent` enum('yes','no') DEFAULT 'no',
  `arrival_sent_at` datetime DEFAULT NULL,
  `arrival_sent_by` int(11) DEFAULT NULL,
  `email_sent_at` datetime DEFAULT NULL,
  `email_sent_by` int(11) DEFAULT NULL,
  `vat_invoice_guid` varchar(100) DEFAULT NULL COMMENT 'GUID hóa đơn từ eHoaDon',
  `vat_invoice_no` varchar(50) DEFAULT NULL COMMENT 'Số hóa đơn',
  `vat_invoice_serial` varchar(20) DEFAULT NULL COMMENT 'Ký hiệu hóa đơn',
  `vat_invoice_form` varchar(50) DEFAULT NULL,
  `vat_invoice_mtc` varchar(100) DEFAULT NULL,
  `vat_invoice_status` varchar(20) DEFAULT NULL COMMENT 'draft / issued / cancelled',
  `vat_issued_at` datetime DEFAULT NULL COMMENT 'Thời gian phát hành',
  `vat_issued_by` int(11) DEFAULT NULL COMMENT 'Người phát hành',
  `vat_cancelled_at` datetime DEFAULT NULL COMMENT 'Thời gian hủy',
  `vat_cancel_reason` varchar(255) DEFAULT NULL COMMENT 'Lý do hủy',
  `customer_paid_amount` decimal(15,2) DEFAULT 0.00,
  `customer_paid_at` date DEFAULT NULL,
  `customer_paid_note` varchar(255) DEFAULT NULL,
  `supplier_paid_amount` decimal(15,2) DEFAULT 0.00,
  `supplier_paid_at` date DEFAULT NULL,
  `supplier_paid_note` varchar(255) DEFAULT NULL,
  `locked_at` datetime DEFAULT NULL,
  `locked_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `arrival_notice_sent` enum('yes','no') DEFAULT 'no',
  `arrival_notice_sent_at` datetime DEFAULT NULL,
  `arrival_usd_rate` decimal(15,2) DEFAULT 25000.00 COMMENT 'Tỷ giá USD',
  `arrival_eur_rate` decimal(15,2) DEFAULT 27000.00 COMMENT 'Tỷ giá EUR',
  `an_exchange_usd` decimal(12,2) DEFAULT 0.00,
  `an_exchange_eur` decimal(12,2) DEFAULT 0.00,
  `an_email_sent` enum('yes','no') DEFAULT 'no',
  `an_email_sent_at` datetime DEFAULT NULL,
  `an_email_sent_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipments`
--

INSERT INTO `shipments` (`id`, `job_no`, `hawb`, `mawb`, `customs_declaration_no`, `weight`, `packages`, `gw`, `cw`, `shipper`, `cnee`, `customer_id`, `vessel_flight`, `pol`, `pod`, `arrival_date`, `warehouse`, `cont_seal`, `status`, `notes`, `invoice_no`, `invoice_date`, `is_locked`, `email_sent`, `arrival_sent`, `arrival_sent_at`, `arrival_sent_by`, `email_sent_at`, `email_sent_by`, `vat_invoice_guid`, `vat_invoice_no`, `vat_invoice_serial`, `vat_invoice_form`, `vat_invoice_mtc`, `vat_invoice_status`, `vat_issued_at`, `vat_issued_by`, `vat_cancelled_at`, `vat_cancel_reason`, `customer_paid_amount`, `customer_paid_at`, `customer_paid_note`, `supplier_paid_amount`, `supplier_paid_at`, `supplier_paid_note`, `locked_at`, `locked_by`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`, `created_by`, `arrival_notice_sent`, `arrival_notice_sent_at`, `arrival_usd_rate`, `arrival_eur_rate`, `an_exchange_usd`, `an_exchange_eur`, `an_email_sent`, `an_email_sent_at`, `an_email_sent_by`) VALUES
(2, 'JOB-202603-0017', 'WSFC012395', '18054089851', '108011893360', NULL, 1, 40.00, 100.00, 'MEDICAL PARK CO.,LTD.', 'BEXCORE VN CO.,LTD.', 26, 'KE471', 'ICN', 'HCM', '2026-02-28', 'ALSC', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 11:52:18', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 09:48:12', '2026-03-04 17:52:18', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(4, 'JOB-202603-0027', '112600037750099', 'TAI CHO', '108013243330', NULL, 3, 10.00, 0.00, 'CÔNG TY TNHH KMW VIỆT NAM', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'TRUCK', 'CHI NHáNH Hà NộI CôNG TY TNHH LOTTE RENTAL (VIệT N', 'CÔNG TY TNHH KMW VIỆT NAM', '2026-03-03', 'DIEM LUU HH XK 01NV', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 11:43:09', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 13:42:49', '2026-03-04 17:43:09', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(5, 'JOB-202603-0029', '112600037749435', 'TAI CHO', '108013216030', NULL, 4, 62.00, 0.00, 'CÔNG TY TNHH KMW VIỆT NAM', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'TRUCK', 'CHI NHáNH Hà NộI CôNG TY TNHH LOTTE RENTAL (VIệT N', 'CÔNG TY TNHH KMW VIỆT NAM', '2026-03-03', 'DIEM LUU HH XK 01NV', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 11:44:10', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 13:46:31', '2026-03-04 17:44:10', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(6, 'JOB-202603-0031', '112600037791788', 'TAI CHO', '108015562650', NULL, 2, 35.00, 0.00, 'CÔNG TY TNHH TEXON SEMICONDUCTOR TECHNOLOGIES', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'TRUCK', 'CHI NHáNH Hà NộI CôNG TY TNHH LOTTE RENTAL (VIệT N', 'CÔNG TY TNHH TEXON SEMICONDUCTOR TECHNOLOGIES', '2026-03-03', 'DIEM LUU HH XK 01NV', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 11:51:04', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 13:48:05', '2026-03-04 17:51:04', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(7, 'JOB-202603-0035', '889185200611', 'CHUYEN PHAT NHANH', '108016883810', NULL, 6, 119.50, 0.00, 'RISIS PRIVATE LIMITED', 'CôNG TY TNHH MộT THàNH VIêN VàNG BạC Đá QUý NGâN HàNG THươNG MạI Cổ PHẩN CôNG THươNG VIệT NAM', 6, 'FX6001/03MAR', 'SINGAPORE', 'HA NOI', '2026-03-03', 'KHO FEDEX', '', 'cleared', '', '00000147', '2026-03-04', 'yes', 'yes', 'no', NULL, NULL, '2026-03-04 11:39:48', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, '2026-03-04 12:15:18', 5, '2026-03-04 13:54:40', '2026-03-04 18:15:18', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(8, 'JOB-202603-0037', '112600037855916', 'TAI CHO', '108019550700', NULL, 1, 20.00, 0.00, 'CÔNG TY TNHH KESPION VIET NAM', 'Công ty TNHH KTM Việt Nam', 39, 'TRUCK', 'CONG TY TNHH KTM VIET NAM', 'CONG TY TNHH KESPION VIET NAM', '2026-03-04', 'DIEM LUU HH XK 18ID', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-05 13:11:25', 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 13:58:56', '2026-03-05 19:11:25', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(9, 'JOB-202603-0039', '112600037856587', 'TAI CHO', '108019548710', NULL, 2, 58.00, 0.00, 'CÔNG TY TNHH KESPION VIET NAM', 'Công ty TNHH KTM Việt Nam', 39, 'TRUCK', 'CONG TY TNHH KTM VIET NAM', 'CONG TY TNHH KESPION VIET NAM', '2026-03-04', 'DIEM LUU HH XK 18A3', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-05 13:10:42', 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 14:02:15', '2026-03-05 19:10:42', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(10, 'JOB-202603-0042', 'JPTYO0000092187', '100610027180', '108006113240', NULL, 29, 7232.53, 0.00, 'LAVA INTERNATIONAL, INC', 'CHI NHáNH Hà NộI - CôNG TY Cổ PHầN 25 FIT', 66, 'TS SURABAYA / 26003S', 'YOKOHAMA - KANAGAWA', 'DINH VU NAM HAI', '2026-03-02', 'NAM HAI DINH VU', '', 'in_transit', '', NULL, NULL, 'no', 'no', 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 14:10:53', '2026-03-04 19:05:51', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(11, 'JOB-202603-0045', '122600037853306', 'xuat khau', '308291781840', NULL, 20, 252.00, 0.00, 'CôNG TY TNHH CASADEVALL VIệT NAM', 'CASADEVALL ASIA CO., LTD', 14, 'TG0565/06MAR', 'HA NOI', 'KOBENHAVN', '2026-03-06', 'NCTS', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 12:21:53', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 14:32:39', '2026-03-04 18:21:53', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(14, 'JOB-202603-0053', 'WSFC012382', '73805894442', '108012346300', NULL, 2, 122.00, 0.00, 'MEDICAL PARK CO.,LTD.', 'Công Ty TNHH Thương Mại & Thiết Bị Y Tế Gia Vũ', 26, 'VN0417/28FEB', 'ICN', 'HAN', '2026-02-28', 'NCTS', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 12:19:50', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 15:20:58', '2026-03-04 18:19:50', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(15, 'JOB-202603-0055', '91018601623', '91018601623', '308278965210&308278868940', NULL, 41, 885.00, 885.00, 'Hộ KINH DOANH GIA OANH AUTHENTIC BáT TRàNG', 'ANNAMIS LTD.', 60, 'AK517/ 02-Mar', 'HAN', 'KUL-MCT-LHR', '2026-03-02', 'ACSV', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:41:41', 5, 'a37b9ea3-5f59-4336-a257-f4272a6f509b', '0', 'C26TYY', '1', 'VQIUHE85G24', 'issued', '2026-03-05 14:23:23', 5, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:00:35', '2026-03-05 20:23:23', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(16, 'JOB-202603-0058', 'SGNA003358', '17203294163', '308281681650', NULL, 23, 361.00, 361.00, 'CôNG TY TNHH GốM KHáNH AN', 'AC DESIGN', 14, 'CV7856/01MAR', 'SGN', 'OSL', '2026-03-01', 'SCSC', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:19:39', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:17:43', '2026-03-04 19:19:39', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(17, 'JOB-202603-0060', '5261529663', '5261529663', '108002258820', NULL, 1, 35.00, 35.00, 'ALFA LAVAL TECHNOLOGIES AB', 'CÔNG TY TNHH ALFA LAVAL VIỆT NAM', 14, '8K0525/25FEB', 'MMA', 'HAN', '2026-03-02', 'DHL', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:33:21', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:31:20', '2026-03-04 19:33:21', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(18, 'JOB-202603-0061', 'WSFC012396', '18043974254', '108008092251', NULL, 1, 43.00, 0.00, 'LOTTE RENTAL CO., LTD', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'KE0361/27FEB', 'ICN', 'HAN', '2026-02-28', 'ALSC', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:39:07', 3, '4d96e163-0dc8-4d7f-aac1-51b4e2e2be07', '0', 'C26TYY', '1', 'UQIO9A0KI45', 'issued', '2026-03-05 11:05:53', 2, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:31:21', '2026-03-05 17:05:53', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(19, 'JOB-202603-0063', 'SGNA003364', '172-03294196', '', NULL, 3, 1426.00, 1426.00, '', 'SGNA003364', 14, 'CV7856', 'SGN', 'MMX', '2026-03-01', 'SCSC', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:50:58', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:49:47', '2026-03-04 19:50:58', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(20, 'JOB-202603-0065', 'HANA003609', '217-07226402', '308291781840', NULL, 20, 252.00, 252.00, 'CôNG TY TNHH CASADEVALL VIệT NAM', 'CASADEVALL ASIA CO., LTD', 14, 'TG0565/06MAR', 'HAN', 'CPH', '2026-03-06', 'NCTS', '', 'cleared', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 13:58:32', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 19:57:10', '2026-03-04 19:58:32', NULL, NULL, 5, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(21, 'JOB-202603-0067', 'WSFC012389', '18043974011', '108004641950', NULL, 1, 43.00, 0.00, 'LOTTE RENTAL CO., LTD', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'KE0361/27FEB', 'ICN', 'HAN', '2026-02-28', 'ALSC', '', 'delivered', '', NULL, NULL, 'no', 'yes', 'no', NULL, NULL, '2026-03-04 14:55:19', 3, '140ad02d-c83f-4b13-a489-5f36230e10c8', '0', 'C26TYY', '1', 'MQIO6E51E6D', 'issued', '2026-03-05 11:04:13', 5, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-04 20:51:26', '2026-03-09 09:33:49', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 25000.00, 27000.00, 'no', NULL, NULL),
(26, 'JOB-202603-0087', 'KHONG', 'KHONG', '', NULL, 0, 0.00, 0.00, '', '', 26, '', '', '', '0000-00-00', '', '', 'pending', 'chỉ vận chuyển', NULL, NULL, 'no', 'no', 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-05 09:48:58', '2026-03-05 10:05:29', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(28, 'JOB-202603-0091', '122600037918949', 'TAI CHO', '308296658740', NULL, 6, 45.00, 0.00, 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 'CONG TY TNHH TEXON SEMICONDUCTOR TECHNOLOGIES', 26, 'TRUCK', 'CHI NHáNH Hà NộI CôNG TY TNHH LOTTE RENTAL (VIệT N', 'CÔNG TY TNHH TEXON SEMICONDUCTOR TECHNOLOGIES', '2026-03-05', 'DOI NVU CCBN', '', 'pending', '', NULL, NULL, 'no', 'no', 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-05 15:22:55', '2026-03-06 22:46:06', NULL, NULL, 3, 'no', NULL, 25000.00, 27000.00, 0.00, 0.00, 'no', NULL, NULL),
(32, 'JOB-202603-0107', 'WSFC0123961', '18043974254', '1080046419501', NULL, 1, 11.00, 11.00, 'LOTTE RENTAL CO., LTD', 'Chi Nhánh Hà Nội Công Ty TNHH Lotte Rental (Việt Nam)', 26, 'KE0361/27FEB', 'HAN', 'HCM', '2026-10-22', 'ALSC', '', 'pending', '', NULL, NULL, 'no', 'no', 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, '2026-03-08 10:56:42', '2026-03-08 21:41:45', NULL, NULL, 1, 'yes', '2026-03-08 15:41:45', 25000.00, 27000.00, 25000.00, 27000.00, 'no', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `shipment_attachments`
--

CREATE TABLE `shipment_attachments` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) DEFAULT 0,
  `file_type` varchar(100) DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shipment_attachments`
--

INSERT INTO `shipment_attachments` (`id`, `shipment_id`, `file_name`, `file_path`, `file_size`, `file_type`, `uploaded_by`, `uploaded_at`) VALUES
(1, 21, 'Capture.PNG', 'uploads/attachments/21/20260309033506_Capture.PNG', 47597, 'image/png', 1, '2026-03-09 09:35:06');

-- --------------------------------------------------------

--
-- Table structure for table `shipment_costs`
--

CREATE TABLE `shipment_costs` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `cost_code_id` int(11) NOT NULL,
  `quantity` decimal(12,2) DEFAULT 1.00,
  `unit_price` decimal(15,2) NOT NULL,
  `vat` decimal(5,2) DEFAULT 0.00,
  `total_amount` decimal(15,2) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipment_costs`
--

INSERT INTO `shipment_costs` (`id`, `shipment_id`, `cost_code_id`, `quantity`, `unit_price`, `vat`, `total_amount`, `supplier_id`, `notes`, `created_at`, `created_by`) VALUES
(1, 2, 4, 1.00, 500000.00, 0.00, 500000.00, 8, 'không hoá đơn', '2026-03-04 09:54:23', 5),
(5, 7, 4, 1.00, 0.00, 0.00, 0.00, NULL, 'Luồng Xanh', '2026-03-04 14:27:46', 3),
(6, 11, 4, 1.00, 0.00, 0.00, 0.00, 7, 'không hoá đơn, xanh', '2026-03-04 14:34:50', 3),
(7, 9, 4, 1.00, 200000.00, 0.00, 200000.00, 7, 'không hoá đơn', '2026-03-04 14:47:50', 3),
(8, 6, 4, 1.00, 250000.00, 0.00, 250000.00, 7, 'không hoá đơn', '2026-03-04 15:05:33', 3),
(9, 8, 4, 1.00, 200000.00, 0.00, 200000.00, 7, 'không hoá đơn', '2026-03-04 15:06:44', 3),
(10, 5, 4, 1.00, 250000.00, 0.00, 250000.00, 7, 'không hoá đơn', '2026-03-04 15:11:02', 3),
(13, 14, 4, 1.00, 200000.00, 0.00, 200000.00, 5, 'không hoá đơn', '2026-03-04 15:20:58', 3),
(14, 14, 6, 1.00, 407407.50, 8.00, 440000.10, 9, 'Nội Bài - Hà Nội, Tam Bảo - 29K 05797', '2026-03-04 15:25:35', 3),
(15, 4, 4, 1.00, 250000.00, 0.00, 250000.00, 7, 'không hoá đơn', '2026-03-04 15:26:59', 3),
(16, 10, 4, 1.00, 300000.00, 0.00, 300000.00, 6, 'không hoá đơn', '2026-03-04 15:29:17', 3),
(17, 14, 1, 1.00, 738630.00, 8.00, 797720.40, 3, 'Chi Hộ', '2026-03-04 16:13:56', 3),
(18, 15, 12, 2.00, 300000.00, 0.00, 600000.00, 3, 'không hoá đơn', '2026-03-04 19:00:35', 5),
(19, 15, 1, 1.00, 1515229.00, 8.00, 1636447.32, 3, 'HĐ LIPRO', '2026-03-04 19:00:35', 5),
(20, 15, 6, 1.00, 440000.00, 8.00, 475200.00, 10, 'Gia Bảo - 29H 812.22', '2026-03-04 19:00:35', 5),
(21, 16, 6, 1.00, 407400.00, 8.00, 439992.00, 9, 'BKS: 29H 92126', '2026-03-04 19:17:43', 5),
(22, 17, 4, 1.00, 200000.00, 0.00, 200000.00, 5, '', '2026-03-04 19:31:20', 5),
(23, 17, 12, 1.00, 50000.00, 0.00, 50000.00, 5, '', '2026-03-04 19:31:20', 5),
(24, 17, 6, 1.00, 300000.00, 0.00, 300000.00, 5, '', '2026-03-04 19:31:20', 5),
(25, 18, 4, 1.00, 200000.00, 0.00, 200000.00, 5, 'không hoá đơn', '2026-03-04 19:31:21', 3),
(26, 18, 9, 1.00, 200000.00, 0.00, 200000.00, 3, 'không hoá đơn', '2026-03-04 19:31:21', 3),
(27, 18, 6, 1.00, 203704.00, 8.00, 220000.32, 9, 'Nội Bài - Hà Nội, Tam Bảo - 29E 25946', '2026-03-04 19:31:21', 3),
(28, 18, 1, 1.00, 372040.00, 8.00, 401803.20, 4, 'Chi hộ', '2026-03-04 19:34:46', 3),
(29, 19, 6, 1.00, 712963.00, 8.00, 770000.04, 10, '29E 19222', '2026-03-04 19:49:47', 5),
(30, 21, 4, 1.00, 200000.00, 0.00, 200000.00, 5, 'không hoá đơn', '2026-03-04 20:51:26', 3),
(31, 21, 9, 1.00, 200000.00, 0.00, 200000.00, 3, 'không hoá đơn', '2026-03-04 20:51:26', 3),
(32, 21, 6, 1.00, 203704.00, 8.00, 220000.32, 9, 'Nội Bài - Hà Nội, Tam Bảo - 29E 25946', '2026-03-04 20:51:26', 3),
(33, 21, 1, 1.00, 380550.00, 8.00, 410994.00, 4, 'Chi hộ', '2026-03-04 20:51:26', 3),
(34, 26, 6, 1.00, 750000.00, 8.00, 810000.00, 10, 'Yên Phong - Hà Nội, 29H-99594', '2026-03-05 09:48:58', 3),
(42, 32, 2, 1.00, 0.00, 0.00, 0.00, NULL, '', '2026-03-08 11:31:09', 1);

-- --------------------------------------------------------

--
-- Table structure for table `shipment_history`
--

CREATE TABLE `shipment_history` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `field_name` varchar(100) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipment_sells`
--

CREATE TABLE `shipment_sells` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `cost_code_id` int(11) NOT NULL,
  `quantity` decimal(12,2) DEFAULT 1.00,
  `unit_price` decimal(15,2) NOT NULL,
  `vat` decimal(5,2) DEFAULT 0.00,
  `is_pob` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 = Chi hộ (không xuất HĐ VAT), 0 = Bình thường',
  `total_amount` decimal(15,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipment_sells`
--

INSERT INTO `shipment_sells` (`id`, `shipment_id`, `cost_code_id`, `quantity`, `unit_price`, `vat`, `is_pob`, `total_amount`, `notes`, `created_at`, `created_by`) VALUES
(3, 2, 4, 1.00, 1000000.00, 8.00, 0, 1080000.00, '', '2026-03-04 09:54:23', 5),
(4, 7, 4, 1.00, 900000.00, 8.00, 0, 972000.00, '', '2026-03-04 14:28:50', 3),
(5, 11, 4, 1.00, 700000.00, 8.00, 0, 756000.00, '', '2026-03-04 14:34:50', 3),
(6, 9, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 14:47:50', 3),
(7, 6, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 15:05:33', 3),
(8, 8, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 15:06:44', 3),
(9, 5, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 15:11:02', 3),
(10, 14, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 15:21:13', 3),
(11, 4, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 15:26:59', 3),
(12, 10, 4, 1.00, 1250000.00, 8.00, 0, 1350000.00, '', '2026-03-04 15:29:17', 3),
(13, 14, 6, 1.00, 600000.00, 8.00, 0, 648000.00, 'Nội Bài - Hà Nội, 29K 05797', '2026-03-04 16:12:00', 3),
(14, 14, 7, 1.00, 200000.00, 8.00, 0, 216000.00, '', '2026-03-04 16:12:00', 3),
(15, 14, 12, 1.00, 100000.00, 8.00, 0, 108000.00, '', '2026-03-04 16:12:00', 3),
(16, 14, 1, 1.00, 738630.00, 8.00, 0, 797720.40, 'Chi Hộ', '2026-03-04 16:13:56', 3),
(17, 15, 4, 2.00, 900000.00, 8.00, 0, 1944000.00, '', '2026-03-04 19:00:35', 5),
(18, 15, 1, 1.00, 1515229.00, 8.00, 0, 1636447.32, 'HĐ LIPRO', '2026-03-04 19:00:35', 5),
(19, 15, 6, 1.00, 600000.00, 8.00, 0, 648000.00, 'Bát Tràng - Nội Bài (BKS: 29H 812.22)', '2026-03-04 19:00:35', 5),
(20, 16, 4, 1.00, 700000.00, 8.00, 0, 756000.00, '', '2026-03-04 19:17:43', 5),
(21, 16, 6, 1.00, 900000.00, 8.00, 0, 972000.00, 'Bát Tràng - Nội Bài: BKS: 29H 92126', '2026-03-04 19:17:43', 5),
(22, 16, 13, 1.00, 1000000.00, 8.00, 0, 1080000.00, '', '2026-03-04 19:18:00', 5),
(23, 17, 4, 1.00, 700000.00, 8.00, 0, 756000.00, '', '2026-03-04 19:31:20', 5),
(24, 17, 12, 1.00, 100000.00, 8.00, 0, 108000.00, '', '2026-03-04 19:31:20', 5),
(25, 17, 7, 1.00, 200000.00, 8.00, 0, 216000.00, '', '2026-03-04 19:31:20', 5),
(26, 17, 6, 1.00, 600000.00, 8.00, 0, 648000.00, 'BKS: 30B31695', '2026-03-04 19:31:20', 5),
(27, 18, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '0', '2026-03-04 19:31:21', 3),
(28, 18, 9, 1.00, 500000.00, 8.00, 0, 540000.00, '0', '2026-03-04 19:31:21', 3),
(29, 18, 7, 1.00, 200000.00, 8.00, 0, 216000.00, '0', '2026-03-04 19:31:21', 3),
(30, 18, 12, 1.00, 100000.00, 8.00, 0, 108000.00, '0', '2026-03-04 19:31:21', 3),
(31, 18, 6, 1.00, 250000.00, 8.00, 0, 270000.00, 'Nội Bài - Hà Nội - 29E 25946', '2026-03-04 19:31:21', 3),
(32, 18, 1, 1.00, 372040.00, 8.00, 1, 401803.20, '0', '2026-03-04 19:34:46', 3),
(33, 19, 6, 1.00, 1000000.00, 8.00, 0, 1080000.00, 'Bắc Ninh - Nội Bài (BKS: 29E 19222)', '2026-03-04 19:49:47', 5),
(34, 20, 4, 1.00, 700000.00, 8.00, 0, 756000.00, '', '2026-03-04 19:57:10', 5),
(35, 21, 4, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 20:51:26', 3),
(36, 21, 9, 1.00, 500000.00, 8.00, 0, 540000.00, '', '2026-03-04 20:51:26', 3),
(37, 21, 7, 1.00, 200000.00, 8.00, 0, 216000.00, '', '2026-03-04 20:51:26', 3),
(38, 21, 12, 1.00, 100000.00, 8.00, 0, 108000.00, '', '2026-03-04 20:51:26', 3),
(39, 21, 1, 1.00, 380550.00, 8.00, 1, 410994.00, 'Chi Hộ', '2026-03-04 20:51:26', 3),
(40, 21, 6, 1.00, 250000.00, 8.00, 0, 270000.00, 'Nội Bài - Hà Nội - 29E 25946', '2026-03-04 20:51:26', 3),
(43, 26, 6, 1.00, 900000.00, 8.00, 0, 972000.00, '0', '2026-03-05 09:48:58', 3),
(49, 32, 3, 11.00, 10000.00, 0.00, 0, 110000.00, '', '2026-03-08 21:44:35', 1);

-- --------------------------------------------------------

--
-- Table structure for table `shipment_suppliers`
--

CREATE TABLE `shipment_suppliers` (
  `id` int(11) NOT NULL,
  `shipment_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipment_suppliers`
--

INSERT INTO `shipment_suppliers` (`id`, `shipment_id`, `supplier_id`, `created_at`) VALUES
(20, 11, 7, '2026-03-04 14:45:21'),
(22, 6, 7, '2026-03-04 15:05:33'),
(26, 10, 7, '2026-03-04 19:05:51'),
(27, 7, 7, '2026-03-04 20:01:45'),
(33, 28, 7, '2026-03-05 16:34:39'),
(34, 9, 7, '2026-03-05 19:10:19'),
(35, 8, 7, '2026-03-05 19:11:07');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `tax_code` varchar(50) NOT NULL,
  `short_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_account` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `supplier_name`, `address`, `tax_code`, `short_name`, `email`, `phone`, `contact_person`, `bank_name`, `bank_account`, `status`, `created_at`, `updated_at`, `created_by`) VALUES
(3, 'Lê Huỳnh Đức', '', 'NV Nội Bài', 'Đức', '', '', '', NULL, NULL, 'active', '2026-03-04 09:26:59', '2026-03-04 09:26:59', 5),
(4, 'Lê Đức Thắng', '', 'NV Nội Bài 2', 'Thắng', '', '', '', NULL, NULL, 'active', '2026-03-04 09:27:27', '2026-03-04 09:27:27', 5),
(5, 'Đặng Thị Thu Thảo', '', 'NV Nội Bài 3', 'Thảo', '', '', '', NULL, NULL, 'active', '2026-03-04 09:27:46', '2026-03-04 09:27:46', 5),
(6, 'Huyền OPS Hải Phòng', '', 'Ops Hải Phòng', 'Huyền HP', '', '', '', NULL, NULL, 'active', '2026-03-04 09:28:12', '2026-03-04 09:28:12', 5),
(7, 'Đào Ngọc Xuân Nam', '', 'NV Văn Phòng', 'Nam', '', '', '', NULL, NULL, 'active', '2026-03-04 09:28:49', '2026-03-04 09:28:49', 5),
(8, 'Duy Ops HCM', '', 'NV OPS HCM', 'Duy HCM', '', '', '', NULL, NULL, 'active', '2026-03-04 09:49:24', '2026-03-04 09:49:24', 5),
(9, 'CÔNG TY CỔ PHẦN DỊCH VỤ VẬN CHUYỂN TAM BẢO', 'Xóm mới ,nhà số 2, Thái Phù, Xã Sóc Sơn ,Hà Nội', '2300984936', 'Tam Bảo', '', '', '', NULL, NULL, 'active', '2026-03-04 18:16:49', '2026-03-04 18:18:26', 5),
(10, 'CÔNG TY CỔ PHẦN VẬN CHUYỂN GIA BẢO', 'Số 8, Km 12, đường Võ Nguyên Giáp, Xã Nội Bài, TP Hà Nội, Việt Nam', '0106674337', 'Gia Bảo', '', '', '', NULL, NULL, 'active', '2026-03-04 18:17:43', '2026-03-04 18:17:43', 5),
(11, 'CÔNG TY TNHH PHÁT TRIỂN DỊCH VỤ VẬN TẢI NAM PHONG', '', '0201872882', 'NAM PHONG', '', '', '', NULL, NULL, 'active', '2026-03-05 19:38:00', '2026-03-05 19:38:00', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `arrival_cost_codes`
--
ALTER TABLE `arrival_cost_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_arrival_code` (`code`);

--
-- Indexes for table `arrival_notice_charges`
--
ALTER TABLE `arrival_notice_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shipment_id` (`shipment_id`);

--
-- Indexes for table `arrival_notice_rates`
--
ALTER TABLE `arrival_notice_rates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_shipment` (`shipment_id`);

--
-- Indexes for table `cost_codes`
--
ALTER TABLE `cost_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_code` (`code`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tax_code` (`tax_code`),
  ADD KEY `idx_tax_code` (`tax_code`),
  ADD KEY `idx_short_name` (`short_name`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `job_no_counter`
--
ALTER TABLE `job_no_counter`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_year_month` (`year`,`month`);

--
-- Indexes for table `shipments`
--
ALTER TABLE `shipments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `job_no` (`job_no`),
  ADD KEY `idx_job_no` (`job_no`),
  ADD KEY `idx_hawb` (`hawb`),
  ADD KEY `idx_mawb` (`mawb`),
  ADD KEY `idx_customer_id` (`customer_id`),
  ADD KEY `idx_arrival_date` (`arrival_date`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_is_locked` (`is_locked`),
  ADD KEY `locked_by` (`locked_by`),
  ADD KEY `idx_shipments_deleted_at` (`deleted_at`);

--
-- Indexes for table `shipment_attachments`
--
ALTER TABLE `shipment_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shipment_id` (`shipment_id`);

--
-- Indexes for table `shipment_costs`
--
ALTER TABLE `shipment_costs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_shipment_id` (`shipment_id`),
  ADD KEY `fk_sc_cost_code` (`cost_code_id`),
  ADD KEY `fk_sc_supplier` (`supplier_id`),
  ADD KEY `fk_sc_user` (`created_by`);

--
-- Indexes for table `shipment_history`
--
ALTER TABLE `shipment_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_shipment_id` (`shipment_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `fk_sh_user` (`user_id`);

--
-- Indexes for table `shipment_sells`
--
ALTER TABLE `shipment_sells`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_shipment_id` (`shipment_id`),
  ADD KEY `fk_ss_cost_code` (`cost_code_id`),
  ADD KEY `fk_ss_user` (`created_by`);

--
-- Indexes for table `shipment_suppliers`
--
ALTER TABLE `shipment_suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_shipment_supplier` (`shipment_id`,`supplier_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tax_code` (`tax_code`),
  ADD KEY `idx_tax_code` (`tax_code`),
  ADD KEY `idx_short_name` (`short_name`),
  ADD KEY `idx_status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `arrival_cost_codes`
--
ALTER TABLE `arrival_cost_codes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `arrival_notice_charges`
--
ALTER TABLE `arrival_notice_charges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `arrival_notice_rates`
--
ALTER TABLE `arrival_notice_rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cost_codes`
--
ALTER TABLE `cost_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `job_no_counter`
--
ALTER TABLE `job_no_counter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shipments`
--
ALTER TABLE `shipments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `shipment_attachments`
--
ALTER TABLE `shipment_attachments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shipment_costs`
--
ALTER TABLE `shipment_costs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `shipment_history`
--
ALTER TABLE `shipment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_sells`
--
ALTER TABLE `shipment_sells`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `shipment_suppliers`
--
ALTER TABLE `shipment_suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `arrival_notice_charges`
--
ALTER TABLE `arrival_notice_charges`
  ADD CONSTRAINT `arrival_notice_charges_ibfk_1` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `arrival_notice_rates`
--
ALTER TABLE `arrival_notice_rates`
  ADD CONSTRAINT `arrival_notice_rates_ibfk_1` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shipments`
--
ALTER TABLE `shipments`
  ADD CONSTRAINT `shipments_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `shipments_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `accounts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shipments_ibfk_3` FOREIGN KEY (`locked_by`) REFERENCES `accounts` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shipment_costs`
--
ALTER TABLE `shipment_costs`
  ADD CONSTRAINT `fk_sc_cost_code` FOREIGN KEY (`cost_code_id`) REFERENCES `cost_codes` (`id`),
  ADD CONSTRAINT `fk_sc_shipment` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sc_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sc_user` FOREIGN KEY (`created_by`) REFERENCES `accounts` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shipment_history`
--
ALTER TABLE `shipment_history`
  ADD CONSTRAINT `fk_sh_shipment` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sh_user` FOREIGN KEY (`user_id`) REFERENCES `accounts` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shipment_sells`
--
ALTER TABLE `shipment_sells`
  ADD CONSTRAINT `fk_ss_cost_code` FOREIGN KEY (`cost_code_id`) REFERENCES `cost_codes` (`id`),
  ADD CONSTRAINT `fk_ss_shipment` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ss_user` FOREIGN KEY (`created_by`) REFERENCES `accounts` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shipment_suppliers`
--
ALTER TABLE `shipment_suppliers`
  ADD CONSTRAINT `shipment_suppliers_ibfk_1` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shipment_suppliers_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
