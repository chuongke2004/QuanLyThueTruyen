-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th6 10, 2025 lúc 03:17 AM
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
-- Cấu trúc bảng cho bảng `doanhthu`
--

CREATE TABLE `doanhthu` (
  `MaDoanhThu` varchar(10) NOT NULL,
  `MaPhieu` varchar(10) NOT NULL,
  `NgayThanhToan` date DEFAULT NULL,
  `TongTien` double DEFAULT NULL,
  `PhuongThucTT` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `doanhthu`
--

INSERT INTO `doanhthu` (`MaDoanhThu`, `MaPhieu`, `NgayThanhToan`, `TongTien`, `PhuongThucTT`) VALUES
('DT001', 'P001', '2025-06-01', 17000, 'Tiền mặt'),
('DT002', 'P002', '2025-06-02', 24000, 'Chuyển khoản'),
('DT003', 'P003', '2025-06-03', 15000, 'Tiền mặt'),
('DT004', 'P004', '2025-06-01', 6000, 'Tiền mặt'),
('DT005', 'P005', '2025-06-02', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

CREATE TABLE `khachhang` (
  `MaKH` int(10) NOT NULL,
  `TenKH` varchar(100) DEFAULT NULL,
  `SDT` varchar(15) DEFAULT NULL,
  `DiaChi` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `khachhang`
--

INSERT INTO `khachhang` (`MaKH`, `TenKH`, `SDT`, `DiaChi`) VALUES
(1, 'Nguyen Van A', '0909123456', '123 Lê Lợi, Q.1'),
(2, 'Tran Thi B', '0911222333', '456 Trần Hưng Đạo, Q.5'),
(3, 'Le Van C', '0988777666', '789 CMT8, Q.10'),
(4, 'Pham Thi D', '0933444555', '321 Nguyễn Trãi, Q.3'),
(5, 'Vo Van E', '0977888999', '654 Nguyễn Oanh, Gò Vấp'),
(6, 'chuong', '115', '1'),
(7, 'chuong1234', '0123', 'bn'),
(8, 'chuongle2', '0213556', 'hn'),
(9, 'Lê Đăng Chương', '03652774999', 'Kiên Giang'),
(10, 'Lê Đăng Chương Ke', '1234', 'Cà Mau'),
(12, 'Lê Đăng Chương', '03652774999', 'Kiên Giang'),
(13, 'Tèo', '123456889', 'Bình Dương'),
(24, 'Lê Đăng Dương', '0358277489', 'Bác Ninh'),
(25, 'Lê Đăng Dương', '0385277489', 'Bắc Ninh'),
(27, 'Lê Thành Đạt', '0385277499', 'Hà Nội');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieuthue`
--

CREATE TABLE `phieuthue` (
  `MaPhieu` varchar(10) NOT NULL,
  `MaKH` varchar(10) DEFAULT NULL,
  `NgayThue` varchar(20) DEFAULT NULL,
  `NgayTra` varchar(20) DEFAULT NULL,
  `TinhTrang` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieuthue`
--

INSERT INTO `phieuthue` (`MaPhieu`, `MaKH`, `NgayThue`, `NgayTra`, `TinhTrang`) VALUES
('MKD21', 'MK1', '2025-05-22', '2025-05-26', NULL),
('P001', 'KH01', '2025-06-01', '2025-06-19', 'Đang thuê'),
('P002', 'KH02', '2025-06-02', '2025-06-06', 'Đã trả'),
('P003', 'KH03', '2025-06-03', '2025-06-08', 'Đã trả'),
('P004', 'KH04', '2025-06-01', '2025-06-04', 'Đã trả'),
('P005', 'KH05', '2025-06-02', '2025-06-07', 'Đã trả'),
('P546', 'KH01', '2013-02-15', '2017-12-26', 'Đã trả');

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
(4, 'nam', '0123456789', '1', 'khach'),
(5, 'chuongteo123', '123456789', '1', 'khach'),
(6, 'chuong123', '0123', '1', 'khach'),
(7, 'dat2004', '123456789', '1', 'khach'),
(8, 'chuongke2004', '0385277489', '1', 'khach'),
(9, 'chuongdat2004', '0385277499', '1', 'khach');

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
('T005', 'Thám tử Kindaichi', 'Trinh thám', 'Yōzaburō Kanari', 8, 6000),
('T006', 'Thám tử lừng danh', 'Trinh thám', 'Gosho Aoyama', 20, 7000),
('T007', 'Fairy Tail', 'Phiêu lưu', 'Hiro Mashima', 15, 7500),
('T008', 'Dragon Ball', 'Hành động', 'Akira Toriyama', 25, 8000),
('T009', 'Bleach', 'Hành động', 'Tite Kubo', 10, 7500),
('T010', 'Detective School Q', 'Trinh thám', 'Seimaru Amagi', 12, 7000),
('T011', 'Black Clover', 'Giả tưởng', 'Yūki Tabata', 10, 7200),
('T012', 'My Hero Academia', 'Hành động', 'Kōhei Horikoshi', 18, 7800),
('T013', 'Fullmetal Alchemist', 'Giả tưởng', 'Hiromu Arakawa', 14, 7500),
('T014', 'Tokyo Revengers', 'Phiêu lưu', 'Ken Wakui', 9, 7600),
('T015', 'Chainsaw Man', 'Kinh dị', 'Tatsuki Fujimoto', 8, 8000),
('T016', 'Jujutsu Kaisen', 'Hành động', 'Gege Akutami', 16, 7800),
('T017', 'Attack on Titan', 'Giả tưởng', 'Hajime Isayama', 20, 8500),
('T018', 'Demon Slayer', 'Phiêu lưu', 'Koyoharu Gotouge', 22, 8300),
('T019', 'Death Note', 'Kỳ bí', 'Tsugumi Ohba', 12, 7000),
('T020', 'Mob Psycho 100', 'Hài hước', 'ONE', 10, 7100),
('T021', 'Spy x Family', 'Hài hước', 'Tatsuya Endo', 15, 7900),
('T022', 'Blue Lock', 'Thể thao', 'Muneyuki Kaneshiro', 10, 7400),
('T023', 'Haikyuu!!', 'Thể thao', 'Haruichi Furudate', 18, 7700),
('T024', 'Bakuman', 'Học đường', 'Tsugumi Ohba', 14, 7000),
('T025', 'Noragami', 'Hành động', 'Adachitoka', 11, 7200),
('T026', 'Berserk', 'Hành động', 'Kentaro Miura', 10, 9000),
('T027', 'Vagabond', 'Lịch sử', 'Takehiko Inoue', 12, 8800),
('T028', 'Great Teacher Onizuka', 'Hài hước', 'Tooru Fujisawa', 14, 7400),
('T029', 'Hellsing', 'Kinh dị', 'Kouta Hirano', 9, 8300),
('T030', 'Claymore', 'Hành động', 'Norihiro Yagi', 11, 8200),
('T031', 'Erased', 'Kỳ bí', 'Kei Sanbe', 13, 8000),
('T032', 'Akame ga Kill!', 'Hành động', 'Takahiro', 10, 7500),
('T033', 'Zetman', 'Siêu anh hùng', 'Masakazu Katsura', 8, 7200),
('T034', 'Ajin', 'Giả tưởng', 'Gamon Sakurai', 12, 7700),
('T035', 'Parasyte', 'Kinh dị', 'Hitoshi Iwaaki', 10, 7800),
('T036', 'Monster', 'Trinh thám', 'Naoki Urasawa', 15, 8500),
('T037', 'Pluto', 'Khoa học viễn tưởng', 'Naoki Urasawa', 11, 8300),
('T038', '20th Century Boys', 'Kỳ bí', 'Naoki Urasawa', 13, 8800),
('T039', 'Bakugou no Hero', 'Hành động', 'Horikoshi Kōhei', 10, 7500),
('T040', 'Kaguya-sama', 'Hài hước', 'Aka Akasaka', 16, 7200),
('T041', 'Horimiya', 'Tình cảm', 'HERO', 14, 7300),
('T042', 'Owari no Seraph', 'Giả tưởng', 'Takaya Kagami', 10, 7700),
('T043', 'Ao Haru Ride', 'Tình cảm', 'Io Sakisaka', 12, 7000),
('T044', 'Nisekoi', 'Hài hước', 'Naoshi Komi', 18, 7500),
('T045', 'Toradora!', 'Tình cảm', 'Yuyuko Takemiya', 9, 7100),
('T046', 'Golden Kamuy', 'Lịch sử', 'Satoru Noda', 15, 8200),
('T047', 'Beastars', 'Giả tưởng', 'Paru Itagaki', 11, 7400),
('T048', 'Black Bullet', 'Hành động', 'Shiden Kanzaki', 13, 7900),
('T049', 'The Promised Neverland', 'Kinh dị', 'Kaiu Shirai', 12, 8100),
('T050', 'Re:Zero', 'Giả tưởng', 'Tappei Nagatsuki', 10, 8500),
('T051', 'Sword Art Online', 'Hành động', 'Reki Kawahara', 18, 9000),
('T052', 'Accel World', 'Khoa học viễn tưởng', 'Reki Kawahara', 10, 8200),
('T053', 'Btooom!', 'Hành động', 'Junya Inoue', 12, 7800),
('T054', 'Deadman Wonderland', 'Kinh dị', 'Jinsei Kataoka', 14, 8000),
('T055', 'Mirai Nikki', 'Kỳ bí', 'Sakae Esuno', 11, 8200),
('T056', 'No Game No Life', 'Giả tưởng', 'Yuu Kamiya', 9, 8500),
('T057', 'Yamada-kun and the 7 Witches', 'Hài hước', 'Miki Yoshikawa', 12, 7400),
('T058', 'Dorohedoro', 'Giả tưởng', 'Q Hayashida', 10, 8700),
('T059', 'Kakegurui', 'Tâm lý', 'Homura Kawamoto', 15, 8800),
('T060', 'Shokugeki no Soma', 'Ẩm thực', 'Yuto Tsukuda', 14, 7600),
('T061', 'Dr. Stone', 'Khoa học viễn tưởng', 'Riichiro Inagaki', 13, 7700),
('T062', 'Gintama', 'Hài hước', 'Hideaki Sorachi', 20, 7900),
('T063', 'Assassination Classroom', 'Hành động', 'Yūsei Matsui', 18, 7800),
('T064', 'Saiki Kusuo no Psi-nan', 'Hài hước', 'Shūichi Asō', 12, 7600),
('T065', 'SKET Dance', 'Hài hước', 'Kenta Shinohara', 10, 7300),
('T066', 'To Love-Ru', 'Lãng mạn', 'Saki Hasemi', 11, 7200),
('T067', 'D.Gray-man', 'Hành động', 'Katsura Hoshino', 16, 8100),
('T068', 'Nana', 'Tình cảm', 'Ai Yazawa', 13, 7000),
('T069', 'Skip Beat!', 'Hài hước', 'Yoshiki Nakamura', 10, 7500),
('T070', 'Kimi ni Todoke', 'Tình cảm', 'Karuho Shiina', 12, 7200),
('T071', 'Orange', 'Tình cảm', 'Ichigo Takano', 10, 7300),
('T072', 'Tonari no Kaibutsu-kun', 'Học đường', 'Robico', 9, 7000),
('T073', 'Akatsuki no Yona', 'Giả tưởng', 'Mizuho Kusanagi', 14, 7700),
('T074', 'Fruits Basket', 'Tình cảm', 'Natsuki Takaya', 13, 7800),
('T075', 'Chihayafuru', 'Thể thao', 'Yuki Suetsugu', 11, 7500),
('T200', 'Hello Word', 'Học Tập', 'Chương Và Đạt', 3, 26000);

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
-- Chỉ mục cho bảng `doanhthu`
--
ALTER TABLE `doanhthu`
  ADD PRIMARY KEY (`MaDoanhThu`),
  ADD KEY `MaPhieu` (`MaPhieu`);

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
-- AUTO_INCREMENT cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  MODIFY `MaKH` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
-- Các ràng buộc cho bảng `doanhthu`
--
ALTER TABLE `doanhthu`
  ADD CONSTRAINT `doanhthu_ibfk_1` FOREIGN KEY (`MaPhieu`) REFERENCES `phieuthue` (`MaPhieu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
