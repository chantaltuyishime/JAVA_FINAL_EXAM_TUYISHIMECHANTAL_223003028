-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 19, 2025 at 07:13 AM
-- Server version: 5.7.31
-- PHP Version: 7.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `social_platform_db2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_messages`
--

DROP TABLE IF EXISTS `admin_messages`;
CREATE TABLE IF NOT EXISTS `admin_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_username` (`username`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
CREATE TABLE IF NOT EXISTS `comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `post_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `post_id`, `username`, `content`, `created_at`) VALUES
(16, 0, 'user_a', 'hhhhhhhhhhh', '2025-11-24 20:37:53'),
(15, 0, 'user_a', 'hhhh', '2025-11-24 20:18:57'),
(14, 0, 'user_a', 'hhh', '2025-11-24 20:18:47'),
(13, 0, 'user_a', 'ertyui', '2025-11-24 20:16:06'),
(12, 24, 'user_b', 'fghj', '2025-11-24 19:29:40'),
(11, 24, 'user_b', 'xx', '2025-11-24 18:52:14'),
(10, 24, 'user_a', 'fghj', '2025-11-24 18:29:04'),
(17, 0, 'user_b', 'hhhhhh', '2025-11-24 20:48:06'),
(18, 0, 'user_a', 'you miss me  hhh', '2025-12-12 08:07:36');

-- --------------------------------------------------------

--
-- Table structure for table `comment_likes`
--

