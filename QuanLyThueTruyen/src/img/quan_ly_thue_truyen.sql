-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th6 06, 2025 lúc 06:10 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quan_ly_thue_truyen`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietthue`
--

CREATE TABLE `chitietthue` (
  `MaPhieu` varchar(10) NOT NULL,
  `MaTruyen` varchar(10) NOT NULL,
  `SoLuong` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitietthue`
--

INSERT INTO `chitietthue` (`MaPhieu`, `MaTruyen`, `SoLuong`) VALUES
('P001', 'T001', 2),
('P001', 'T002', 1),
('P002', 'T003', 3),
('P003', 'T004', 2),
('P004', 'T005', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

CREATE TABLE `khachhang` (
  `MaKH` varchar(10) NOT NULL,
  `TenKH` varchar(100) DEFAULT NULL,
  `SDT` varchar(15) DEFAULT NULL,
  `DiaChi` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `khachhang`
--

INSERT INTO `khachhang` (`MaKH`, `TenKH`, `SDT`, `DiaChi`) VALUES
('KH01', 'Nguyen Van A', '0909123456', '123 Lê Lợi, Q.1'),
('KH02', 'Tran Thi B', '0911222333', '456 Trần Hưng Đạo, Q.5'),
('KH03', 'Le Van C', '0988777666', '789 CMT8, Q.10'),
('KH04', 'Pham Thi D', '0933444555', '321 Nguyễn Trãi, Q.3'),
('KH05', 'Vo Van E', '0977888999', '654 Nguyễn Oanh, Gò Vấp');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieuthue`
--

CREATE TABLE `phieuthue` (
  `MaPhieu` varchar(10) NOT NULL,
  `MaKH` varchar(10) DEFAULT NULL,
  `NgayThue` varchar(20) DEFAULT NULL,
  `NgayTra` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieuthue`
--

INSERT INTO `phieuthue` (`MaPhieu`, `MaKH`, `NgayThue`, `NgayTra`) VALUES
('P001', 'KH01', '2025-06-01', '2025-06-19'),
('P002', 'KH02', '2025-06-02', '2025-06-06'),
('P003', 'KH03', '2025-06-03', '2025-06-08'),
('P004', 'KH04', '2025-06-01', '2025-06-04'),
('P005', 'KH05', '2025-06-02', '2025-06-07'),
('P546', 'KH01', '2013-02-15', '2017-12-26');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan`
--

CREATE TABLE `taikhoan` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `sdt` varchar(20) DEFAULT NULL,
  `password` varchar(50) NOT NULL,
  `role` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan`
--

INSERT INTO `taikhoan` (`id`, `username`, `sdt`, `password`, `role`) VALUES
(1, 'chuong1', '0123456789', '1', 'admin'),
(2, 'khach1', '0987654321', '123', 'khach'),
(3, 'khach2', '0911111111', '456', 'khach'),
(4, 'nam', '0123456789', '1', 'khach');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `truyen`
--

CREATE TABLE `truyen` (
  `MaTruyen` varchar(10) NOT NULL,
  `TenTruyen` varchar(100) DEFAULT NULL,
  `TheLoai` varchar(50) DEFAULT NULL,
  `TacGia` varchar(50) DEFAULT NULL,
  `SoLuong` int(11) DEFAULT NULL,
  `GiaThue` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `truyen`
--

INSERT INTO `truyen` (`MaTruyen`, `TenTruyen`, `TheLoai`, `TacGia`, `SoLuong`, `GiaThue`) VALUES
('T001', 'Doraemona', 'Hài hước', 'Fujiko F. Fujio', 20, 5000),
('T002', 'Conan', 'Trinh thám', 'Gosho Aoyama', 15, 7000),
('T003', 'One Piece', 'Phiêu lưu', 'Eiichiro Oda', 10, 8000),
('T004', 'Naruto', 'Hành động', 'Masashi Kishimoto', 12, 7500),
('T005', 'Thám tử Kindaichi', 'Trinh thám', 'Yōzaburō Kanari', 8, 6000);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chitietthue`
--
ALTER TABLE `chitietthue`
  ADD PRIMARY KEY (`MaPhieu`,`MaTruyen`),
  ADD KEY `MaTruyen` (`MaTruyen`);

--
-- Chỉ mục cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  ADD PRIMARY KEY (`MaKH`);

--
-- Chỉ mục cho bảng `phieuthue`
--
ALTER TABLE `phieuthue`
  ADD PRIMARY KEY (`MaPhieu`),
  ADD KEY `MaKH` (`MaKH`);

--
-- Chỉ mục cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `truyen`
--
ALTER TABLE `truyen`
  ADD PRIMARY KEY (`MaTruyen`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chitietthue`
--
ALTER TABLE `chitietthue`
  ADD CONSTRAINT `chitietthue_ibfk_1` FOREIGN KEY (`MaPhieu`) REFERENCES `phieuthue` (`MaPhieu`),
  ADD CONSTRAINT `chitietthue_ibfk_2` FOREIGN KEY (`MaTruyen`) REFERENCES `truyen` (`MaTruyen`);

--
-- Các ràng buộc cho bảng `phieuthue`
--
ALTER TABLE `phieuthue`
  ADD CONSTRAINT `phieuthue_ibfk_1` FOREIGN KEY (`MaKH`) REFERENCES `khachhang` (`MaKH`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
