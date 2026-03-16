-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 09, 2026 at 04:34 AM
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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `arrival_cost_codes`
--
ALTER TABLE `arrival_cost_codes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `arrival_notice_charges`
--
ALTER TABLE `arrival_notice_charges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `arrival_notice_rates`
--
ALTER TABLE `arrival_notice_rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cost_codes`
--
ALTER TABLE `cost_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_no_counter`
--
ALTER TABLE `job_no_counter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipments`
--
ALTER TABLE `shipments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_attachments`
--
ALTER TABLE `shipment_attachments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_costs`
--
ALTER TABLE `shipment_costs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_history`
--
ALTER TABLE `shipment_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_sells`
--
ALTER TABLE `shipment_sells`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shipment_suppliers`
--
ALTER TABLE `shipment_suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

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