DROP TABLE IF EXISTS `comment_likes`;
CREATE TABLE IF NOT EXISTS `comment_likes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `comment_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_like` (`comment_id`,`username`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `comment_likes`
--

INSERT INTO `comment_likes` (`id`, `comment_id`, `username`, `created_at`) VALUES
(14, 13, 'user_a', '2025-12-12 08:07:21'),
(6, 14, 'user_a', '2025-11-24 20:41:36'),
(7, 15, 'user_a', '2025-11-24 20:41:38'),
(15, 16, 'user_a', '2025-12-12 08:07:22');

-- --------------------------------------------------------

--
-- Table structure for table `friendships`
--

DROP TABLE IF EXISTS `friendships`;
CREATE TABLE IF NOT EXISTS `friendships` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user1` varchar(50) NOT NULL,
  `user2` varchar(50) NOT NULL,
  `status` enum('accepted') DEFAULT 'accepted',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_friendship` (`user1`,`user2`),
  KEY `user2` (`user2`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `friendships`
--

INSERT INTO `friendships` (`id`, `user1`, `user2`, `status`, `created_at`) VALUES
(1, 'samuel', 'chantal', 'accepted', '2025-11-12 17:34:06'),
(2, 'eric', 'chantal', 'accepted', '2025-11-12 17:34:10'),
(3, 'samuel', 'eric', 'accepted', '2025-11-12 18:10:35'),
(4, 'niyigena_eric', 'eric', 'accepted', '2025-11-12 21:12:41'),
(5, 'niyigena_eric', 'chantal', 'accepted', '2025-11-13 10:06:14'),
(7, 'user_a', 'user_f', 'accepted', '2025-12-12 08:20:25'),
(8, 'user_f', 'user_b', 'accepted', '2025-12-12 08:32:13'),
(9, 'user_a', 'user_e', 'accepted', '2025-12-12 08:56:17');

-- --------------------------------------------------------

--
-- Table structure for table `friend_requests`
--

DROP TABLE IF EXISTS `friend_requests`;
CREATE TABLE IF NOT EXISTS `friend_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requester_username` varchar(50) NOT NULL,
  `receiver_username` varchar(50) NOT NULL,
  `sent_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_request` (`requester_username`,`receiver_username`),
  KEY `receiver_username` (`receiver_username`)
) ENGINE=MyISAM AUTO_INCREMENT=62 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `friend_requests`
--

INSERT INTO `friend_requests` (`id`, `requester_username`, `receiver_username`, `sent_at`, `status`) VALUES
(1, 'eric', 'chantal', '2025-11-09 15:45:48', 'accepted'),
(2, 'eric', 'habimana_jp', '2025-11-09 15:45:51', 'accepted'),
(3, 'eric', 'ingabire_christella', '2025-11-09 15:46:04', 'accepted'),
(8, 'samuel', 'chantal', '2025-11-12 17:31:02', 'accepted'),
(9, 'samuel', 'eric', '2025-11-12 17:31:06', 'accepted'),
(10, 'niyigena_eric', 'chantal', '2025-11-12 20:58:55', 'accepted'),
(11, 'niyigena_eric', 'eric', '2025-11-12 20:59:02', 'accepted'),
(12, 'chantal', 'habimana_jp', '2025-11-17 22:12:23', 'accepted'),
(13, 'coder', 'chantal', '2025-11-19 10:48:04', 'accepted'),
(14, 'coder', 'niyigena_eric', '2025-11-19 10:48:17', 'accepted'),
(15, 'coder', 'eric', '2025-11-19 10:48:25', 'accepted'),
(16, 'coder', 'habimana_jp', '2025-11-19 10:48:37', 'accepted'),
(17, 'coder', 'ingabire_christella', '2025-11-19 10:48:39', 'accepted'),
(18, 'coder', 'mukamana_anne', '2025-11-19 10:48:43', 'accepted'),
(19, 'coder', 'mutesi_aline', '2025-11-19 10:48:47', 'accepted'),
(20, 'coder', 'ndahiro_patrick', '2025-11-19 10:48:51', 'accepted'),
(21, 'eric', 'mukamana_anne', '2025-11-19 10:50:21', 'accepted'),
(22, 'eric', 'mutesi_aline', '2025-11-19 10:50:23', 'accepted'),
(23, 'eric', 'rukundo_david', '2025-11-19 10:53:49', 'accepted'),
(24, 'eric', 'nyirahabimana_grace', '2025-11-19 12:39:14', 'accepted'),
(25, 'eric', 'twahirwa_samuel', '2025-11-19 13:11:08', 'accepted'),
(26, 'eric', 'uwase_sandra', '2025-11-19 13:17:04', 'accepted'),
(27, 'user', 'eric', '2025-11-24 14:30:25', 'accepted'),
(28, 'user', 'habimana_jp', '2025-11-24 14:30:28', 'accepted'),
(29, 'user', 'twahirwa_samuel', '2025-11-24 17:54:30', 'accepted'),
(30, 'user', 'nyirahabimana_grace', '2025-11-24 17:54:35', 'pending'),
(31, 'user', 'ndahiro_patrick', '2025-11-24 18:15:07', 'pending'),
(32, 'user_a', 'user_t', '2025-11-24 18:29:19', 'pending'),
(33, 'user_a', 'user_s', '2025-11-24 18:29:31', 'pending'),
(34, 'user_a', 'user_r', '2025-11-24 18:29:34', 'pending'),
(35, 'user_a', 'user_p', '2025-11-24 18:29:36', 'pending'),
(36, 'user_a', 'user_q', '2025-11-24 18:29:38', 'pending'),
(37, 'user_a', 'user_n', '2025-11-24 18:29:40', 'pending'),
(38, 'user_a', 'user_o', '2025-11-24 18:29:42', 'pending'),
(39, 'user_a', 'user_l', '2025-11-24 18:29:44', 'pending'),
(40, 'user_a', 'user_m', '2025-11-24 18:29:46', 'pending'),
(41, 'user_a', 'user_j', '2025-11-24 18:29:47', 'pending'),
(42, 'user_a', 'user_k', '2025-11-24 18:29:51', 'pending'),
(43, 'user_a', 'user_h', '2025-11-24 18:29:53', 'pending'),
(44, 'user_a', 'user_i', '2025-11-24 18:29:56', 'pending'),
(45, 'user_a', 'user_f', '2025-11-24 18:29:58', 'accepted'),
(46, 'user_a', 'user_g', '2025-11-24 18:30:00', 'pending'),
(59, 'user_f', 'user_b', '2025-12-12 08:31:25', 'accepted'),
(48, 'user_a', 'user_e', '2025-11-24 18:30:05', 'accepted'),
(57, 'user_a', 'user_b', '2025-11-24 18:30:21', 'accepted'),
(58, 'user_a', 'user_c', '2025-11-24 20:19:57', 'pending'),
(51, 'user_a', 'user_u', '2025-11-24 18:30:07', 'pending'),
(52, 'user_a', 'user_v', '2025-11-24 18:30:08', 'pending'),
(53, 'user_a', 'user_w', '2025-11-24 18:30:09', 'pending'),
(54, 'user_a', 'user_x', '2025-11-24 18:30:09', 'pending'),
(55, 'user_a', 'user_y', '2025-11-24 18:30:10', 'pending'),
(56, 'user_a', 'user_z', '2025-11-24 18:30:10', 'pending'),
(60, 'user_e', 'user_g', '2025-12-12 08:55:46', 'pending'),
(61, 'user_a', 'user_d', '2025-12-12 15:08:11', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
CREATE TABLE IF NOT EXISTS `messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender` varchar(50) NOT NULL,
  `receiver` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_edited` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `sender` (`sender`),
  KEY `receiver` (`receiver`)
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender`, `receiver`, `content`, `is_read`, `created_at`, `is_edited`) VALUES
(22, 'user_a', 'user_b', 'hello', 1, '2025-11-24 19:13:26', 0),
(16, 'eric', 'chantal', 'gey', 1, '2025-11-19 13:17:42', 0),
(17, 'eric', 'niyigena_eric', 'fdghjkl', 1, '2025-11-19 13:35:20', 0),
(18, 'eric', 'chantal', 'gggg', 1, '2025-11-19 13:35:34', 0),
(19, 'eric', 'chantal', 'hjkop', 1, '2025-11-19 14:23:45', 0),
(20, 'user_a', 'user_b', 'hello', 1, '2025-11-24 18:36:29', 0),
(21, 'user_b', 'user_a', 'hello to', 1, '2025-11-24 18:51:50', 0),
(11, 'eric', 'niyigena_eric', 'n', 1, '2025-11-19 10:51:05', 0),
(15, 'eric', 'niyigena_eric', 'nml', 1, '2025-11-19 12:47:33', 0),
(23, 'user_a', 'user_b', 'hhh sory', 1, '2025-11-24 19:13:31', 1),
(25, 'user_a', 'user_b', 'g', 1, '2025-11-24 19:43:27', 1),
(27, 'user_f', 'user_b', 'hello', 1, '2025-12-12 08:33:16', 0),
(26, 'user_b', 'user_a', 'why you make so much edit sir', 1, '2025-11-24 20:48:35', 0),
(28, 'user_b', 'user_f', 'hello to how are you doing and I would like to inform you i will be there on moonday', 1, '2025-12-12 08:34:03', 1),
(29, 'user_f', 'user_b', 'okey no matter i will be waiting for you', 1, '2025-12-12 08:41:41', 0);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  `message` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'message',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=60 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `username`, `content`, `created_at`, `is_read`, `message`, `type`) VALUES
(54, 'eric', 'New message from Tuyishime: \"hy\"', '2025-11-12 17:35:43', 0, '', 'message'),
(53, 'eric', 'New message from Tuyishime: \"hello\"', '2025-11-12 17:34:23', 0, '', 'message'),
(52, 'chantal', 'New message from  Niyigena : \"hhh not at all mn\"', '2025-11-12 16:50:43', 0, '', 'message'),
(51, 'eric', 'New message from Tuyishime: \"okey\"', '2025-11-09 14:35:54', 1, '', 'message'),
(50, 'eric', 'New message from Tuyishime: \"no way i wasn\'t available\"', '2025-11-09 14:35:32', 1, '', 'message'),
(49, 'chantal', 'New message from  Niyigena : \"why wont you reply me\"', '2025-11-09 14:33:55', 1, '', 'message'),
(48, 'eric', 'You logged out from the system', '2025-11-09 14:00:10', 1, '', 'message'),
(47, 'chantal', 'eric liked your post', '2025-11-09 13:51:38', 1, '', 'message'),
(43, 'chantal', 'Theme changed to Dark Mode', '2025-11-09 13:11:00', 1, '', 'message'),
(44, 'chantal', 'eric liked your post', '2025-11-09 13:27:15', 1, '', 'message'),
(55, 'user_b', 'New message from user_a: hello', '2025-11-24 19:43:28', 1, 'New message from user_a: hello', 'message'),
(56, 'user_a', 'New message from user_b: why you make so much edit sir', '2025-11-24 20:48:35', 1, 'New message from user_b: why you make so much edit sir', 'message'),
(57, 'user_b', 'New message from user_f: hello', '2025-12-12 08:33:16', 1, 'New message from user_f: hello', 'message'),
(58, 'user_f', 'New message from user_b: hello to how are you doing', '2025-12-12 08:34:03', 1, 'New message from user_b: hello to how are you doing', 'message'),
(59, 'user_b', 'New message from user_f: okey no matter i will be waiting for you', '2025-12-12 08:41:41', 1, 'New message from user_f: okey no matter i will be waiting for you', 'message');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
CREATE TABLE IF NOT EXISTS `posts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `content` text NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `likes` int(11) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=35 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `username`, `content`, `image_path`, `likes`, `created_at`) VALUES
(34, 'user_a', 'hello my people', NULL, 0, '2025-12-12 08:07:02'),
(32, 'user_a', 'hello world', NULL, 0, '2025-11-26 14:34:59'),
(33, 'user_a', 'fghj', NULL, 0, '2025-12-12 08:05:49'),
(25, 'user_a', 'hello', NULL, 2, '2025-11-24 19:43:04'),
(29, 'user_a', 'hhh', NULL, 2, '2025-11-24 20:00:43'),
(24, 'user', 'QWERTYUIOP]', NULL, 2, '2025-11-24 17:57:34'),
(23, 'user', 'hello my people', NULL, 0, '2025-11-24 17:55:10');

