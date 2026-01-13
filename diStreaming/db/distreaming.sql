-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2025 at 09:51 PM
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
-- Database: `distreaming`
--

-- --------------------------------------------------------

--
-- Table structure for table `has_category`
--

CREATE TABLE `has_category` (
  `id_movie` int(11) NOT NULL,
  `id_category` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `has_category`
--

INSERT INTO `has_category` (`id_movie`, `id_category`) VALUES
(1, 1),
(1, 6),
(1, 7),
(2, 1),
(2, 2),
(3, 5),
(3, 7),
(4, 4),
(4, 8),
(5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id_movie` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `release_year` year(4) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `director` varchar(100) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT 0.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id_movie`, `title`, `release_year`, `duration_minutes`, `director`, `rating`) VALUES
(1, 'Kutunggu Dudamu', '2025', 119, 'Mr. Ironi', 8.8),
(2, 'Uget Uget Boyolali', '2022', 96, 'Rusdi', 8.7),
(3, 'Kepiting Banyuwangi', '2018', 107, 'Gatot', 7.3),
(4, 'Love In Ngawi', '2020', 137, 'Fuad', 9.9),
(5, 'Kera Hijau Ponorogo', '2013', 157, 'Reyhan Wangsaff', 7.9),
(6, 'Kodok Selat Sunda', '2010', 113, 'Narji', 8.4),
(7, 'Batle of Ngawi', '2024', 142, 'Farhan Kebab', 9.3),
(8, 'Ambaruwo', '2019', 126, 'Ambatukam', 9.7),
(9, 'Anggrek Mekar Berduri', '2023', 101, 'Ambatukam', 9.5),
(10, 'Kereta Argo Ngawi Gejes Gejes', '2016', 94, 'Rusdi', 7.3);

-- --------------------------------------------------------

--
-- Table structure for table `movie_category`
--

CREATE TABLE `movie_category` (
  `id_category` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_category`
--

INSERT INTO `movie_category` (`id_category`, `category_name`) VALUES
(1, 'Action'),
(2, 'Sci-Fi'),
(3, 'Thriller'),
(4, 'Adventure'),
(5, 'Comedy'),
(6, 'Drama'),
(7, 'Horror'),
(8, 'Romance'),
(9, 'Animation'),
(10, 'Documentary');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `pass` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `pass`) VALUES
(1, 'Rafli', 'rafli123'),
(2, 'Erlangga', 'erlangga123'),
(3, 'Dyah', 'dyah123'),
(4, 'Nisa', 'nisa123'),
(5, 'Raudiyah', 'raudyah123'),
(6, 'Ci Imut', 'ciimut123'),
(7, 'Andre', 'andre123'),
(8, 'Dion', 'dion123'),
(9, 'Harto', 'alvin123'),
(10, 'Narto', 'narto123');

-- --------------------------------------------------------

--
-- Table structure for table `watch`
--

CREATE TABLE `watch` (
  `id_user` int(11) NOT NULL,
  `id_movie` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `watch`
--

INSERT INTO `watch` (`id_user`, `id_movie`) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 4),
(3, 5),
(4, 2),
(4, 4),
(5, 1),
(5, 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `has_category`
--
ALTER TABLE `has_category`
  ADD KEY `id_movie` (`id_movie`),
  ADD KEY `id_category` (`id_category`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id_movie`);

--
-- Indexes for table `movie_category`
--
ALTER TABLE `movie_category`
  ADD PRIMARY KEY (`id_category`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- Indexes for table `watch`
--
ALTER TABLE `watch`
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_movie` (`id_movie`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id_movie` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `movie_category`
--
ALTER TABLE `movie_category`
  MODIFY `id_category` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `has_category`
--
ALTER TABLE `has_category`
  ADD CONSTRAINT `has_category_ibfk_1` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`) ON DELETE CASCADE,
  ADD CONSTRAINT `has_category_ibfk_2` FOREIGN KEY (`id_category`) REFERENCES `movie_category` (`id_category`) ON DELETE CASCADE;

--
-- Constraints for table `watch`
--
ALTER TABLE `watch`
  ADD CONSTRAINT `watch_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `watch_ibfk_2` FOREIGN KEY (`id_movie`) REFERENCES `movies` (`id_movie`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
