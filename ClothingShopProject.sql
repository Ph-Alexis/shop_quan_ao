-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 01, 2024 lúc 10:07 AM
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
-- Cơ sở dữ liệu: `clothingshopproject`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admin`
--

CREATE TABLE `admin` (
  `id` int(100) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `pass` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `admin`
--

INSERT INTO `admin` (`id`, `userid`, `pass`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `userid` int(100) NOT NULL,
  `productid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `price` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `cart`
--

INSERT INTO `cart` (`id`, `userid`, `productid`, `name`, `quantity`, `price`) VALUES
(10, 0, 12, 'T-shirt', 1, 350),
(13, 0, 14, 'New Shirt', 1, 600),
(16, 0, 15, 'mi note 8', 1, 20000),
(24, 4, 12, 'T-shirt', 1, 350);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `userid` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `phone` int(100) NOT NULL,
  `mobnumber` int(100) NOT NULL,
  `txid` varchar(100) NOT NULL,
  `totalproduct` varchar(100) NOT NULL,
  `totalprice` int(100) NOT NULL,
  `status` varchar(100) DEFAULT NULL,
  `created_at` timestamp(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `userid`, `name`, `address`, `phone`, `mobnumber`, `txid`, `totalproduct`, `totalprice`, `status`, `created_at`) VALUES
(4, 3, 'ashiqur', 'dhaka', 5655, 5996, 'asd415adf4', '13 (1) ', 400, 'cancel', '2022-09-04 18:18:17.725537');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product`
--

CREATE TABLE `product` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `catagory` varchar(100) NOT NULL,
  `description` varchar(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `Price` int(100) NOT NULL,
  `imgname` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product`
--

INSERT INTO `product` (`id`, `name`, `catagory`, `description`, `quantity`, `Price`, `imgname`) VALUES
(19, 'Bộ thể thao chống gió đen', 'sports', '', 0, 499, 'sports10.jpg'),
(20, 'Bộ thể thao chống gió trắng', 'sports', '', 0, 499, 'sports9.jpg'),
(21, 'Bộ quần áo chạy bộ đen', 'sports', '', 0, 399, 'sports8.jpg'),
(22, 'Bộ quần áo chạy bộ trắng', 'sports', '', 0, 399, 'sports7.jpg'),
(23, 'Quần áo thể thao đen', 'sports', '', 0, 249, 'sports5.jpg'),
(24, 'Quần áo thể thao trắng', 'sports', '', 0, 249, 'sports4.jpg'),
(25, 'Quần áo thể dục nâu', 'sports', '', 0, 349, 'sports3.jpg'),
(26, 'Quần áo thể dục đen', 'sports', '', 0, 349, 'sports2.jpg'),
(27, 'Quần áo thể dục kem', 'sports', '', 0, 349, 'sports1.jpg'),
(28, 'Set quần áo thể thao ngắn', 'sports', '', 0, 209, 'sports6.jpg'),
(29, 'Đồ ngủ bé gái hình trái tim', 'kids', '', 0, 159, 'kids10.jpg'),
(30, 'Đồ ngủ bé gái hình gấu trúc ', 'kids', '', 0, 159, 'kids9.jpg'),
(31, 'Đồ ngủ bé gái hình mèo', 'kids', '', 0, 159, 'kids8.jpg'),
(32, 'Đồ ngủ bé gái hình koala', 'kids', '', 0, 159, 'kids7.jpg'),
(33, 'Đồ ngủ bé gái mặt gấu trúc', 'kids', '', 0, 159, 'kids6.jpg'),
(34, 'Đồ ngủ bé trai hình mặt trăng', 'kids', '', 0, 159, 'kids5.jpg'),
(35, 'Đồ ngủ bé trai hình đồ chơi', 'kids', '', 0, 159, 'kids4.jpg'),
(36, 'Đồ ngủ bé trai hình xe lửa', 'kids', '', 0, 159, 'kids3.jpg'),
(37, 'Đồ ngủ bé trai hình koala', 'kids', '', 0, 159, 'kids2.jpg'),
(38, 'Đồ ngủ bé trai sọc xanh', 'kids', '', 0, 159, 'kids1.jpg'),
(39, 'Chân váy xòe phối nơ', 'women', '', 0, 129, 'women10.jpg'),
(40, 'Chân váy xếp đính nơ', 'women', '', 0, 125, 'women9.jpg'),
(41, 'Chân váy xòe tầng cột nơ', 'women', '', 0, 139, 'women8.jpg'),
(42, 'Chân váy gấp viền trắng', 'women', '', 0, 145, 'women7.jpg'),
(43, 'Chân váy xòe', 'women', '', 0, 119, 'women6.jpg'),
(44, 'Áo len tay dài cổ tròn', 'women', '', 0, 174, 'women5.jpg'),
(45, 'Áo croptop cổ vuông', 'women', '', 0, 109, 'women4.jpg'),
(46, 'Áo thun ngắn', 'women', '', 0, 150, 'women3.jpg'),
(48, 'Áo sơ mi polo ', 'women', '', 0, 139, 'women2.jpg'),
(49, 'Áo thun polo tay ngắn', 'women', '', 0, 127, 'women1.jpg'),
(50, 'Quần âu đen', 'men', '', 0, 299, 'men10.jpg'),
(51, 'Quần short có khóa kéo', 'men', '', 0, 229, 'men9.jpg'),
(52, 'Quần ngắn túi hộp', 'men', '', 0, 239, 'men8.jpg'),
(53, 'Quần âu dáng suông', 'men', '', 0, 299, 'men7.jpg'),
(54, 'Áo dệt cổ polo', 'men', '', 0, 259, 'men6.jpg'),
(55, 'Áo polo trơn ', 'men', '', 0, 249, 'men5.jpg'),
(56, 'Áo sơ mi tay dài đen', 'men', '', 0, 349, 'men4.jpg'),
(57, 'Áo sơ mi tay dài sọc xanh', 'men', '', 0, 349, 'men3.jpg'),
(58, 'Áo polo cổ mở', 'men', '', 0, 209, 'men2.jpg'),
(59, 'Áo len tay dài cổ V', 'men', '', 0, 309, 'men1.jpg'),
(64, 'Quần short kaki túi hộp', 'sales', '', 0, 159, 'sales5.jpg'),
(65, 'Quần short vải nỉ', 'sales', '', 0, 149, 'sales4.jpg'),
(66, 'Áo sơ mi unisex', 'sales', '', 0, 137, 'sales3.jpg'),
(67, 'Áo thun Double Line', 'sales', '', 0, 129, 'sales2.jpg'),
(68, 'Áo sơ mi tay ngắn sọc xám', 'sales', '', 0, 179, 'sales1.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `f_name` varchar(100) NOT NULL,
  `l_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pass` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `f_name`, `l_name`, `email`, `pass`) VALUES
(1, 'Ami', 'vai', 'anik@gmail.com', 81),
(2, 'Ami', 'vai', 'anik98bc@gmail.com', 9),
(3, 'ashiqur', 'anik', 'ashiqur.anik25@gmail.com', 9),
(4, 'arif', 'vai', 'arif@gmail.com', 81);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `product`
--
ALTER TABLE `product`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
