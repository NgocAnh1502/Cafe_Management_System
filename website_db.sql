-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th7 26, 2025 lúc 04:44 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `qlquancafe`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ban`
--

CREATE TABLE `ban` (
  `soBan` int(11) NOT NULL,
  `trangThai` varchar(20) DEFAULT 'Trống'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `ban`
--

INSERT INTO `ban` (`soBan`, `trangThai`) VALUES
(1, 'Đầy'),
(2, 'Đầy'),
(3, 'Đầy'),
(4, 'Đầy'),
(5, 'Đầy'),
(6, 'Đầy'),
(7, 'Đầy'),
(8, 'Đầy'),
(9, 'trống'),
(10, 'Trống'),
(11, 'Đầy'),
(12, 'Trống'),
(13, 'Đầy'),
(14, 'Trống'),
(15, 'Trống'),
(16, 'Trống');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon`
--

CREATE TABLE `hoadon` (
  `id` int(11) NOT NULL,
  `maKH` int(11) DEFAULT NULL,
  `tenMon` varchar(100) NOT NULL,
  `soLuong` int(11) NOT NULL,
  `giaTien` double NOT NULL,
  `soBan` int(11) NOT NULL,
  `ngayLap` timestamp NOT NULL DEFAULT current_timestamp(),
  `maNV` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `hoadon`
--

INSERT INTO `hoadon` (`id`, `maKH`, `tenMon`, `soLuong`, `giaTien`, `soBan`, `ngayLap`, `maNV`) VALUES
(60, 10, 'Cafe sữa đá', 1, 330000, 2, '2025-07-23 22:20:45', 2),
(61, 10, 'Cafe truyền thống', 1, 300000, 2, '2025-07-23 22:20:45', 2),
(62, 11, 'coffe chocolate', 2, 800000, 3, '2025-07-24 03:07:04', 2),
(63, 12, 'coffe chocolate', 2, 720000, 4, '2025-07-24 03:45:16', 2),
(64, 13, 'coffe chocolate', 1, 360000, 5, '2025-07-24 03:49:32', 2),
(65, 14, 'Cafe đá xay caramel', 1, 306000, 6, '2025-07-24 03:52:46', 2),
(66, 14, 'Cafe truyền thống', 1, 270000, 6, '2025-07-24 03:53:17', 2),
(67, 14, 'Bạc xỉu', 1, 225000, 6, '2025-07-24 03:53:59', 2),
(68, 15, 'Cafe bạc hà', 1, 270000, 11, '2025-07-24 03:54:57', 2),
(72, 2, 'coffe chocolate', 1, 360000, 2, '2025-07-25 03:45:47', 2),
(73, 2, 'coffe chocolate', 1, 360000, 13, '2025-07-25 03:46:36', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadonnhap`
--

CREATE TABLE `hoadonnhap` (
  `MaHoaDon` int(11) NOT NULL,
  `MaHang` int(11) NOT NULL,
  `TenHang` varchar(100) NOT NULL,
  `SoLuongNhap` int(11) NOT NULL,
  `DonVi` varchar(20) NOT NULL,
  `DonGiaNhap` decimal(12,2) NOT NULL,
  `ThanhTien` decimal(12,2) NOT NULL,
  `NgayNhap` datetime NOT NULL DEFAULT current_timestamp(),
  `NguoiNhap` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `hoadonnhap`
--

INSERT INTO `hoadonnhap` (`MaHoaDon`, `MaHang`, `TenHang`, `SoLuongNhap`, `DonVi`, `DonGiaNhap`, `ThanhTien`, `NgayNhap`, `NguoiNhap`) VALUES
(1, 1, 'Cà phê Arabica', 50, 'kg', 240000.00, 12000000.00, '2025-07-07 09:15:00', 'admin'),
(2, 3, 'Đường trắng', 100, 'kg', 19000.00, 1900000.00, '2025-06-06 14:30:00', 'admin'),
(3, 5, 'Trà xanh Nhật Bản', 20, 'kg', 175000.00, 3500000.00, '2025-04-04 11:45:00', 'manager'),
(4, 7, 'Syrup caramel', 30, 'chai', 75000.00, 2250000.00, '2025-03-03 16:20:00', 'manager'),
(5, 5, 'Trà xanh Nhật Bản', 50, 'kg', 180000.00, 9000000.00, '2025-07-17 10:19:34', NULL),
(6, 3, 'Đường trắng', 50, 'kg', 20000.00, 1000000.00, '2025-07-17 10:19:34', NULL),
(7, 3, 'Đường trắng', 50, 'kg', 20000.00, 1000000.00, '2025-07-17 10:21:54', NULL),
(8, 2, 'Cà phê Robusta', 50, 'kg', 200000.00, 10000000.00, '2025-07-22 20:39:55', NULL),
(9, 1, 'Cà phê Arabica', 50, 'kg', 250000.00, 12500000.00, '2025-07-25 11:43:14', NULL),
(10, 2, 'Cà phê Robusta', 50, 'kg', 200000.00, 10000000.00, '2025-07-25 11:43:14', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

CREATE TABLE `khachhang` (
  `maKH` int(11) NOT NULL,
  `tenKH` varchar(100) NOT NULL,
  `soDienThoai` varchar(20) DEFAULT NULL,
  `vip` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `khachhang`
--

INSERT INTO `khachhang` (`maKH`, `tenKH`, `soDienThoai`, `vip`) VALUES
(2, 'nguyễn văn a', '0385554444', 1),
(3, 'tiến', '333333', 1),
(4, 'nguyễn văn a', '0555559995', 1),
(5, 'nguyễn văn b', '0255555444', 1),
(6, 'nguyễn văn he', '05555544444', 0),
(7, 'hhhooooo', '0424466645', 1),
(8, 'hahahha', '045645432', 1),
(9, 'phạm', '03457557554', 1),
(10, 'nguyễn văn a', '555', 0),
(11, 'nguyễn văn b', '0550525555', 1),
(12, 'hhhooooo', '04253444', 1),
(13, 'tiến', '85855757', 1),
(14, 'honnnnn', '035489999944', 1),
(15, 'nguyễn văn he', '0888555554', 1),
(16, 'hoàng', '098164275', 1),
(17, 'nhudat', '012345678', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khohang`
--

CREATE TABLE `khohang` (
  `MaHang` int(11) NOT NULL,
  `TenHang` varchar(100) NOT NULL,
  `SoLuong` int(11) NOT NULL DEFAULT 0,
  `DonVi` varchar(20) NOT NULL,
  `DonGia` decimal(12,2) NOT NULL,
  `TrangThai` enum('Đầy đủ','Đủ dùng','Sắp hết','Cần nhập') NOT NULL DEFAULT 'Đầy đủ',
  `GhiChu` text DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NgayCapNhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `khohang`
--

INSERT INTO `khohang` (`MaHang`, `TenHang`, `SoLuong`, `DonVi`, `DonGia`, `TrangThai`, `GhiChu`, `NgayTao`, `NgayCapNhat`) VALUES
(1, 'Cà phê Arabica', 50, 'kg', 250000.00, 'Đầy đủ', 'Nhập từ Đà Lạt, hạt loại 1', '2025-07-17 03:19:00', '2025-07-25 04:43:14'),
(2, 'Cà phê Robusta', 58, 'kg', 200000.00, 'Đầy đủ', 'Nhập từ Buôn Ma Thuột', '2025-07-17 03:19:00', '2025-07-25 04:43:14'),
(3, 'Đường trắng', 50, 'kg', 20000.00, 'Đầy đủ', 'Đường tinh luyện', '2025-07-17 03:19:00', '2025-07-23 04:04:13'),
(4, 'Sữa đặc Ông Thọ', 35, 'hộp', 15000.00, 'Đủ dùng', 'Hạn sử dụng 12 tháng', '2025-07-17 03:19:00', '2025-07-17 03:19:00'),
(5, 'Trà xanh Nhật Bản', 53, 'kg', 180000.00, 'Đầy đủ', 'Matcha cao cấp', '2025-07-17 03:19:00', '2025-07-17 03:19:34'),
(6, 'Cốc giấy 12oz', 50, 'kg', 5000.00, 'Đầy đủ', 'Dùng cho takeaway', '2025-07-17 03:19:00', '2025-07-23 04:04:09'),
(7, 'Syrup caramel', 15, 'chai', 80000.00, 'Đủ dùng', 'Nhập khẩu từ Pháp', '2025-07-17 03:19:00', '2025-07-17 03:19:00'),
(8, 'Hạt cacao', 50, 'kg', 150000.00, 'Đầy đủ', 'Nguyên chất 100%', '2025-07-17 03:19:00', '2025-07-22 14:16:40'),
(9, 'Túi giấy đựng', 150, 'cái', 300.00, 'Đầy đủ', 'Túi đựng mang về', '2025-07-17 03:19:00', '2025-07-17 03:19:00');

--
-- Bẫy `khohang`
--
DELIMITER $$
CREATE TRIGGER `update_inventory_status` BEFORE INSERT ON `khohang` FOR EACH ROW BEGIN
    -- Update status based on quantity for new items
    IF NEW.SoLuong <= 0 THEN
        SET NEW.TrangThai = 'Cần nhập';
    ELSEIF NEW.SoLuong < 10 THEN
        SET NEW.TrangThai = 'Sắp hết';
    ELSEIF NEW.SoLuong < 50 THEN
        SET NEW.TrangThai = 'Đủ dùng';
    ELSE
        SET NEW.TrangThai = 'Đầy đủ';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `update_inventory_status_on_update` BEFORE UPDATE ON `khohang` FOR EACH ROW BEGIN
    -- Update status based on quantity when quantity changes
    IF NEW.SoLuong <= 0 THEN
        SET NEW.TrangThai = 'Cần nhập';
    ELSEIF NEW.SoLuong < 10 THEN
        SET NEW.TrangThai = 'Sắp hết';
    ELSEIF NEW.SoLuong < 50 THEN
        SET NEW.TrangThai = 'Đủ dùng';
    ELSE
        SET NEW.TrangThai = 'Đầy đủ';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichsuthanhtoan`
--

CREATE TABLE `lichsuthanhtoan` (
  `id` int(11) NOT NULL,
  `tenKhachHang` varchar(100) DEFAULT NULL,
  `tenNhanVien` varchar(100) DEFAULT NULL,
  `soBan` int(11) DEFAULT NULL,
  `tenMon` varchar(100) DEFAULT NULL,
  `soLuong` int(11) DEFAULT NULL,
  `giaTien` double DEFAULT NULL,
  `tongTien` double DEFAULT NULL,
  `ngayThanhToan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `lichsuthanhtoan`
--

INSERT INTO `lichsuthanhtoan` (`id`, `tenKhachHang`, `tenNhanVien`, `soBan`, `tenMon`, `soLuong`, `giaTien`, `tongTien`, `ngayThanhToan`) VALUES
(2, 'hoàng', 'Trần Thị B', 1, 'Cafe sữa tươi trân châu', 1, 225000, 225000, '2025-07-25 03:17:15'),
(3, 'A', 'Trần Thị B', 3, 'bơ nè', 1, 200000, 12622522, '2025-07-16 04:26:32'),
(5, 'A', 'Trần Thị B', 3, 'dâu nè', 1, 400000, 12622522, '2025-07-16 04:26:32'),
(6, 'A', 'Trần Thị B', 3, 'sữa chua hoa quả', 1, 2222222, 12622522, '2025-07-16 04:26:32'),
(8, 'A', 'Trần Thị B', 3, 'bơ nè', 1, 200000, 12622522, '2025-07-16 04:26:32'),
(9, 'A', 'Trần Thị B', 3, 'chanh leo nè', 1, 3000000, 12622522, '2025-07-16 04:26:32'),
(10, 'nhudat', 'Trần Thị B', 9, 'Cafe đá xay caramel', 3, 1020000, 3060000, '2025-07-25 04:49:34'),
(11, 'A', 'Trần Thị B', 3, 'bơ nè', 1, 200000, 12622522, '2025-07-16 04:26:32'),
(13, 'A', 'Trần Thị B', 3, 'dâu nè', 1, 400000, 12622522, '2025-07-16 04:26:32'),
(14, 'nguyễn văn a', 'Trần Thị B', 2, 'dâu nè', 2, 800000, 800000, '2025-07-23 03:38:36'),
(15, 'tiến', 'Trần Thị B', 2, 'Trà vải dâu', 2, 480000, 480000, '2025-07-23 04:15:07'),
(20, 'tiến', 'Trần Thị B', 7, 'bơ nè', 1, 200000, 3000600, '2025-07-23 17:05:51'),
(22, 'tiến', 'Trần Thị B', 7, 'dâu nè', 3, 1200000, 3000600, '2025-07-23 17:05:51'),
(24, 'tiến', 'Trần Thị B', 7, 'dâu nè', 3, 1200000, 3000600, '2025-07-23 17:05:51'),
(25, 'tiến', 'Ngọc Ánh', 7, 'bơ nè', 2, 400000, 3000600, '2025-07-23 17:05:51'),
(26, 'nguyễn văn a', 'Trần Thị B', 3, 'Cam ép', 1, 250000, 560000, '2025-07-23 17:07:36'),
(27, 'nguyễn văn a', 'Trần Thị B', 3, 'chicano coffee', 1, 310000, 560000, '2025-07-23 17:07:36'),
(29, 'nguyễn văn a', 'Ngọc Anh', 1, 'Cafe truyền thống', 1, 300000, 850000, '2025-07-23 17:09:56'),
(30, 'nguyễn văn a', 'Ngọc Anh', 1, 'Cafe truyền thống', 1, 300000, 850000, '2025-07-23 17:09:56'),
(31, 'nguyễn văn a', 'Ngọc Anh', 1, 'Cam ép', 1, 250000, 850000, '2025-07-23 17:09:56'),
(32, 'nguyễn văn a', 'Ngọc Anh', 1, 'chicano coffee', 2, 620000, 620000, '2025-07-23 17:13:23'),
(33, 'nguyễn văn a', 'Trần Thị B', 1, 'Bạc xỉu', 2, 500000, 500000, '2025-07-23 21:44:17'),
(34, 'tiến', 'Trần Thị B', 1, 'Bạc xỉu', 1, 250000, 250000, '2025-07-23 21:47:30'),
(35, 'nguyễn văn a', 'Trần Thị B', 3, 'Cafe truyền thống', 2, 600000, 3020000, '2025-07-23 21:48:24'),
(36, 'nguyễn văn a', 'Trần Thị B', 3, 'Cafe truyền thống', 4, 1200000, 3020000, '2025-07-23 21:48:24'),
(37, 'nguyễn văn a', 'Trần Thị B', 3, 'Cafe sữa đá', 1, 330000, 3020000, '2025-07-23 21:48:24'),
(38, 'nguyễn văn a', 'Trần Thị B', 3, 'Cafe sữa đá', 1, 330000, 3020000, '2025-07-23 21:48:24'),
(39, 'nguyễn văn a', 'Trần Thị B', 3, 'chicano coffee', 1, 310000, 3020000, '2025-07-23 21:48:24'),
(40, 'nguyễn văn a', 'Trần Thị B', 3, 'Cafe sữa tươi trân châu', 1, 250000, 3020000, '2025-07-23 21:48:24'),
(42, 'tiến', 'Trần Thị B', 7, 'Cafe sữa đá', 1, 330000, 330000, '2025-07-23 21:51:29'),
(43, 'nguyễn văn b', 'Trần Thị B', 4, 'Bạc xỉu', 1, 250000, 250000, '2025-07-23 21:52:24'),
(44, 'hahahha', 'Ngọc Anh', 1, 'Bạc xỉu', 1, 250000, 250000, '2025-07-23 21:54:25'),
(45, 'phạm', 'Hoàng Phúc', 1, 'Bạc xỉu', 1, 250000, 560000, '2025-07-23 21:57:59'),
(46, 'phạm', 'Trần Thị B', 1, 'chicano coffee', 1, 310000, 560000, '2025-07-23 21:57:59'),
(48, 'nguyễn văn he', 'Trần Thị B', 5, 'Cafe sữa đá', 1, 330000, 330000, '2025-07-23 22:17:23'),
(49, 'hhhooooo', 'Trần Thị B', 6, 'Cam ép', 1, 250000, 250000, '2025-07-23 22:17:26'),
(50, 'nguyễn văn a', 'Trần Thị B', 2, 'Cafe truyền thống', 1, 300000, 300000, '2025-07-23 22:18:16'),
(51, 'nguyễn văn a', 'Trần Thị B', 12, 'Cam ép', 2, 500000, 770000, '2025-07-24 04:12:20'),
(52, 'nguyễn văn a', 'Trần Thị B', 12, 'Cafe truyền thống', 1, 270000, 770000, '2025-07-24 04:12:20');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `menu`
--

CREATE TABLE `menu` (
  `maMon` int(11) NOT NULL,
  `tenMon` varchar(100) NOT NULL,
  `gia` double NOT NULL,
  `hinhAnh` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `menu`
--

INSERT INTO `menu` (`maMon`, `tenMon`, `gia`, `hinhAnh`) VALUES
(9, 'Cafe sữa đá', 330000, 'images/Cafe sữa đá.jpg'),
(10, 'Cafe truyền thống', 300000, 'images/Cafe truyền thống.jpg'),
(13, 'Cam ép', 250000, 'images/Cam ép.jpg'),
(14, 'Chocalate coffee', 250000, 'images/Chocolate coffee.jpg'),
(15, 'Cafe bạc hà', 300000, 'images/Cà phê bạc hà (Mint coffee).jpg'),
(17, 'Cafe kem tươi', 400000, 'images/Cà phê kem tươi Ý.jpg'),
(18, 'Cafe sữa tươi trân châu', 250000, 'images/Cà phê sữa tươi trân châu đường đen.jpg'),
(19, 'Cafe đá xay caramel', 340000, 'images/Cà phê đá xay caramel.jpg'),
(20, 'Trà chanh leo', 300000, 'images/Trà chanh leo.jpg'),
(22, 'Trà mâm xôi', 320000, 'images/Trà mâm xôi.jpg'),
(23, 'Trà sữa kem dâu', 360000, 'images/Trà sữa kem dâu.jpg'),
(24, 'Trà vải dâu', 240000, 'images/Trà vải dâu.jpg'),
(26, 'chicano coffee', 310000, 'images/chicano coffee.jpg'),
(27, 'coffe chocolate', 400000, 'images/coffe chocolate.jpg'),
(28, 'coffee tím ', 230000, 'images/coffee tim.jpg'),
(29, 'matcha latte', 340000, 'images/matcha latte.jpg'),
(30, 'cafeeeeee', 25000, 'images/2.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhanvien`
--

CREATE TABLE `nhanvien` (
  `maNV` int(11) NOT NULL,
  `tenNV` varchar(100) DEFAULT NULL,
  `sdt` varchar(15) DEFAULT NULL,
  `gioiTinh` enum('Nam','Nữ') DEFAULT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `viTri` varchar(50) DEFAULT NULL,
  `luongCoBan` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `nhanvien`
--

INSERT INTO `nhanvien` (`maNV`, `tenNV`, `sdt`, `gioiTinh`, `diaChi`, `viTri`, `luongCoBan`) VALUES
(1, 'Nguyễn Như  Đạt', '0901234567', 'Nam', 'Hà Nội', 'Quản Lý', 2000000),
(2, 'Trần Thị B', '0909876543', 'Nữ', 'TP HCM', 'Nhân viên', 1000000),
(3, 'Ngọc Anh', '56546422', 'Nam', 'Hà Nội', 'Nhân Viên', 1000000),
(4, 'Ngọc Ánh', '544645646464', 'Nữ', 'Hà Nội', 'Nhân Viên', 2000000),
(5, 'Hoàng Phúc', '0358416994', 'Nam', 'Hà Nội ', 'Nhân viên', 1000000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan`
--

CREATE TABLE `taikhoan` (
  `tenDangNhap` varchar(50) NOT NULL,
  `matKhau` varchar(100) DEFAULT NULL,
  `quyenTruyCap` enum('Admin','NhanVien') DEFAULT NULL,
  `maNV` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan`
--

INSERT INTO `taikhoan` (`tenDangNhap`, `matKhau`, `quyenTruyCap`, `maNV`) VALUES
('admin', '123456', 'Admin', 1),
('anhhhh', '123456', 'NhanVien', 4),
('hoangphuc', '123456', 'NhanVien', 5),
('nhanvien', '123456', 'NhanVien', 2),
('thungan', '123456', 'NhanVien', 3);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `vw_hangcannhap`
-- (See below for the actual view)
--
CREATE TABLE `vw_hangcannhap` (
`MaHang` int(11)
,`TenHang` varchar(100)
,`SoLuong` int(11)
,`DonVi` varchar(20)
,`DonGia` decimal(12,2)
,`TrangThai` enum('Đầy đủ','Đủ dùng','Sắp hết','Cần nhập')
,`GhiChu` text
,`NgayTao` timestamp
,`NgayCapNhat` timestamp
);

-- --------------------------------------------------------

--
-- Cấu trúc cho view `vw_hangcannhap`
--
DROP TABLE IF EXISTS `vw_hangcannhap`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_hangcannhap`  AS SELECT `khohang`.`MaHang` AS `MaHang`, `khohang`.`TenHang` AS `TenHang`, `khohang`.`SoLuong` AS `SoLuong`, `khohang`.`DonVi` AS `DonVi`, `khohang`.`DonGia` AS `DonGia`, `khohang`.`TrangThai` AS `TrangThai`, `khohang`.`GhiChu` AS `GhiChu`, `khohang`.`NgayTao` AS `NgayTao`, `khohang`.`NgayCapNhat` AS `NgayCapNhat` FROM `khohang` WHERE `khohang`.`TrangThai` in ('Cần nhập','Sắp hết') ORDER BY CASE WHEN `khohang`.`TrangThai` = 'Cần nhập' THEN 0 ELSE 1 END ASC, `khohang`.`SoLuong` ASC ;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `ban`
--
ALTER TABLE `ban`
  ADD PRIMARY KEY (`soBan`);

--
-- Chỉ mục cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`id`),
  ADD KEY `maKH` (`maKH`),
  ADD KEY `fk_hoadon_nhanvien` (`maNV`);

--
-- Chỉ mục cho bảng `hoadonnhap`
--
ALTER TABLE `hoadonnhap`
  ADD PRIMARY KEY (`MaHoaDon`),
  ADD KEY `idx_hoadonnhap_ngaynhap` (`NgayNhap`),
  ADD KEY `idx_hoadonnhap_mahang` (`MaHang`);

--
-- Chỉ mục cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  ADD PRIMARY KEY (`maKH`);

--
-- Chỉ mục cho bảng `khohang`
--
ALTER TABLE `khohang`
  ADD PRIMARY KEY (`MaHang`),
  ADD KEY `idx_khohang_trangthai` (`TrangThai`);

--
-- Chỉ mục cho bảng `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`maMon`);

--
-- Chỉ mục cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`maNV`);

--
-- Chỉ mục cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`tenDangNhap`),
  ADD KEY `maNV` (`maNV`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT cho bảng `hoadonnhap`
--
ALTER TABLE `hoadonnhap`
  MODIFY `MaHoaDon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  MODIFY `maKH` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `khohang`
--
ALTER TABLE `khohang`
  MODIFY `MaHang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `lichsuthanhtoan`
--
ALTER TABLE `lichsuthanhtoan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT cho bảng `menu`
--
ALTER TABLE `menu`
  MODIFY `maMon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  MODIFY `maNV` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `hoadonnhap`
--
ALTER TABLE `hoadonnhap`
  ADD CONSTRAINT `hoadonnhap_ibfk_1` FOREIGN KEY (`MaHang`) REFERENCES `khohang` (`MaHang`);

--
-- Các ràng buộc cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD CONSTRAINT `taikhoan_ibfk_1` FOREIGN KEY (`maNV`) REFERENCES `nhanvien` (`maNV`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