-- --------------------------------------------------------

--
-- Table structure for table `post_comments`
--

DROP TABLE IF EXISTS `post_comments`;
CREATE TABLE IF NOT EXISTS `post_comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `comment_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `emoji` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_reaction` (`comment_id`,`username`,`emoji`),
  KEY `idx_comment_id` (`comment_id`),
  KEY `idx_username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `post_likes`
--

DROP TABLE IF EXISTS `post_likes`;
CREATE TABLE IF NOT EXISTS `post_likes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `post_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_like` (`post_id`,`username`),
  KEY `post_id` (`post_id`)
) ENGINE=MyISAM AUTO_INCREMENT=71 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `post_likes`
--

INSERT INTO `post_likes` (`id`, `post_id`, `username`, `created_at`) VALUES
(57, 25, 'user_b', '2025-11-24 20:48:13'),
(56, 29, 'user_b', '2025-11-24 20:48:02'),
(54, 29, 'user_a', '2025-11-24 20:28:03'),
(69, 25, 'user_a', '2025-12-12 08:11:52'),
(47, 26, 'user_a', '2025-11-24 19:46:18'),
(46, 24, 'user_b', '2025-11-24 18:30:57'),
(70, 24, 'user_a', '2025-12-12 08:11:59');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `bio` text,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_active` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `role` enum('user','admin') DEFAULT 'user',
  `avatar_emoji` varchar(10) DEFAULT NULL,
  `profile_image_path` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `full_name`, `bio`, `profile_picture`, `created_at`, `last_active`, `role`, `avatar_emoji`, `profile_image_path`) VALUES
