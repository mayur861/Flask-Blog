-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 17, 2025 at 06:12 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `codingthunder`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `sno` int(50) NOT NULL,
  `name` text NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone_number` int(50) NOT NULL,
  `message` text NOT NULL,
  `date` date DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`sno`, `name`, `email`, `phone_number`, `message`, `date`) VALUES
(1, 'firtname', 'firstname@gmail.com', 123456789, 'firstmessage', '0000-00-00'),
(3, 'MAYUR BIRLA', 'mayurbirla888@gmail.com', 123456789, 'i am learning more in futur english ', '2025-07-24'),
(6, 'arvind challotraa', 'arvindbhaia@gamil.com', 2147483647, 'jh', NULL),
(10, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, 'sfsf', NULL),
(11, 'mnfaf', 'afafaf@gmail.com', 2147483647, '', NULL),
(12, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, 'sfsf', NULL),
(13, 'MAYUR BIRLA', 'mayurbirla888@gmail.com', 123456789, '', NULL),
(14, 'mayur birla', 'mayurbirla905765764576@gmail.com', 2147483647, 'sfsf', NULL),
(15, 'arvind challotraa', 'arvindbhaia@gamil.com', 2147483647, 'or kya hal chal he bhai sahab ji ', NULL),
(16, 'arvind challotraa', 'arvindbhaia@gamil.com', 2147483647, 'or kya hal chal he bhai sahab ji ', NULL),
(17, 'prince pujara', 'princepujara551@gmail.com', 2147483647, 'sir please give me a best python course', NULL),
(19, 'MAYUR BIRLA', 'mayurbirla888@gmail.com', 2147483647, 'sfsf', NULL),
(20, 'MAYUR BIRLA', 'mayurbirla888@gmail.com', 2147483647, '', NULL),
(21, 'MAYUR BIRLA', 'mayurbirla888@gmail.com', 123456789, '', NULL),
(22, 'JAYENDRA SHAH', 'JAYENDRASHAH@GMAIL.COM', 2147483647, 'JAYENDRA SHAH IS MENTALLY DISTURB MEN ', NULL),
(23, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, '', NULL),
(24, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, '', NULL),
(25, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, '', NULL),
(26, 'mayur birla', 'mayurbirla907@gmail.com', 2147483647, '', NULL),
(27, 'mahesh', 'maheshia@gmail.com', 47, 'this is good for me', '2025-08-17');

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `sno` int(50) NOT NULL,
  `title` text NOT NULL,
  `subtitle` text NOT NULL,
  `slug` varchar(25) NOT NULL,
  `content` text NOT NULL,
  `img_file` varchar(12) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`sno`, `title`, `subtitle`, `slug`, `content`, `img_file`, `date`) VALUES
(1, 'This is my first post title.', 'this is my car', 'first-post', 'this is my first post and I am very excited about this blog and flask microservice.', 'home-bg.jpg', '0000-00-00'),
(2, 'great person', 'good', 'second-post', 'there are a world wide century in the world so i am excited in the world and the great century to the world and this is afwehfui', 'about-bg.jpg', '2025-07-31'),
(3, '\"The Code That Changed Everything\"', 'nice', 'third-post', 'Story:\r\nA young developer struggling to understand backend development finally discovers Flask. The story follows his journey from building \"Hello World\" to launching his first dynamic blog site. Along the way, he learns the importance of structured code, debugging, and patience.', 'about-bg.jpg', '2025-07-31'),
(4, '. \"Escaping the Tutorial Hell\"', 'code', 'fourth-post', 'An honest tale about getting stuck in watching endless tutorials without ever building a real project. The writer shares how they broke free by committing to one mini-project per week and how it changed their confidence and skills.', 'about-bg.jpg', '2025-07-31'),
(5, '\"One Bug, One Week\"', 'bugging', 'fifth-post', 'Story:\r\nA developer faces a mysterious bug that breaks their layout. Despite trying dozens of Stack Overflow solutions, nothing works. Finally, after a week, they realize it was a missing semicolon in a CSS file. The post teaches attention to detail and logging techniques.', '', '2025-07-31');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`sno`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`sno`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `sno` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `sno` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
