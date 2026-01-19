-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 19, 2026 at 02:11 AM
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
-- Database: `attendance`
--

-- --------------------------------------------------------

--
-- Table structure for table `att`
--

CREATE TABLE `att` (
  `date` varchar(15) NOT NULL,
  `24711A3305` int(11) NOT NULL,
  `24711A3309` int(11) NOT NULL,
  `24711A3310` int(11) NOT NULL,
  `24711A3316` int(11) NOT NULL,
  `24711A3319` int(11) NOT NULL,
  `24711A3323` int(11) NOT NULL,
  `24711A3326` int(11) NOT NULL,
  `24711A3333` int(11) NOT NULL,
  `24711A3335` int(11) NOT NULL,
  `24711A3339` int(11) NOT NULL,
  `24711A3340` int(11) NOT NULL,
  `24711A3342` int(11) NOT NULL,
  `24711A3345` int(11) NOT NULL,
  `24711A3347` int(11) NOT NULL,
  `24711A3349` int(11) NOT NULL,
  `24711A3351` int(11) NOT NULL,
  `24711A3352` int(11) NOT NULL,
  `24711A3356` int(11) NOT NULL,
  `24711A3360` int(11) NOT NULL,
  `24711A3361` int(11) NOT NULL,
  `24711A3362` int(11) NOT NULL,
  `24711A3363` int(11) NOT NULL,
  `25715A3301` int(11) NOT NULL,
  `25715A3304` int(11) NOT NULL,
  `total` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `att`
--

INSERT INTO `att` (`date`, `24711A3305`, `24711A3309`, `24711A3310`, `24711A3316`, `24711A3319`, `24711A3323`, `24711A3326`, `24711A3333`, `24711A3335`, `24711A3339`, `24711A3340`, `24711A3342`, `24711A3345`, `24711A3347`, `24711A3349`, `24711A3351`, `24711A3352`, `24711A3356`, `24711A3360`, `24711A3361`, `24711A3362`, `24711A3363`, `25715A3301`, `25715A3304`, `total`) VALUES
('01/12/2025', 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('02/12/2025', 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1),
('03/12/2025', 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1),
('04/12/2025', 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1),
('05/12/2025', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1),
('09/01/26', 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('19/01/26', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1),
('24/12/25', 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1),
('29/12/25', 1, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `att`
--
ALTER TABLE `att`
  ADD PRIMARY KEY (`date`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