(34, 'user_t', '12345', 't@gmail.com', 'User T', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(32, 'user_r', '12345', 'r@gmail.com', 'User R', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(33, 'user_s', '12345', 's@gmail.com', 'User S', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(30, 'user_p', '12345', 'p@gmail.com', 'User P', NULL, NULL, '2025-11-24 18:21:20', '2025-11-26 14:28:16', 'admin', NULL, NULL),
(31, 'user_q', '12345', 'q@gmail.com', 'User Q', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(28, 'user_n', '12345', 'n@gmail.com', 'User N', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(29, 'user_o', '12345', 'o@gmail.com', 'User O', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(26, 'user_l', '12345', 'l@gmail.com', 'User L', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(27, 'user_m', '12345', 'm@gmail.com', 'User M', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(24, 'user_j', '12345', 'j@gmail.com', 'User J', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(25, 'user_k', '12345', 'k@gmail.com', 'User K', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(22, 'user_h', '12345', 'h@gmail.com', 'User H', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(23, 'user_i', '12345', 'i@gmail.com', 'User I', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(20, 'user_f', '12345', 'f@gmail.com', 'User F', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(21, 'user_g', '12345', 'g@gmail.com', 'User G', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(18, 'user_d', '12345', 'd@gmail.com', 'User D', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(19, 'user_e', '12345', 'e@gmail.com', 'User E', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(16, 'user_b', '12345', 'b@gmail.com', 'User B', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(17, 'user_c', '12345', 'c@gmail.com', 'User C', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(15, 'user_a', '12345', 'a@gmail.com', 'User A', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(35, 'user_u', '12345', 'u@gmail.com', 'User U', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(36, 'user_v', '12345', 'v@gmail.com', 'User V', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(37, 'user_w', '12345', 'w@gmail.com', 'User W', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(38, 'user_x', '12345', 'x@gmail.com', 'User X', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(39, 'user_y', '12345', 'y@gmail.com', 'User Y', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(40, 'user_z', '12345', 'z@gmail.com', 'User Z', NULL, NULL, '2025-11-24 18:21:20', '2025-11-24 18:21:20', 'user', NULL, NULL),
(41, 'Java', '123456', 'java@outlook.com', 'java 1', NULL, NULL, '2025-12-12 09:16:12', '2025-12-12 09:16:12', 'user', NULL, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
