-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 12:33 PM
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
-- Database: `enrollment_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `semester` varchar(30) NOT NULL,
  `total_units` int(11) NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`enrollment_id`, `student_id`, `academic_year`, `semester`, `total_units`, `status`, `created_at`) VALUES
(3, '2513067', '2026-2027', '2nd', 15, 'Pending', '2026-12-08 06:06:25'),
(4, '2513024', '2026-2027', '2nd', 12, 'Pending', '2026-12-08 06:25:29');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_subjects`
--

CREATE TABLE `enrollment_subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `enrollment_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment_subjects`
--

INSERT INTO `enrollment_subjects` (`id`, `enrollment_id`, `subject_id`) VALUES
(5, 3, 9),
(6, 3, 10),
(7, 3, 348),
(8, 3, 349),
(9, 3, 350),
(10, 4, 21),
(11, 4, 228),
(12, 4, 229),
(13, 4, 230);

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `program_id` int(11) NOT NULL,
  `program_code` varchar(20) NOT NULL,
  `program_name` varchar(150) NOT NULL,
  `college` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`program_id`, `program_code`, `program_name`, `college`) VALUES
(1, 'BSCE', 'BS Civil Engineering', 'College of Engineering'),
(2, 'BSCpE', 'BS Computer Engineering', 'College of Engineering'),
(3, 'BSEE', 'BS Electrical Engineering', 'College of Engineering'),
(4, 'BSME', 'BS Mechanical Engineering', 'College of Engineering'),
(5, 'BSECE', 'BS Electronics Engineering', 'College of Engineering'),
(6, 'BSIT', 'BS Information Technology', 'College of Computing and Technology'),
(7, 'BSCS', 'BS Computer Science', 'College of Computing and Technology'),
(8, 'BSIS', 'BS Information Systems', 'College of Computing and Technology'),
(9, 'BSN', 'BS Nursing', 'College of Health Sciences'),
(10, 'BSMT', 'BS Medical Technology', 'College of Health Sciences'),
(11, 'BSP', 'BS Pharmacy', 'College of Health Sciences'),
(12, 'BSBIO', 'BS Biology', 'College of Health Sciences'),
(13, 'BSPSY', 'BS Psychology', 'College of Health Sciences'),
(14, 'BSA', 'BS Accountancy', 'College of Business'),
(15, 'BSBA', 'BS Business Administration', 'College of Business'),
(16, 'BSE', 'BS Entrepreneurship', 'College of Business'),
(17, 'BSMM', 'BS Marketing Management', 'College of Business'),
(18, 'BEED', 'Bachelor of Elementary Education', 'College of Education'),
(19, 'BSED', 'Bachelor of Secondary Education', 'College of Education'),
(20, 'BSHM', 'BS Hospitality Management', 'College of Hospitality and Tourism'),
(21, 'BSTM', 'BS Tourism Management', 'College of Hospitality and Tourism'),
(22, 'BACOMM', 'BA Communication', 'College of Arts and Sciences'),
(23, 'BAPOLSCI', 'BA Political Science', 'College of Arts and Sciences'),
(24, 'BSMATH', 'BS Mathematics', 'College of Arts and Sciences');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` varchar(20) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `program` varchar(100) DEFAULT NULL,
  `year_level` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `first_name`, `last_name`, `email`, `phone`, `address`, `program`, `year_level`) VALUES
('2513024', 'Jacob', 'Reyes', 'lunetaruthloren5@gmail.com', '09101748669', 'Kananga', 'BSCE', 3),
('2513067', 'Ruth Loren', 'Luneta', 'lunetaruthloren5@gmail.com', '09853538685', 'Cinderella Phase 1, Villa Kananga Butuan City, Philippines', 'BSIT', 2);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(10) UNSIGNED NOT NULL,
  `subject_code` varchar(30) NOT NULL,
  `subject_name` varchar(150) NOT NULL,
  `units` int(11) NOT NULL DEFAULT 3,
  `program` varchar(100) DEFAULT NULL,
  `year_level` int(11) DEFAULT NULL,
  `semester` varchar(30) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `subject_code`, `subject_name`, `units`, `program`, `year_level`, `semester`, `created_at`) VALUES
(1, 'IT101', 'Introduction to Computing', 3, 'BSIT', 1, '1st', '2026-12-07 13:33:22'),
(2, 'IT102', 'Computer Programming 1', 3, 'BSIT', 1, '1st', '2026-12-07 13:33:22'),
(3, 'IT103', 'Discrete Mathematics', 3, 'BSIT', 1, '1st', '2026-12-07 13:33:22'),
(4, 'IT104', 'Computer Systems Servicing', 3, 'BSIT', 1, '2nd', '2026-12-07 13:33:22'),
(5, 'IT105', 'Computer Programming 2', 3, 'BSIT', 1, '2nd', '2026-12-07 13:33:22'),
(6, 'IT201', 'Data Structures and Algorithms', 3, 'BSIT', 2, '1st', '2026-12-07 13:33:22'),
(7, 'IT202', 'Database Management Systems', 3, 'BSIT', 2, '1st', '2026-12-07 13:33:22'),
(8, 'IT203', 'Object-Oriented Programming', 3, 'BSIT', 2, '1st', '2026-12-07 13:33:22'),
(9, 'IT204', 'Networking 1', 3, 'BSIT', 2, '2nd', '2026-12-07 13:33:22'),
(10, 'IT205', 'Web Development', 3, 'BSIT', 2, '2nd', '2026-12-07 13:33:22'),
(11, 'IT301', 'Systems Analysis and Design', 3, 'BSIT', 3, '1st', '2026-12-07 13:33:22'),
(12, 'IT302', 'Information Assurance and Security', 3, 'BSIT', 3, '1st', '2026-12-07 13:33:22'),
(13, 'IT303', 'Software Engineering', 3, 'BSIT', 3, '2nd', '2026-12-07 13:33:22'),
(14, 'IT401', 'IT Capstone Project', 3, 'BSIT', 4, '1st', '2026-12-07 13:33:22'),
(15, 'IT402', 'Internship', 6, 'BSIT', 4, '2nd', '2026-12-07 13:33:22'),
(16, 'CE101', 'Engineering Mathematics 1', 3, 'BSCE', 1, '1st', '2026-12-07 13:35:17'),
(17, 'CE102', 'Engineering Drawing', 3, 'BSCE', 1, '1st', '2026-12-07 13:35:17'),
(18, 'CE201', 'Statics of Rigid Bodies', 3, 'BSCE', 2, '1st', '2026-12-07 13:35:17'),
(19, 'CE202', 'Surveying', 3, 'BSCE', 2, '2nd', '2026-12-07 13:35:17'),
(20, 'CE301', 'Structural Theory', 3, 'BSCE', 3, '1st', '2026-12-07 13:35:17'),
(21, 'CE302', 'Geotechnical Engineering', 3, 'BSCE', 3, '2nd', '2026-12-07 13:35:17'),
(22, 'CE401', 'Construction Management', 3, 'BSCE', 4, '1st', '2026-12-07 13:35:17'),
(23, 'CPE101', 'Introduction to Computer Engineering', 3, 'BSCpE', 1, '1st', '2026-12-07 13:35:17'),
(24, 'CPE102', 'Computer Programming', 3, 'BSCpE', 1, '2nd', '2026-12-07 13:35:17'),
(25, 'CPE201', 'Digital Logic Design', 3, 'BSCpE', 2, '1st', '2026-12-07 13:35:17'),
(26, 'CPE202', 'Data Structures', 3, 'BSCpE', 2, '2nd', '2026-12-07 13:35:17'),
(27, 'CPE301', 'Microprocessor Systems', 3, 'BSCpE', 3, '1st', '2026-12-07 13:35:17'),
(28, 'CPE302', 'Computer Networks', 3, 'BSCpE', 3, '2nd', '2026-12-07 13:35:17'),
(29, 'CPE401', 'Computer Engineering Project', 3, 'BSCpE', 4, '1st', '2026-12-07 13:35:17'),
(30, 'EE101', 'Fundamentals of Electrical Engineering', 3, 'BSEE', 1, '1st', '2026-12-07 13:35:17'),
(31, 'EE102', 'Engineering Physics', 3, 'BSEE', 1, '2nd', '2026-12-07 13:35:17'),
(32, 'EE201', 'Circuit Analysis 1', 3, 'BSEE', 2, '1st', '2026-12-07 13:35:17'),
(33, 'EE202', 'Electromagnetics', 3, 'BSEE', 2, '2nd', '2026-12-07 13:35:17'),
(34, 'EE301', 'Electrical Machines', 3, 'BSEE', 3, '1st', '2026-12-07 13:35:17'),
(35, 'EE302', 'Power Systems', 3, 'BSEE', 3, '2nd', '2026-12-07 13:35:17'),
(36, 'EE401', 'Electrical Engineering Design', 3, 'BSEE', 4, '1st', '2026-12-07 13:35:17'),
(37, 'CS101', 'Introduction to Computer Science', 3, 'BSCS', 1, '1st', '2026-12-07 13:36:47'),
(38, 'CS102', 'Programming Fundamentals', 3, 'BSCS', 1, '1st', '2026-12-07 13:36:47'),
(39, 'CS103', 'Discrete Mathematics', 3, 'BSCS', 1, '2nd', '2026-12-07 13:36:47'),
(40, 'CS201', 'Data Structures and Algorithms', 3, 'BSCS', 2, '1st', '2026-12-07 13:36:47'),
(41, 'CS202', 'Object-Oriented Programming', 3, 'BSCS', 2, '2nd', '2026-12-07 13:36:47'),
(42, 'CS301', 'Artificial Intelligence', 3, 'BSCS', 3, '1st', '2026-12-07 13:36:47'),
(43, 'CS302', 'Operating Systems', 3, 'BSCS', 3, '2nd', '2026-12-07 13:36:47'),
(44, 'CS401', 'Computer Science Capstone', 3, 'BSCS', 4, '1st', '2026-12-07 13:36:47'),
(45, 'IS101', 'Fundamentals of Information Systems', 3, 'BSIS', 1, '1st', '2026-12-07 13:36:47'),
(46, 'IS102', 'Business Mathematics', 3, 'BSIS', 1, '2nd', '2026-12-07 13:36:47'),
(47, 'IS201', 'Database Management Systems', 3, 'BSIS', 2, '1st', '2026-12-07 13:36:47'),
(48, 'IS202', 'Systems Analysis and Design', 3, 'BSIS', 2, '2nd', '2026-12-07 13:36:47'),
(49, 'IS301', 'Enterprise Architecture', 3, 'BSIS', 3, '1st', '2026-12-07 13:36:47'),
(50, 'IS302', 'IT Project Management', 3, 'BSIS', 3, '2nd', '2026-12-07 13:36:47'),
(51, 'IS401', 'Information Systems Capstone', 3, 'BSIS', 4, '1st', '2026-12-07 13:36:47'),
(52, 'NUR101', 'Introduction to Nursing', 3, 'BSN', 1, '1st', '2026-12-07 13:49:36'),
(53, 'NUR102', 'Anatomy and Physiology', 3, 'BSN', 1, '1st', '2026-12-07 13:49:36'),
(54, 'NUR103', 'Fundamentals of Nursing', 3, 'BSN', 1, '2nd', '2026-12-07 13:49:36'),
(55, 'NUR104', 'Health Assessment', 3, 'BSN', 1, '2nd', '2026-12-07 13:49:36'),
(56, 'NUR201', 'Community Health Nursing', 3, 'BSN', 2, '1st', '2026-12-07 13:49:36'),
(57, 'NUR202', 'Pharmacology', 3, 'BSN', 2, '1st', '2026-12-07 13:49:36'),
(58, 'NUR203', 'Maternal and Child Nursing', 3, 'BSN', 2, '2nd', '2026-12-07 13:49:36'),
(59, 'NUR204', 'Medical-Surgical Nursing 1', 3, 'BSN', 2, '2nd', '2026-12-07 13:49:36'),
(60, 'NUR301', 'Medical-Surgical Nursing 2', 3, 'BSN', 3, '1st', '2026-12-07 13:49:36'),
(61, 'NUR302', 'Mental Health Nursing', 3, 'BSN', 3, '1st', '2026-12-07 13:49:36'),
(62, 'NUR303', 'Nursing Research', 3, 'BSN', 3, '2nd', '2026-12-07 13:49:36'),
(63, 'NUR304', 'Nursing Leadership and Management', 3, 'BSN', 3, '2nd', '2026-12-07 13:49:36'),
(64, 'NUR401', 'Nursing Internship', 6, 'BSN', 4, '1st', '2026-12-07 13:49:36'),
(65, 'NUR402', 'Nursing Practicum', 6, 'BSN', 4, '2nd', '2026-12-07 13:49:36'),
(66, 'MT101', 'General Biology', 3, 'BSMT', 1, '1st', '2026-12-07 13:50:59'),
(67, 'MT102', 'General Chemistry', 3, 'BSMT', 1, '1st', '2026-12-07 13:50:59'),
(68, 'MT103', 'Human Anatomy and Physiology', 3, 'BSMT', 1, '2nd', '2026-12-07 13:50:59'),
(69, 'MT104', 'Medical Terminology', 3, 'BSMT', 1, '2nd', '2026-12-07 13:50:59'),
(70, 'MT201', 'Clinical Chemistry 1', 3, 'BSMT', 2, '1st', '2026-12-07 13:50:59'),
(71, 'MT202', 'Hematology 1', 3, 'BSMT', 2, '1st', '2026-12-07 13:50:59'),
(72, 'MT203', 'Immunology and Serology', 3, 'BSMT', 2, '2nd', '2026-12-07 13:50:59'),
(73, 'MT204', 'Medical Microbiology', 3, 'BSMT', 2, '2nd', '2026-12-07 13:50:59'),
(74, 'MT301', 'Clinical Microscopy', 3, 'BSMT', 3, '1st', '2026-12-07 13:50:59'),
(75, 'MT302', 'Blood Banking', 3, 'BSMT', 3, '1st', '2026-12-07 13:50:59'),
(76, 'MT303', 'Histopathologic Techniques', 3, 'BSMT', 3, '2nd', '2026-12-07 13:50:59'),
(77, 'MT304', 'Clinical Chemistry 2', 3, 'BSMT', 3, '2nd', '2026-12-07 13:50:59'),
(78, 'MT401', 'Medical Laboratory Internship', 6, 'BSMT', 4, '1st', '2026-12-07 13:50:59'),
(79, 'MT402', 'Medical Technology Research', 3, 'BSMT', 4, '2nd', '2026-12-07 13:50:59'),
(80, 'PHAR101', 'General Chemistry', 3, 'BSP', 1, '1st', '2026-12-07 13:52:20'),
(81, 'PHAR102', 'General Biology', 3, 'BSP', 1, '1st', '2026-12-07 13:52:20'),
(82, 'PHAR103', 'Human Anatomy and Physiology', 3, 'BSP', 1, '2nd', '2026-12-07 13:52:20'),
(83, 'PHAR104', 'Pharmaceutical Calculations', 3, 'BSP', 1, '2nd', '2026-12-07 13:52:20'),
(84, 'PHAR201', 'Pharmaceutical Chemistry', 3, 'BSP', 2, '1st', '2026-12-07 13:52:20'),
(85, 'PHAR202', 'Pharmacognosy', 3, 'BSP', 2, '1st', '2026-12-07 13:52:20'),
(86, 'PHAR203', 'Pharmaceutics 1', 3, 'BSP', 2, '2nd', '2026-12-07 13:52:20'),
(87, 'PHAR204', 'Pharmacology 1', 3, 'BSP', 2, '2nd', '2026-12-07 13:52:20'),
(88, 'PHAR301', 'Pharmacology 2', 3, 'BSP', 3, '1st', '2026-12-07 13:52:20'),
(89, 'PHAR302', 'Pharmaceutical Microbiology', 3, 'BSP', 3, '1st', '2026-12-07 13:52:20'),
(90, 'PHAR303', 'Clinical Pharmacy', 3, 'BSP', 3, '2nd', '2026-12-07 13:52:20'),
(91, 'PHAR304', 'Pharmaceutical Technology', 3, 'BSP', 3, '2nd', '2026-12-07 13:52:20'),
(92, 'PHAR401', 'Hospital Pharmacy', 3, 'BSP', 4, '1st', '2026-12-07 13:52:20'),
(93, 'PHAR402', 'Pharmacy Internship', 6, 'BSP', 4, '2nd', '2026-12-07 13:52:20'),
(94, 'BIO101', 'General Biology 1', 3, 'BSBIO', 1, '1st', '2026-12-07 13:53:26'),
(95, 'BIO102', 'General Chemistry 1', 3, 'BSBIO', 1, '1st', '2026-12-07 13:53:26'),
(96, 'BIO103', 'General Biology 2', 3, 'BSBIO', 1, '2nd', '2026-12-07 13:53:26'),
(97, 'BIO104', 'General Chemistry 2', 3, 'BSBIO', 1, '2nd', '2026-12-07 13:53:26'),
(98, 'BIO201', 'Genetics', 3, 'BSBIO', 2, '1st', '2026-12-07 13:53:26'),
(99, 'BIO202', 'Microbiology', 3, 'BSBIO', 2, '1st', '2026-12-07 13:53:26'),
(100, 'BIO203', 'Plant Biology', 3, 'BSBIO', 2, '2nd', '2026-12-07 13:53:26'),
(101, 'BIO204', 'Animal Biology', 3, 'BSBIO', 2, '2nd', '2026-12-07 13:53:26'),
(102, 'BIO301', 'Ecology', 3, 'BSBIO', 3, '1st', '2026-12-07 13:53:26'),
(103, 'BIO302', 'Molecular Biology', 3, 'BSBIO', 3, '1st', '2026-12-07 13:53:26'),
(104, 'BIO303', 'Evolutionary Biology', 3, 'BSBIO', 3, '2nd', '2026-12-07 13:53:26'),
(105, 'BIO304', 'Biochemistry', 3, 'BSBIO', 3, '2nd', '2026-12-07 13:53:26'),
(106, 'BIO401', 'Biological Research 1', 3, 'BSBIO', 4, '1st', '2026-12-07 13:53:26'),
(107, 'BIO402', 'Biological Research 2', 3, 'BSBIO', 4, '2nd', '2026-12-07 13:53:26'),
(108, 'PSY101', 'Introduction to Psychology', 3, 'BSPSY', 1, '1st', '2026-12-07 13:54:22'),
(109, 'PSY102', 'General Psychology', 3, 'BSPSY', 1, '1st', '2026-12-07 13:54:22'),
(110, 'PSY103', 'Developmental Psychology', 3, 'BSPSY', 1, '2nd', '2026-12-07 13:54:22'),
(111, 'PSY104', 'Psychological Statistics', 3, 'BSPSY', 1, '2nd', '2026-12-07 13:54:22'),
(112, 'PSY201', 'Abnormal Psychology', 3, 'BSPSY', 2, '1st', '2026-12-07 13:54:22'),
(113, 'PSY202', 'Social Psychology', 3, 'BSPSY', 2, '1st', '2026-12-07 13:54:22'),
(114, 'PSY203', 'Cognitive Psychology', 3, 'BSPSY', 2, '2nd', '2026-12-07 13:54:22'),
(115, 'PSY204', 'Theories of Personality', 3, 'BSPSY', 2, '2nd', '2026-12-07 13:54:22'),
(116, 'PSY301', 'Industrial Psychology', 3, 'BSPSY', 3, '1st', '2026-12-07 13:54:22'),
(117, 'PSY302', 'Clinical Psychology', 3, 'BSPSY', 3, '1st', '2026-12-07 13:54:22'),
(118, 'PSY303', 'Psychological Assessment', 3, 'BSPSY', 3, '2nd', '2026-12-07 13:54:22'),
(119, 'PSY304', 'Research Methods in Psychology', 3, 'BSPSY', 3, '2nd', '2026-12-07 13:54:22'),
(120, 'PSY401', 'Practicum in Psychology', 3, 'BSPSY', 4, '1st', '2026-12-07 13:54:22'),
(121, 'PSY402', 'Thesis in Psychology', 3, 'BSPSY', 4, '2nd', '2026-12-07 13:54:22'),
(122, 'ACC101', 'Fundamentals of Accounting', 3, 'BSA', 1, '1st', '2026-12-07 13:55:17'),
(123, 'ACC102', 'Financial Accounting 1', 3, 'BSA', 1, '2nd', '2026-12-07 13:55:17'),
(124, 'ACC201', 'Financial Accounting 2', 3, 'BSA', 2, '1st', '2026-12-07 13:55:17'),
(125, 'ACC202', 'Cost Accounting', 3, 'BSA', 2, '2nd', '2026-12-07 13:55:17'),
(126, 'ACC301', 'Auditing and Assurance', 3, 'BSA', 3, '1st', '2026-12-07 13:55:17'),
(127, 'ACC302', 'Taxation', 3, 'BSA', 3, '2nd', '2026-12-07 13:55:17'),
(128, 'ACC401', 'Accounting Research', 3, 'BSA', 4, '1st', '2026-12-07 13:55:17'),
(129, 'BA101', 'Introduction to Business', 3, 'BSBA', 1, '1st', '2026-12-07 13:55:17'),
(130, 'BA102', 'Principles of Management', 3, 'BSBA', 1, '2nd', '2026-12-07 13:55:17'),
(131, 'BA201', 'Human Resource Management', 3, 'BSBA', 2, '1st', '2026-12-07 13:55:17'),
(132, 'BA202', 'Business Finance', 3, 'BSBA', 2, '2nd', '2026-12-07 13:55:17'),
(133, 'BA301', 'Strategic Management', 3, 'BSBA', 3, '1st', '2026-12-07 13:55:17'),
(134, 'BA302', 'Operations Management', 3, 'BSBA', 3, '2nd', '2026-12-07 13:55:17'),
(135, 'BA401', 'Business Research', 3, 'BSBA', 4, '1st', '2026-12-07 13:55:17'),
(136, 'ENT101', 'Introduction to Entrepreneurship', 3, 'BSE', 1, '1st', '2026-12-07 13:55:17'),
(137, 'ENT102', 'Business Mathematics', 3, 'BSE', 1, '2nd', '2026-12-07 13:55:17'),
(138, 'ENT201', 'Opportunity Seeking', 3, 'BSE', 2, '1st', '2026-12-07 13:55:17'),
(139, 'ENT202', 'Business Planning', 3, 'BSE', 2, '2nd', '2026-12-07 13:55:17'),
(140, 'ENT301', 'New Venture Creation', 3, 'BSE', 3, '1st', '2026-12-07 13:55:17'),
(141, 'ENT302', 'Entrepreneurial Marketing', 3, 'BSE', 3, '2nd', '2026-12-07 13:55:17'),
(142, 'ENT401', 'Business Development Project', 3, 'BSE', 4, '1st', '2026-12-07 13:55:17'),
(143, 'MKT101', 'Principles of Marketing', 3, 'BSMM', 1, '1st', '2026-12-07 13:55:17'),
(144, 'MKT102', 'Consumer Behavior', 3, 'BSMM', 1, '2nd', '2026-12-07 13:55:17'),
(145, 'MKT201', 'Marketing Research', 3, 'BSMM', 2, '1st', '2026-12-07 13:55:17'),
(146, 'MKT202', 'Advertising and Promotion', 3, 'BSMM', 2, '2nd', '2026-12-07 13:55:17'),
(147, 'MKT301', 'Digital Marketing', 3, 'BSMM', 3, '1st', '2026-12-07 13:55:17'),
(148, 'MKT302', 'Sales Management', 3, 'BSMM', 3, '2nd', '2026-12-07 13:55:17'),
(149, 'MKT401', 'Strategic Marketing', 3, 'BSMM', 4, '1st', '2026-12-07 13:55:17'),
(150, 'ED101', 'The Teaching Profession', 3, 'BEED', 1, '1st', '2026-12-07 13:56:06'),
(151, 'ED102', 'Child and Adolescent Development', 3, 'BEED', 1, '2nd', '2026-12-07 13:56:06'),
(152, 'ED201', 'Facilitating Learner-Centered Teaching', 3, 'BEED', 2, '1st', '2026-12-07 13:56:06'),
(153, 'ED202', 'Assessment in Learning', 3, 'BEED', 2, '2nd', '2026-12-07 13:56:06'),
(154, 'ED301', 'Teaching Strategies', 3, 'BEED', 3, '1st', '2026-12-07 13:56:06'),
(155, 'ED302', 'Curriculum Development', 3, 'BEED', 3, '2nd', '2026-12-07 13:56:06'),
(156, 'ED401', 'Teaching Internship', 6, 'BEED', 4, '1st', '2026-12-07 13:56:06'),
(157, 'SE101', 'The Teaching Profession', 3, 'BSED', 1, '1st', '2026-12-07 13:56:06'),
(158, 'SE102', 'Child and Adolescent Development', 3, 'BSED', 1, '2nd', '2026-12-07 13:56:06'),
(159, 'SE201', 'Principles of Teaching', 3, 'BSED', 2, '1st', '2026-12-07 13:56:06'),
(160, 'SE202', 'Assessment of Learning', 3, 'BSED', 2, '2nd', '2026-12-07 13:56:06'),
(161, 'SE301', 'Curriculum Development', 3, 'BSED', 3, '1st', '2026-12-07 13:56:06'),
(162, 'SE302', 'Teaching Strategies', 3, 'BSED', 3, '2nd', '2026-12-07 13:56:06'),
(163, 'SE401', 'Teaching Internship', 6, 'BSED', 4, '1st', '2026-12-07 13:56:06'),
(164, 'HM101', 'Introduction to Hospitality Industry', 3, 'BSHM', 1, '1st', '2026-12-07 13:56:53'),
(165, 'HM102', 'Food and Beverage Service', 3, 'BSHM', 1, '2nd', '2026-12-07 13:56:53'),
(166, 'HM201', 'Front Office Operations', 3, 'BSHM', 2, '1st', '2026-12-07 13:56:53'),
(167, 'HM202', 'Housekeeping Operations', 3, 'BSHM', 2, '2nd', '2026-12-07 13:56:53'),
(168, 'HM301', 'Food Production Operations', 3, 'BSHM', 3, '1st', '2026-12-07 13:56:53'),
(169, 'HM302', 'Hospitality Marketing', 3, 'BSHM', 3, '2nd', '2026-12-07 13:56:53'),
(170, 'HM401', 'Hospitality Internship', 6, 'BSHM', 4, '1st', '2026-12-07 13:56:53'),
(171, 'TM101', 'Introduction to Tourism', 3, 'BSTM', 1, '1st', '2026-12-07 13:56:53'),
(172, 'TM102', 'Tourism Geography', 3, 'BSTM', 1, '2nd', '2026-12-07 13:56:53'),
(173, 'TM201', 'Travel Agency Operations', 3, 'BSTM', 2, '1st', '2026-12-07 13:56:53'),
(174, 'TM202', 'Tour Guiding Techniques', 3, 'BSTM', 2, '2nd', '2026-12-07 13:56:53'),
(175, 'TM301', 'Tourism Planning and Development', 3, 'BSTM', 3, '1st', '2026-12-07 13:56:53'),
(176, 'TM302', 'Events Management', 3, 'BSTM', 3, '2nd', '2026-12-07 13:56:53'),
(177, 'TM401', 'Tourism Internship', 6, 'BSTM', 4, '1st', '2026-12-07 13:56:53'),
(178, 'COM101', 'Introduction to Communication', 3, 'BACOMM', 1, '1st', '2026-12-07 13:57:45'),
(179, 'COM102', 'Communication Theory', 3, 'BACOMM', 1, '2nd', '2026-12-07 13:57:45'),
(180, 'COM201', 'Public Speaking', 3, 'BACOMM', 2, '1st', '2026-12-07 13:57:45'),
(181, 'COM202', 'Media Writing', 3, 'BACOMM', 2, '2nd', '2026-12-07 13:57:45'),
(182, 'COM301', 'Broadcasting', 3, 'BACOMM', 3, '1st', '2026-12-07 13:57:45'),
(183, 'COM302', 'Digital Media Production', 3, 'BACOMM', 3, '2nd', '2026-12-07 13:57:45'),
(184, 'COM401', 'Communication Research', 3, 'BACOMM', 4, '1st', '2026-12-07 13:57:45'),
(185, 'POL101', 'Introduction to Political Science', 3, 'BAPOLSCI', 1, '1st', '2026-12-07 13:57:45'),
(186, 'POL102', 'Philippine Government and Politics', 3, 'BAPOLSCI', 1, '2nd', '2026-12-07 13:57:45'),
(187, 'POL201', 'Comparative Politics', 3, 'BAPOLSCI', 2, '1st', '2026-12-07 13:57:45'),
(188, 'POL202', 'Political Theory', 3, 'BAPOLSCI', 2, '2nd', '2026-12-07 13:57:45'),
(189, 'POL301', 'International Relations', 3, 'BAPOLSCI', 3, '1st', '2026-12-07 13:57:45'),
(190, 'POL302', 'Public Administration', 3, 'BAPOLSCI', 3, '2nd', '2026-12-07 13:57:45'),
(191, 'POL401', 'Political Science Research', 3, 'BAPOLSCI', 4, '1st', '2026-12-07 13:57:45'),
(192, 'MATH101', 'College Algebra', 3, 'BSMATH', 1, '1st', '2026-12-07 13:57:45'),
(193, 'MATH102', 'Trigonometry', 3, 'BSMATH', 1, '2nd', '2026-12-07 13:57:45'),
(194, 'MATH201', 'Calculus 1', 3, 'BSMATH', 2, '1st', '2026-12-07 13:57:45'),
(195, 'MATH202', 'Linear Algebra', 3, 'BSMATH', 2, '2nd', '2026-12-07 13:57:45'),
(196, 'MATH301', 'Differential Equations', 3, 'BSMATH', 3, '1st', '2026-12-07 13:57:45'),
(197, 'MATH302', 'Abstract Algebra', 3, 'BSMATH', 3, '2nd', '2026-12-07 13:57:45'),
(198, 'MATH401', 'Mathematical Research', 3, 'BSMATH', 4, '1st', '2026-12-07 13:57:45'),
(199, 'ME101', 'Introduction to Mechanical Engineering', 3, 'BSME', 1, '1st', '2026-12-07 13:58:55'),
(200, 'ME102', 'Engineering Mechanics', 3, 'BSME', 1, '2nd', '2026-12-07 13:58:55'),
(201, 'ME201', 'Thermodynamics 1', 3, 'BSME', 2, '1st', '2026-12-07 13:58:55'),
(202, 'ME202', 'Fluid Mechanics', 3, 'BSME', 2, '2nd', '2026-12-07 13:58:55'),
(203, 'ME301', 'Machine Design', 3, 'BSME', 3, '1st', '2026-12-07 13:58:55'),
(204, 'ME302', 'Heat Transfer', 3, 'BSME', 3, '2nd', '2026-12-07 13:58:55'),
(205, 'ME401', 'Mechanical Engineering Design', 3, 'BSME', 4, '1st', '2026-12-07 13:58:55'),
(206, 'ECE101', 'Introduction to Electronics Engineering', 3, 'BSECE', 1, '1st', '2026-12-07 13:58:55'),
(207, 'ECE102', 'Basic Electronics', 3, 'BSECE', 1, '2nd', '2026-12-07 13:58:55'),
(208, 'ECE201', 'Electronic Circuits 1', 3, 'BSECE', 2, '1st', '2026-12-07 13:58:55'),
(209, 'ECE202', 'Digital Systems Design', 3, 'BSECE', 2, '2nd', '2026-12-07 13:58:55'),
(210, 'ECE301', 'Microelectronics', 3, 'BSECE', 3, '1st', '2026-12-07 13:58:55'),
(211, 'ECE302', 'Communication Systems', 3, 'BSECE', 3, '2nd', '2026-12-07 13:58:55'),
(212, 'ECE401', 'Electronics Engineering Project', 3, 'BSECE', 4, '1st', '2026-12-07 13:58:55'),
(213, 'CE103', 'Engineering Mathematics 2', 3, 'BSCE', 1, '1st', '2026-12-08 00:26:02'),
(214, 'CE104', 'Engineering Mechanics', 3, 'BSCE', 1, '1st', '2026-12-08 00:26:02'),
(215, 'CE105', 'Computer Applications for Engineers', 3, 'BSCE', 1, '1st', '2026-12-08 00:26:02'),
(216, 'CE106', 'Engineering Mathematics 3', 3, 'BSCE', 1, '2nd', '2026-12-08 00:26:02'),
(217, 'CE107', 'Building Materials and Construction', 3, 'BSCE', 1, '2nd', '2026-12-08 00:26:02'),
(218, 'CE108', 'Engineering Surveying', 3, 'BSCE', 1, '2nd', '2026-12-08 00:26:02'),
(219, 'CE203', 'Strength of Materials', 3, 'BSCE', 2, '1st', '2026-12-08 00:26:02'),
(220, 'CE204', 'Fluid Mechanics', 3, 'BSCE', 2, '1st', '2026-12-08 00:26:02'),
(221, 'CE205', 'Hydraulics', 3, 'BSCE', 2, '1st', '2026-12-08 00:26:02'),
(222, 'CE206', 'Structural Analysis 1', 3, 'BSCE', 2, '2nd', '2026-12-08 00:26:02'),
(223, 'CE207', 'Transportation Engineering', 3, 'BSCE', 2, '2nd', '2026-12-08 00:26:02'),
(224, 'CE208', 'Geology for Civil Engineers', 3, 'BSCE', 2, '2nd', '2026-12-08 00:26:02'),
(225, 'CE303', 'Structural Design', 3, 'BSCE', 3, '1st', '2026-12-08 00:26:02'),
(226, 'CE304', 'Foundation Engineering', 3, 'BSCE', 3, '1st', '2026-12-08 00:26:02'),
(227, 'CE305', 'Environmental Engineering', 3, 'BSCE', 3, '1st', '2026-12-08 00:26:02'),
(228, 'CE306', 'Steel Design', 3, 'BSCE', 3, '2nd', '2026-12-08 00:26:02'),
(229, 'CE307', 'Construction Project Planning', 3, 'BSCE', 3, '2nd', '2026-12-08 00:26:02'),
(230, 'CE308', 'Water Resources Engineering', 3, 'BSCE', 3, '2nd', '2026-12-08 00:26:02'),
(231, 'CE402', 'Civil Engineering Design', 3, 'BSCE', 4, '1st', '2026-12-08 00:26:02'),
(232, 'CE403', 'Professional Practice', 3, 'BSCE', 4, '1st', '2026-12-08 00:26:02'),
(233, 'CE404', 'Research Methods in Engineering', 3, 'BSCE', 4, '1st', '2026-12-08 00:26:02'),
(234, 'CE405', 'Civil Engineering Capstone', 3, 'BSCE', 4, '2nd', '2026-12-08 00:26:02'),
(235, 'CE406', 'Construction Safety Management', 3, 'BSCE', 4, '2nd', '2026-12-08 00:26:02'),
(236, 'CE407', 'Engineering Economics', 3, 'BSCE', 4, '2nd', '2026-12-08 00:26:02'),
(237, 'CPE103', 'Digital Systems Fundamentals', 3, 'BSCpE', 1, '1st', '2026-12-08 00:26:02'),
(238, 'CPE104', 'Computer Engineering Mathematics', 3, 'BSCpE', 1, '1st', '2026-12-08 00:26:02'),
(239, 'CPE105', 'Introduction to Electronics', 3, 'BSCpE', 1, '1st', '2026-12-08 00:26:02'),
(240, 'CPE106', 'Programming for Computer Engineers', 3, 'BSCpE', 1, '2nd', '2026-12-08 00:26:02'),
(241, 'CPE107', 'Computer-Aided Drafting', 3, 'BSCpE', 1, '2nd', '2026-12-08 00:26:02'),
(242, 'CPE108', 'Basic Electrical Circuits', 3, 'BSCpE', 1, '2nd', '2026-12-08 00:26:02'),
(243, 'CPE203', 'Data Structures', 3, 'BSCpE', 2, '1st', '2026-12-08 00:26:02'),
(244, 'CPE204', 'Computer Organization', 3, 'BSCpE', 2, '1st', '2026-12-08 00:26:02'),
(245, 'CPE205', 'Microprocessor Systems', 3, 'BSCpE', 2, '2nd', '2026-12-08 00:26:02'),
(246, 'CPE206', 'Electronics 1', 3, 'BSCpE', 2, '2nd', '2026-12-08 00:26:02'),
(247, 'CPE207', 'Object-Oriented Programming', 3, 'BSCpE', 2, '2nd', '2026-12-08 00:26:02'),
(248, 'CPE303', 'Embedded Systems', 3, 'BSCpE', 3, '1st', '2026-12-08 00:26:02'),
(249, 'CPE304', 'Computer Architecture', 3, 'BSCpE', 3, '2nd', '2026-12-08 00:26:02'),
(250, 'CPE305', 'Digital Signal Processing', 3, 'BSCpE', 3, '2nd', '2026-12-08 00:26:02'),
(251, 'CPE306', 'Software Engineering', 3, 'BSCpE', 3, '2nd', '2026-12-08 00:26:02'),
(252, 'CPE402', 'Robotics and Automation', 3, 'BSCpE', 4, '1st', '2026-12-08 00:26:02'),
(253, 'CPE403', 'Research Methods', 3, 'BSCpE', 4, '1st', '2026-12-08 00:26:02'),
(254, 'CPE404', 'Computer Engineering Capstone', 3, 'BSCpE', 4, '2nd', '2026-12-08 00:26:02'),
(255, 'CPE405', 'Professional Practice', 3, 'BSCpE', 4, '2nd', '2026-12-08 00:26:02'),
(256, 'CPE406', 'Emerging Computer Technologies', 3, 'BSCpE', 4, '2nd', '2026-12-08 00:26:02'),
(276, 'EE103', 'Electrical Engineering Mathematics 2', 3, 'BSEE', 1, '1st', '2026-12-08 00:30:01'),
(277, 'EE104', 'Basic Electrical Circuits', 3, 'BSEE', 1, '1st', '2026-12-08 00:30:01'),
(278, 'EE105', 'Electrical Engineering Fundamentals', 3, 'BSEE', 1, '1st', '2026-12-08 00:30:01'),
(279, 'EE106', 'Engineering Physics 2', 3, 'BSEE', 1, '2nd', '2026-12-08 00:30:01'),
(280, 'EE107', 'Electrical Drafting', 3, 'BSEE', 1, '2nd', '2026-12-08 00:30:01'),
(281, 'EE108', 'Computer Programming for Engineers', 3, 'BSEE', 1, '2nd', '2026-12-08 00:30:01'),
(282, 'EE203', 'Electrical Measurements', 3, 'BSEE', 2, '1st', '2026-12-08 00:30:01'),
(283, 'EE204', 'Circuit Analysis 2', 3, 'BSEE', 2, '2nd', '2026-12-08 00:30:01'),
(284, 'EE205', 'Electronic Devices and Circuits', 3, 'BSEE', 2, '2nd', '2026-12-08 00:30:01'),
(285, 'EE206', 'Electrical Machines 1', 3, 'BSEE', 2, '2nd', '2026-12-08 00:30:01'),
(286, 'EE303', 'Control Systems', 3, 'BSEE', 3, '1st', '2026-12-08 00:30:01'),
(287, 'EE304', 'Power Electronics', 3, 'BSEE', 3, '2nd', '2026-12-08 00:30:01'),
(288, 'EE305', 'Electrical Power Distribution', 3, 'BSEE', 3, '2nd', '2026-12-08 00:30:01'),
(289, 'EE306', 'Renewable Energy Systems', 3, 'BSEE', 3, '2nd', '2026-12-08 00:30:01'),
(290, 'EE402', 'Electrical Safety Engineering', 3, 'BSEE', 4, '1st', '2026-12-08 00:30:01'),
(291, 'EE403', 'Research Methods in Engineering', 3, 'BSEE', 4, '1st', '2026-12-08 00:30:01'),
(292, 'EE404', 'Electrical Engineering Capstone', 3, 'BSEE', 4, '2nd', '2026-12-08 00:30:01'),
(293, 'EE405', 'Professional Practice', 3, 'BSEE', 4, '2nd', '2026-12-08 00:30:01'),
(294, 'EE406', 'Advanced Power Systems', 3, 'BSEE', 4, '2nd', '2026-12-08 00:30:01'),
(295, 'ME103', 'Engineering Mathematics 2', 3, 'BSME', 1, '1st', '2026-12-08 00:30:01'),
(296, 'ME104', 'Engineering Mechanics', 3, 'BSME', 1, '1st', '2026-12-08 00:30:01'),
(297, 'ME105', 'Computer-Aided Drafting', 3, 'BSME', 1, '1st', '2026-12-08 00:30:01'),
(298, 'ME106', 'Engineering Physics 2', 3, 'BSME', 1, '2nd', '2026-12-08 00:30:01'),
(299, 'ME107', 'Thermodynamics 1', 3, 'BSME', 1, '2nd', '2026-12-08 00:30:01'),
(300, 'ME108', 'Manufacturing Processes', 3, 'BSME', 1, '2nd', '2026-12-08 00:30:01'),
(301, 'ME203', 'Fluid Mechanics', 3, 'BSME', 2, '1st', '2026-12-08 00:30:01'),
(302, 'ME204', 'Thermodynamics 2', 3, 'BSME', 2, '2nd', '2026-12-08 00:30:01'),
(303, 'ME205', 'Machine Design 1', 3, 'BSME', 2, '2nd', '2026-12-08 00:30:01'),
(304, 'ME206', 'Heat Transfer', 3, 'BSME', 2, '2nd', '2026-12-08 00:30:01'),
(305, 'ME303', 'Internal Combustion Engines', 3, 'BSME', 3, '1st', '2026-12-08 00:30:01'),
(306, 'ME304', 'Mechanical Vibrations', 3, 'BSME', 3, '2nd', '2026-12-08 00:30:01'),
(307, 'ME305', 'Industrial Plant Engineering', 3, 'BSME', 3, '2nd', '2026-12-08 00:30:01'),
(308, 'ME306', 'Fluid Machinery', 3, 'BSME', 3, '2nd', '2026-12-08 00:30:01'),
(309, 'ME402', 'Engineering Management', 3, 'BSME', 4, '1st', '2026-12-08 00:30:01'),
(310, 'ME403', 'Research Methods', 3, 'BSME', 4, '1st', '2026-12-08 00:30:01'),
(311, 'ME404', 'Mechanical Engineering Capstone', 3, 'BSME', 4, '2nd', '2026-12-08 00:30:01'),
(312, 'ME405', 'Professional Practice', 3, 'BSME', 4, '2nd', '2026-12-08 00:30:01'),
(313, 'ME406', 'Advanced Manufacturing Technology', 3, 'BSME', 4, '2nd', '2026-12-08 00:30:01'),
(314, 'ECE103', 'Engineering Mathematics 2', 3, 'BSECE', 1, '1st', '2026-12-08 00:30:01'),
(315, 'ECE104', 'Basic Electronics', 3, 'BSECE', 1, '1st', '2026-12-08 00:30:01'),
(316, 'ECE105', 'Electrical Circuits', 3, 'BSECE', 1, '1st', '2026-12-08 00:30:01'),
(317, 'ECE106', 'Engineering Physics 2', 3, 'BSECE', 1, '2nd', '2026-12-08 00:30:01'),
(318, 'ECE107', 'Digital Logic Fundamentals', 3, 'BSECE', 1, '2nd', '2026-12-08 00:30:01'),
(319, 'ECE108', 'Computer Programming', 3, 'BSECE', 1, '2nd', '2026-12-08 00:30:01'),
(320, 'ECE203', 'Digital Systems Design', 3, 'BSECE', 2, '1st', '2026-12-08 00:30:01'),
(321, 'ECE204', 'Electronic Circuits 2', 3, 'BSECE', 2, '2nd', '2026-12-08 00:30:01'),
(322, 'ECE205', 'Microprocessors', 3, 'BSECE', 2, '2nd', '2026-12-08 00:30:01'),
(323, 'ECE206', 'Electromagnetics', 3, 'BSECE', 2, '2nd', '2026-12-08 00:30:01'),
(324, 'ECE303', 'Microelectronics', 3, 'BSECE', 3, '1st', '2026-12-08 00:30:01'),
(325, 'ECE304', 'Communication Systems 2', 3, 'BSECE', 3, '2nd', '2026-12-08 00:30:01'),
(326, 'ECE305', 'Digital Signal Processing', 3, 'BSECE', 3, '2nd', '2026-12-08 00:30:01'),
(327, 'ECE306', 'Wireless Communications', 3, 'BSECE', 3, '2nd', '2026-12-08 00:30:01'),
(328, 'ECE402', 'Telecommunications Engineering', 3, 'BSECE', 4, '1st', '2026-12-08 00:30:01'),
(329, 'ECE403', 'Research Methods', 3, 'BSECE', 4, '1st', '2026-12-08 00:30:01'),
(330, 'ECE404', 'Electronics Engineering Capstone', 3, 'BSECE', 4, '2nd', '2026-12-08 00:30:01'),
(331, 'ECE405', 'Professional Practice', 3, 'BSECE', 4, '2nd', '2026-12-08 00:30:01'),
(332, 'ECE406', 'Advanced Electronics', 3, 'BSECE', 4, '2nd', '2026-12-08 00:30:01'),
(339, 'IT106', 'Computer Programming 1 Laboratory', 1, 'BSIT', 1, '1st', '2026-12-08 00:31:44'),
(340, 'IT107', 'Introduction to Information Technology', 3, 'BSIT', 1, '1st', '2026-12-08 00:31:44'),
(341, 'IT108', 'Mathematics for Computing', 3, 'BSIT', 1, '1st', '2026-12-08 00:31:44'),
(342, 'IT109', 'Human Computer Interaction', 3, 'BSIT', 1, '2nd', '2026-12-08 00:31:44'),
(343, 'IT110', 'Computer Programming 2 Laboratory', 1, 'BSIT', 1, '2nd', '2026-12-08 00:31:44'),
(344, 'IT111', 'Introduction to Web Development', 3, 'BSIT', 1, '2nd', '2026-12-08 00:31:44'),
(345, 'IT206', 'Database Management Systems 2', 3, 'BSIT', 2, '1st', '2026-12-08 00:31:44'),
(346, 'IT207', 'Networking 2', 3, 'BSIT', 2, '1st', '2026-12-08 00:31:44'),
(347, 'IT208', 'Object-Oriented Programming 2', 3, 'BSIT', 2, '1st', '2026-12-08 00:31:44'),
(348, 'IT209', 'Systems Integration', 3, 'BSIT', 2, '2nd', '2026-12-08 00:31:44'),
(349, 'IT210', 'Information Assurance', 3, 'BSIT', 2, '2nd', '2026-12-08 00:31:44'),
(350, 'IT211', 'Mobile Application Development', 3, 'BSIT', 2, '2nd', '2026-12-08 00:31:44'),
(351, 'IT304', 'Web Systems and Technologies', 3, 'BSIT', 3, '1st', '2026-12-08 00:31:44'),
(352, 'IT305', 'Systems Administration', 3, 'BSIT', 3, '1st', '2026-12-08 00:31:44'),
(353, 'IT306', 'IT Project Management', 3, 'BSIT', 3, '1st', '2026-12-08 00:31:44'),
(354, 'IT307', 'Cloud Computing', 3, 'BSIT', 3, '2nd', '2026-12-08 00:31:44'),
(355, 'IT308', 'Information Technology Elective 1', 3, 'BSIT', 3, '2nd', '2026-12-08 00:31:44'),
(356, 'IT309', 'IT Research Methods', 3, 'BSIT', 3, '2nd', '2026-12-08 00:31:44'),
(357, 'IT403', 'IT Professional Ethics', 3, 'BSIT', 4, '1st', '2026-12-08 00:31:44'),
(358, 'IT404', 'IT Capstone Project 2', 3, 'BSIT', 4, '1st', '2026-12-08 00:31:44'),
(359, 'IT405', 'IT Elective 2', 3, 'BSIT', 4, '1st', '2026-12-08 00:31:44'),
(360, 'IT406', 'Practicum Preparation', 3, 'BSIT', 4, '2nd', '2026-12-08 00:31:44'),
(361, 'IT407', 'IT Internship', 6, 'BSIT', 4, '2nd', '2026-12-08 00:31:44'),
(362, 'IT408', 'Emerging Technologies', 3, 'BSIT', 4, '2nd', '2026-12-08 00:31:44'),
(363, 'CS104', 'Computer Organization', 3, 'BSCS', 1, '2nd', '2026-12-08 00:31:44'),
(364, 'CS105', 'Advanced Programming Fundamentals', 3, 'BSCS', 1, '2nd', '2026-12-08 00:31:44'),
(365, 'CS106', 'Introduction to Algorithms', 3, 'BSCS', 1, '2nd', '2026-12-08 00:31:44'),
(366, 'CS203', 'Database Systems', 3, 'BSCS', 2, '1st', '2026-12-08 00:31:44'),
(367, 'CS204', 'Programming Languages', 3, 'BSCS', 2, '2nd', '2026-12-08 00:31:44'),
(368, 'CS205', 'Operating Systems', 3, 'BSCS', 2, '2nd', '2026-12-08 00:31:44'),
(369, 'CS206', 'Software Engineering', 3, 'BSCS', 2, '2nd', '2026-12-08 00:31:44'),
(370, 'CS303', 'Theory of Computation', 3, 'BSCS', 3, '1st', '2026-12-08 00:31:44'),
(371, 'CS304', 'Machine Learning', 3, 'BSCS', 3, '2nd', '2026-12-08 00:31:44'),
(372, 'CS305', 'Information Security', 3, 'BSCS', 3, '2nd', '2026-12-08 00:31:44'),
(373, 'CS306', 'Compiler Design', 3, 'BSCS', 3, '2nd', '2026-12-08 00:31:44'),
(374, 'CS402', 'Research Methods in Computing', 3, 'BSCS', 4, '1st', '2026-12-08 00:31:44'),
(375, 'CS403', 'CS Elective 1', 3, 'BSCS', 4, '1st', '2026-12-08 00:31:44'),
(376, 'CS404', 'Computer Science Capstone', 3, 'BSCS', 4, '2nd', '2026-12-08 00:31:44'),
(377, 'CS405', 'CS Elective 2', 3, 'BSCS', 4, '2nd', '2026-12-08 00:31:44'),
(378, 'CS406', 'Professional Practice', 3, 'BSCS', 4, '2nd', '2026-12-08 00:31:44'),
(379, 'IS103', 'Fundamentals of Programming', 3, 'BSIS', 1, '1st', '2026-12-08 00:31:44'),
(380, 'IS104', 'Business Mathematics', 3, 'BSIS', 1, '2nd', '2026-12-08 00:31:44'),
(381, 'IS105', 'Database Fundamentals', 3, 'BSIS', 1, '2nd', '2026-12-08 00:31:44'),
(382, 'IS106', 'Web Technologies', 3, 'BSIS', 1, '2nd', '2026-12-08 00:31:44'),
(383, 'IS203', 'Database Management', 3, 'BSIS', 2, '1st', '2026-12-08 00:31:44'),
(384, 'IS204', 'Business Process Management', 3, 'BSIS', 2, '2nd', '2026-12-08 00:31:44'),
(385, 'IS205', 'Information Systems Security', 3, 'BSIS', 2, '2nd', '2026-12-08 00:31:44'),
(386, 'IS206', 'Systems Development', 3, 'BSIS', 2, '2nd', '2026-12-08 00:31:44'),
(387, 'IS303', 'Data Analytics', 3, 'BSIS', 3, '1st', '2026-12-08 00:31:44'),
(388, 'IS304', 'Enterprise Resource Planning', 3, 'BSIS', 3, '2nd', '2026-12-08 00:31:44'),
(389, 'IS305', 'Information Systems Audit', 3, 'BSIS', 3, '2nd', '2026-12-08 00:31:44'),
(390, 'IS306', 'IS Research Methods', 3, 'BSIS', 3, '2nd', '2026-12-08 00:31:44'),
(391, 'IS402', 'IS Capstone Project', 3, 'BSIS', 4, '1st', '2026-12-08 00:31:44'),
(392, 'IS403', 'Professional Ethics in IT', 3, 'BSIS', 4, '1st', '2026-12-08 00:31:44'),
(393, 'IS404', 'Information Systems Internship', 6, 'BSIS', 4, '2nd', '2026-12-08 00:31:44'),
(394, 'IS405', 'Emerging Information Systems', 3, 'BSIS', 4, '2nd', '2026-12-08 00:31:44'),
(395, 'IS406', 'IS Elective', 3, 'BSIS', 4, '2nd', '2026-12-08 00:31:44'),
(402, 'NUR106', 'Fundamentals of Nursing 1', 3, 'BSN', 1, '1st', '2026-12-08 00:33:43'),
(403, 'NUR107', 'Anatomy and Physiology', 3, 'BSN', 1, '1st', '2026-12-08 00:33:43'),
(404, 'NUR108', 'Health Assessment', 3, 'BSN', 1, '1st', '2026-12-08 00:33:43'),
(405, 'NUR109', 'Fundamentals of Nursing 2', 3, 'BSN', 1, '2nd', '2026-12-08 00:33:43'),
(406, 'NUR110', 'Nutrition and Diet Therapy', 3, 'BSN', 1, '2nd', '2026-12-08 00:33:43'),
(407, 'NUR111', 'Community Health Concepts', 3, 'BSN', 1, '2nd', '2026-12-08 00:33:43'),
(408, 'NUR206', 'Medical Surgical Nursing 1', 3, 'BSN', 2, '1st', '2026-12-08 00:33:43'),
(409, 'NUR207', 'Pharmacology for Nurses', 3, 'BSN', 2, '1st', '2026-12-08 00:33:43'),
(410, 'NUR208', 'Maternal and Child Nursing', 3, 'BSN', 2, '1st', '2026-12-08 00:33:43'),
(411, 'NUR209', 'Medical Surgical Nursing 2', 3, 'BSN', 2, '2nd', '2026-12-08 00:33:43'),
(412, 'NUR210', 'Nursing Research 1', 3, 'BSN', 2, '2nd', '2026-12-08 00:33:43'),
(413, 'NUR211', 'Mental Health Nursing', 3, 'BSN', 2, '2nd', '2026-12-08 00:33:43'),
(414, 'NUR306', 'Community Health Nursing', 3, 'BSN', 3, '1st', '2026-12-08 00:33:43'),
(415, 'NUR307', 'Nursing Leadership', 3, 'BSN', 3, '1st', '2026-12-08 00:33:43'),
(416, 'NUR308', 'Care of Older Adults', 3, 'BSN', 3, '1st', '2026-12-08 00:33:43'),
(417, 'NUR309', 'Critical Care Nursing', 3, 'BSN', 3, '2nd', '2026-12-08 00:33:43'),
(418, 'NUR310', 'Nursing Research 2', 3, 'BSN', 3, '2nd', '2026-12-08 00:33:43'),
(419, 'NUR311', 'Disaster Nursing', 3, 'BSN', 3, '2nd', '2026-12-08 00:33:43'),
(420, 'NUR406', 'Nursing Internship 1', 6, 'BSN', 4, '1st', '2026-12-08 00:33:43'),
(421, 'NUR407', 'Nursing Ethics', 3, 'BSN', 4, '1st', '2026-12-08 00:33:43'),
(422, 'NUR408', 'Nursing Elective 1', 3, 'BSN', 4, '1st', '2026-12-08 00:33:43'),
(423, 'NUR409', 'Nursing Internship 2', 6, 'BSN', 4, '2nd', '2026-12-08 00:33:43'),
(424, 'NUR410', 'Nursing Leadership Practice', 3, 'BSN', 4, '2nd', '2026-12-08 00:33:43'),
(425, 'NUR411', 'Nursing Elective 2', 3, 'BSN', 4, '2nd', '2026-12-08 00:33:43'),
(426, 'MT106', 'Clinical Chemistry 1', 3, 'BSMT', 1, '1st', '2026-12-08 00:33:43'),
(427, 'MT107', 'Human Anatomy and Physiology', 3, 'BSMT', 1, '1st', '2026-12-08 00:33:43'),
(428, 'MT108', 'Medical Technology Practice', 3, 'BSMT', 1, '1st', '2026-12-08 00:33:43'),
(429, 'MT109', 'Clinical Microscopy 1', 3, 'BSMT', 1, '2nd', '2026-12-08 00:33:43'),
(430, 'MT110', 'Hematology 1', 3, 'BSMT', 1, '2nd', '2026-12-08 00:33:43'),
(431, 'MT111', 'Medical Parasitology', 3, 'BSMT', 1, '2nd', '2026-12-08 00:33:43'),
(432, 'MT206', 'Clinical Chemistry 2', 3, 'BSMT', 2, '1st', '2026-12-08 00:33:43'),
(433, 'MT207', 'Hematology 2', 3, 'BSMT', 2, '1st', '2026-12-08 00:33:43'),
(434, 'MT208', 'Immunology and Serology', 3, 'BSMT', 2, '1st', '2026-12-08 00:33:43'),
(435, 'MT209', 'Clinical Microscopy 2', 3, 'BSMT', 2, '2nd', '2026-12-08 00:33:43'),
(436, 'MT210', 'Blood Banking', 3, 'BSMT', 2, '2nd', '2026-12-08 00:33:43'),
(437, 'MT211', 'Medical Microbiology', 3, 'BSMT', 2, '2nd', '2026-12-08 00:33:43'),
(438, 'MT306', 'Clinical Bacteriology', 3, 'BSMT', 3, '1st', '2026-12-08 00:33:43'),
(439, 'MT307', 'Laboratory Management', 3, 'BSMT', 3, '1st', '2026-12-08 00:33:43'),
(440, 'MT308', 'Clinical Immunology', 3, 'BSMT', 3, '1st', '2026-12-08 00:33:43'),
(441, 'MT309', 'Molecular Diagnostics', 3, 'BSMT', 3, '2nd', '2026-12-08 00:33:43'),
(442, 'MT310', 'Research in Medical Technology', 3, 'BSMT', 3, '2nd', '2026-12-08 00:33:43'),
(443, 'MT311', 'Advanced Hematology', 3, 'BSMT', 3, '2nd', '2026-12-08 00:33:43'),
(444, 'MT406', 'Clinical Internship 1', 6, 'BSMT', 4, '1st', '2026-12-08 00:33:43'),
(445, 'MT407', 'Clinical Internship 2', 6, 'BSMT', 4, '1st', '2026-12-08 00:33:43'),
(446, 'MT408', 'Medical Technology Ethics', 3, 'BSMT', 4, '1st', '2026-12-08 00:33:43'),
(447, 'MT409', 'Clinical Internship 3', 6, 'BSMT', 4, '2nd', '2026-12-08 00:33:43'),
(448, 'MT410', 'Clinical Internship 4', 6, 'BSMT', 4, '2nd', '2026-12-08 00:33:43'),
(449, 'MT411', 'Medical Technology Research', 3, 'BSMT', 4, '2nd', '2026-12-08 00:33:43'),
(450, 'PH106', 'Pharmaceutical Calculations', 3, 'BSP', 1, '1st', '2026-12-08 00:33:43'),
(451, 'PH107', 'General and Inorganic Chemistry', 3, 'BSP', 1, '1st', '2026-12-08 00:33:43'),
(452, 'PH108', 'Human Anatomy and Physiology', 3, 'BSP', 1, '1st', '2026-12-08 00:33:43'),
(453, 'PH109', 'Organic Chemistry', 3, 'BSP', 1, '2nd', '2026-12-08 00:33:43'),
(454, 'PH110', 'Pharmaceutical Botany', 3, 'BSP', 1, '2nd', '2026-12-08 00:33:43'),
(455, 'PH111', 'Introduction to Pharmacy Practice', 3, 'BSP', 1, '2nd', '2026-12-08 00:33:43'),
(456, 'PH206', 'Pharmaceutical Analysis 1', 3, 'BSP', 2, '1st', '2026-12-08 00:33:43'),
(457, 'PH207', 'Physical Pharmacy', 3, 'BSP', 2, '1st', '2026-12-08 00:33:43'),
(458, 'PH208', 'Pharmacology 1', 3, 'BSP', 2, '1st', '2026-12-08 00:33:43'),
(459, 'PH209', 'Pharmaceutical Microbiology', 3, 'BSP', 2, '2nd', '2026-12-08 00:33:43'),
(460, 'PH210', 'Pharmacognosy', 3, 'BSP', 2, '2nd', '2026-12-08 00:33:43'),
(461, 'PH211', 'Pharmacology 2', 3, 'BSP', 2, '2nd', '2026-12-08 00:33:43'),
(462, 'PH306', 'Pharmaceutical Analysis 2', 3, 'BSP', 3, '1st', '2026-12-08 00:33:43'),
(463, 'PH307', 'Medicinal Chemistry 1', 3, 'BSP', 3, '1st', '2026-12-08 00:33:43'),
(464, 'PH308', 'Pharmacy Law and Ethics', 3, 'BSP', 3, '1st', '2026-12-08 00:33:43'),
(465, 'PH309', 'Hospital Pharmacy', 3, 'BSP', 3, '2nd', '2026-12-08 00:33:43'),
(466, 'PH310', 'Medicinal Chemistry 2', 3, 'BSP', 3, '2nd', '2026-12-08 00:33:43'),
(467, 'PH311', 'Pharmacotherapy 1', 3, 'BSP', 3, '2nd', '2026-12-08 00:33:43'),
(468, 'PH406', 'Clinical Pharmacy', 3, 'BSP', 4, '1st', '2026-12-08 00:33:43'),
(469, 'PH407', 'Pharmacotherapy 2', 3, 'BSP', 4, '1st', '2026-12-08 00:33:43'),
(470, 'PH408', 'Community Pharmacy Practice', 3, 'BSP', 4, '1st', '2026-12-08 00:33:43'),
(471, 'PH409', 'Pharmacy Internship 1', 6, 'BSP', 4, '2nd', '2026-12-08 00:33:43'),
(472, 'PH410', 'Pharmacy Internship 2', 6, 'BSP', 4, '2nd', '2026-12-08 00:33:43'),
(473, 'PH411', 'Pharmacy Research', 3, 'BSP', 4, '2nd', '2026-12-08 00:33:43'),
(474, 'BIO106', 'Cell Biology', 3, 'BSBIO', 1, '1st', '2026-12-08 00:33:43'),
(475, 'BIO107', 'General Zoology', 3, 'BSBIO', 1, '1st', '2026-12-08 00:33:43'),
(476, 'BIO108', 'General Botany', 3, 'BSBIO', 1, '1st', '2026-12-08 00:33:43'),
(477, 'BIO109', 'Biostatistics', 3, 'BSBIO', 1, '2nd', '2026-12-08 00:33:43'),
(478, 'BIO110', 'Genetics', 3, 'BSBIO', 1, '2nd', '2026-12-08 00:33:43'),
(479, 'BIO111', 'Ecology', 3, 'BSBIO', 1, '2nd', '2026-12-08 00:33:43'),
(480, 'BIO206', 'Microbiology', 3, 'BSBIO', 2, '1st', '2026-12-08 00:33:43'),
(481, 'BIO207', 'Plant Physiology', 3, 'BSBIO', 2, '1st', '2026-12-08 00:33:43'),
(482, 'BIO208', 'Animal Physiology', 3, 'BSBIO', 2, '1st', '2026-12-08 00:33:43'),
(483, 'BIO209', 'Molecular Biology', 3, 'BSBIO', 2, '2nd', '2026-12-08 00:33:43'),
(484, 'BIO210', 'Evolutionary Biology', 3, 'BSBIO', 2, '2nd', '2026-12-08 00:33:43'),
(485, 'BIO211', 'Systematics', 3, 'BSBIO', 2, '2nd', '2026-12-08 00:33:43'),
(486, 'BIO306', 'Biochemistry', 3, 'BSBIO', 3, '1st', '2026-12-08 00:33:43'),
(487, 'BIO307', 'Environmental Biology', 3, 'BSBIO', 3, '1st', '2026-12-08 00:33:43'),
(488, 'BIO308', 'Developmental Biology', 3, 'BSBIO', 3, '1st', '2026-12-08 00:33:43'),
(489, 'BIO309', 'Immunology', 3, 'BSBIO', 3, '2nd', '2026-12-08 00:33:43'),
(490, 'BIO310', 'Research Methods in Biology', 3, 'BSBIO', 3, '2nd', '2026-12-08 00:33:43'),
(491, 'BIO311', 'Marine Biology', 3, 'BSBIO', 3, '2nd', '2026-12-08 00:33:43'),
(492, 'BIO406', 'Biology Research 1', 3, 'BSBIO', 4, '1st', '2026-12-08 00:33:43'),
(493, 'BIO407', 'Biotechnology', 3, 'BSBIO', 4, '1st', '2026-12-08 00:33:43'),
(494, 'BIO408', 'Conservation Biology', 3, 'BSBIO', 4, '1st', '2026-12-08 00:33:43'),
(495, 'BIO409', 'Biology Research 2', 3, 'BSBIO', 4, '2nd', '2026-12-08 00:33:43'),
(496, 'BIO410', 'Field Biology', 3, 'BSBIO', 4, '2nd', '2026-12-08 00:33:43'),
(497, 'BIO411', 'Advanced Laboratory Techniques', 3, 'BSBIO', 4, '2nd', '2026-12-08 00:33:43'),
(498, 'PSY106', 'Introduction to Psychology', 3, 'BSPSY', 1, '1st', '2026-12-08 00:33:43'),
(499, 'PSY107', 'Developmental Psychology', 3, 'BSPSY', 1, '1st', '2026-12-08 00:33:43'),
(500, 'PSY108', 'Psychological Statistics', 3, 'BSPSY', 1, '1st', '2026-12-08 00:33:43'),
(501, 'PSY109', 'Social Psychology', 3, 'BSPSY', 1, '2nd', '2026-12-08 00:33:43'),
(502, 'PSY110', 'Personality Psychology', 3, 'BSPSY', 1, '2nd', '2026-12-08 00:33:43'),
(503, 'PSY111', 'Abnormal Psychology', 3, 'BSPSY', 1, '2nd', '2026-12-08 00:33:43'),
(504, 'PSY206', 'Cognitive Psychology', 3, 'BSPSY', 2, '1st', '2026-12-08 00:33:43'),
(505, 'PSY207', 'Experimental Psychology', 3, 'BSPSY', 2, '1st', '2026-12-08 00:33:43'),
(506, 'PSY208', 'Psychological Assessment 1', 3, 'BSPSY', 2, '1st', '2026-12-08 00:33:43'),
(507, 'PSY209', 'Industrial Psychology', 3, 'BSPSY', 2, '2nd', '2026-12-08 00:33:43'),
(508, 'PSY210', 'Biological Psychology', 3, 'BSPSY', 2, '2nd', '2026-12-08 00:33:43'),
(509, 'PSY211', 'Psychological Assessment 2', 3, 'BSPSY', 2, '2nd', '2026-12-08 00:33:43'),
(510, 'PSY306', 'Clinical Psychology', 3, 'BSPSY', 3, '1st', '2026-12-08 00:33:43'),
(511, 'PSY307', 'Counseling Psychology', 3, 'BSPSY', 3, '1st', '2026-12-08 00:33:43'),
(512, 'PSY308', 'Research Methods in Psychology', 3, 'BSPSY', 3, '1st', '2026-12-08 00:33:43'),
(513, 'PSY309', 'Educational Psychology', 3, 'BSPSY', 3, '2nd', '2026-12-08 00:33:43'),
(514, 'PSY310', 'Psychological Testing', 3, 'BSPSY', 3, '2nd', '2026-12-08 00:33:43'),
(515, 'PSY311', 'Community Psychology', 3, 'BSPSY', 3, '2nd', '2026-12-08 00:33:43'),
(516, 'PSY406', 'Psychology Research 1', 3, 'BSPSY', 4, '1st', '2026-12-08 00:33:43'),
(517, 'PSY407', 'Psychotherapy', 3, 'BSPSY', 4, '1st', '2026-12-08 00:33:43'),
(518, 'PSY408', 'Psychology Elective 1', 3, 'BSPSY', 4, '1st', '2026-12-08 00:33:43'),
(519, 'PSY409', 'Psychology Research 2', 3, 'BSPSY', 4, '2nd', '2026-12-08 00:33:43'),
(520, 'PSY410', 'Practicum in Psychology', 6, 'BSPSY', 4, '2nd', '2026-12-08 00:33:43'),
(521, 'PSY411', 'Psychology Elective 2', 3, 'BSPSY', 4, '2nd', '2026-12-08 00:33:43'),
(529, 'ACC106', 'Financial Accounting 1', 3, 'BSA', 1, '1st', '2026-12-08 00:35:32'),
(530, 'ACC107', 'Business Mathematics', 3, 'BSA', 1, '1st', '2026-12-08 00:35:32'),
(531, 'ACC108', 'Introduction to Accounting', 3, 'BSA', 1, '1st', '2026-12-08 00:35:32'),
(532, 'ACC109', 'Financial Accounting 2', 3, 'BSA', 1, '2nd', '2026-12-08 00:35:32'),
(533, 'ACC110', 'Business Law', 3, 'BSA', 1, '2nd', '2026-12-08 00:35:32'),
(534, 'ACC111', 'Cost Accounting Fundamentals', 3, 'BSA', 1, '2nd', '2026-12-08 00:35:32'),
(535, 'ACC206', 'Intermediate Accounting 1', 3, 'BSA', 2, '1st', '2026-12-08 00:35:32'),
(536, 'ACC207', 'Management Accounting', 3, 'BSA', 2, '1st', '2026-12-08 00:35:32'),
(537, 'ACC208', 'Taxation 1', 3, 'BSA', 2, '1st', '2026-12-08 00:35:32'),
(538, 'ACC209', 'Intermediate Accounting 2', 3, 'BSA', 2, '2nd', '2026-12-08 00:35:32'),
(539, 'ACC210', 'Auditing Principles', 3, 'BSA', 2, '2nd', '2026-12-08 00:35:32'),
(540, 'ACC211', 'Taxation 2', 3, 'BSA', 2, '2nd', '2026-12-08 00:35:32'),
(541, 'ACC306', 'Advanced Financial Accounting', 3, 'BSA', 3, '1st', '2026-12-08 00:35:32'),
(542, 'ACC307', 'Auditing and Assurance', 3, 'BSA', 3, '1st', '2026-12-08 00:35:32'),
(543, 'ACC308', 'Accounting Information Systems', 3, 'BSA', 3, '1st', '2026-12-08 00:35:32'),
(544, 'ACC309', 'Business and Transfer Taxation', 3, 'BSA', 3, '2nd', '2026-12-08 00:35:32'),
(545, 'ACC310', 'Strategic Cost Management', 3, 'BSA', 3, '2nd', '2026-12-08 00:35:32'),
(546, 'ACC311', 'Financial Management', 3, 'BSA', 3, '2nd', '2026-12-08 00:35:32'),
(547, 'ACC406', 'Advanced Auditing', 3, 'BSA', 4, '1st', '2026-12-08 00:35:32'),
(548, 'ACC407', 'Accounting Research', 3, 'BSA', 4, '1st', '2026-12-08 00:35:32'),
(549, 'ACC408', 'Accounting Elective 1', 3, 'BSA', 4, '1st', '2026-12-08 00:35:32'),
(550, 'ACC409', 'Professional Practice', 3, 'BSA', 4, '2nd', '2026-12-08 00:35:32'),
(551, 'ACC410', 'Accounting Internship', 6, 'BSA', 4, '2nd', '2026-12-08 00:35:32'),
(552, 'ACC411', 'Accounting Elective 2', 3, 'BSA', 4, '2nd', '2026-12-08 00:35:32'),
(553, 'BBA106', 'Principles of Management', 3, 'BSBA', 1, '1st', '2026-12-08 00:35:32'),
(554, 'BBA107', 'Business Mathematics', 3, 'BSBA', 1, '1st', '2026-12-08 00:35:32'),
(555, 'BBA108', 'Introduction to Business', 3, 'BSBA', 1, '1st', '2026-12-08 00:35:32'),
(556, 'BBA109', 'Principles of Marketing', 3, 'BSBA', 1, '2nd', '2026-12-08 00:35:32'),
(557, 'BBA110', 'Business Communication', 3, 'BSBA', 1, '2nd', '2026-12-08 00:35:32'),
(558, 'BBA111', 'Fundamentals of Finance', 3, 'BSBA', 1, '2nd', '2026-12-08 00:35:32'),
(559, 'BBA206', 'Human Resource Management', 3, 'BSBA', 2, '1st', '2026-12-08 00:35:32'),
(560, 'BBA207', 'Operations Management', 3, 'BSBA', 2, '1st', '2026-12-08 00:35:32'),
(561, 'BBA208', 'Business Research Methods', 3, 'BSBA', 2, '1st', '2026-12-08 00:35:32'),
(562, 'BBA209', 'Organizational Behavior', 3, 'BSBA', 2, '2nd', '2026-12-08 00:35:32'),
(563, 'BBA210', 'Financial Management', 3, 'BSBA', 2, '2nd', '2026-12-08 00:35:32'),
(564, 'BBA211', 'Business Analytics', 3, 'BSBA', 2, '2nd', '2026-12-08 00:35:32'),
(565, 'BBA306', 'Strategic Management', 3, 'BSBA', 3, '1st', '2026-12-08 00:35:32'),
(566, 'BBA307', 'International Business', 3, 'BSBA', 3, '1st', '2026-12-08 00:35:32'),
(567, 'BBA308', 'Business Ethics', 3, 'BSBA', 3, '1st', '2026-12-08 00:35:32'),
(568, 'BBA309', 'Entrepreneurial Management', 3, 'BSBA', 3, '2nd', '2026-12-08 00:35:32'),
(569, 'BBA310', 'Project Management', 3, 'BSBA', 3, '2nd', '2026-12-08 00:35:32'),
(570, 'BBA311', 'Business Policy', 3, 'BSBA', 3, '2nd', '2026-12-08 00:35:32'),
(571, 'BBA406', 'Business Strategy Seminar', 3, 'BSBA', 4, '1st', '2026-12-08 00:35:32'),
(572, 'BBA407', 'Business Research Project', 3, 'BSBA', 4, '1st', '2026-12-08 00:35:32'),
(573, 'BBA408', 'Business Elective 1', 3, 'BSBA', 4, '1st', '2026-12-08 00:35:32'),
(574, 'BBA409', 'Business Internship', 6, 'BSBA', 4, '2nd', '2026-12-08 00:35:32'),
(575, 'BBA410', 'Leadership and Governance', 3, 'BSBA', 4, '2nd', '2026-12-08 00:35:32'),
(576, 'BBA411', 'Business Elective 2', 3, 'BSBA', 4, '2nd', '2026-12-08 00:35:32'),
(577, 'ENT106', 'Introduction to Entrepreneurship', 3, 'BSE', 1, '1st', '2026-12-08 00:35:32'),
(578, 'ENT107', 'Business Mathematics', 3, 'BSE', 1, '1st', '2026-12-08 00:35:32'),
(579, 'ENT108', 'Fundamentals of Management', 3, 'BSE', 1, '1st', '2026-12-08 00:35:32'),
(580, 'ENT109', 'Business Communication', 3, 'BSE', 1, '2nd', '2026-12-08 00:35:32'),
(581, 'ENT110', 'Marketing Principles', 3, 'BSE', 1, '2nd', '2026-12-08 00:35:32'),
(582, 'ENT111', 'Entrepreneurial Mindset', 3, 'BSE', 1, '2nd', '2026-12-08 00:35:32'),
(583, 'ENT206', 'New Venture Creation', 3, 'BSE', 2, '1st', '2026-12-08 00:35:32'),
(584, 'ENT207', 'Small Business Management', 3, 'BSE', 2, '1st', '2026-12-08 00:35:32'),
(585, 'ENT208', 'Financial Management', 3, 'BSE', 2, '1st', '2026-12-08 00:35:32'),
(586, 'ENT209', 'Product Development', 3, 'BSE', 2, '2nd', '2026-12-08 00:35:32'),
(587, 'ENT210', 'Market Research', 3, 'BSE', 2, '2nd', '2026-12-08 00:35:32'),
(588, 'ENT211', 'Business Law and Taxation', 3, 'BSE', 2, '2nd', '2026-12-08 00:35:32'),
(589, 'ENT306', 'Business Planning', 3, 'BSE', 3, '1st', '2026-12-08 00:35:32'),
(590, 'ENT307', 'Innovation Management', 3, 'BSE', 3, '1st', '2026-12-08 00:35:32'),
(591, 'ENT308', 'E-Commerce Entrepreneurship', 3, 'BSE', 3, '1st', '2026-12-08 00:35:32'),
(592, 'ENT309', 'Franchising Management', 3, 'BSE', 3, '2nd', '2026-12-08 00:35:32'),
(593, 'ENT310', 'Strategic Entrepreneurship', 3, 'BSE', 3, '2nd', '2026-12-08 00:35:32'),
(594, 'ENT311', 'Social Entrepreneurship', 3, 'BSE', 3, '2nd', '2026-12-08 00:35:32'),
(595, 'ENT406', 'Venture Capital and Financing', 3, 'BSE', 4, '1st', '2026-12-08 00:35:32'),
(596, 'ENT407', 'Entrepreneurship Research', 3, 'BSE', 4, '1st', '2026-12-08 00:35:32'),
(597, 'ENT408', 'Business Growth Strategies', 3, 'BSE', 4, '1st', '2026-12-08 00:35:32'),
(598, 'ENT409', 'Entrepreneurship Internship', 6, 'BSE', 4, '2nd', '2026-12-08 00:35:32'),
(599, 'ENT410', 'Business Consultancy', 3, 'BSE', 4, '2nd', '2026-12-08 00:35:32'),
(600, 'ENT411', 'Entrepreneurship Elective', 3, 'BSE', 4, '2nd', '2026-12-08 00:35:32'),
(601, 'MKT106', 'Principles of Marketing', 3, 'BSMM', 1, '1st', '2026-12-08 00:35:32'),
(602, 'MKT107', 'Introduction to Marketing Management', 3, 'BSMM', 1, '1st', '2026-12-08 00:35:32'),
(603, 'MKT108', 'Business Mathematics', 3, 'BSMM', 1, '1st', '2026-12-08 00:35:32'),
(604, 'MKT109', 'Consumer Behavior', 3, 'BSMM', 1, '2nd', '2026-12-08 00:35:32'),
(605, 'MKT110', 'Marketing Communication', 3, 'BSMM', 1, '2nd', '2026-12-08 00:35:32'),
(606, 'MKT111', 'Fundamentals of Management', 3, 'BSMM', 1, '2nd', '2026-12-08 00:35:32'),
(607, 'MKT206', 'Marketing Research', 3, 'BSMM', 2, '1st', '2026-12-08 00:35:32'),
(608, 'MKT207', 'Digital Marketing', 3, 'BSMM', 2, '1st', '2026-12-08 00:35:32'),
(609, 'MKT208', 'Retail Management', 3, 'BSMM', 2, '1st', '2026-12-08 00:35:32'),
(610, 'MKT209', 'Brand Management', 3, 'BSMM', 2, '2nd', '2026-12-08 00:35:32'),
(611, 'MKT210', 'Sales Management', 3, 'BSMM', 2, '2nd', '2026-12-08 00:35:32'),
(612, 'MKT211', 'Advertising Principles', 3, 'BSMM', 2, '2nd', '2026-12-08 00:35:32'),
(613, 'MKT306', 'Integrated Marketing Communications', 3, 'BSMM', 3, '1st', '2026-12-08 00:35:32'),
(614, 'MKT307', 'Strategic Marketing', 3, 'BSMM', 3, '1st', '2026-12-08 00:35:32'),
(615, 'MKT308', 'International Marketing', 3, 'BSMM', 3, '1st', '2026-12-08 00:35:32'),
(616, 'MKT309', 'Services Marketing', 3, 'BSMM', 3, '2nd', '2026-12-08 00:35:32'),
(617, 'MKT310', 'Marketing Analytics', 3, 'BSMM', 3, '2nd', '2026-12-08 00:35:32'),
(618, 'MKT311', 'Product and Pricing Strategy', 3, 'BSMM', 3, '2nd', '2026-12-08 00:35:32'),
(619, 'MKT406', 'Marketing Strategy Seminar', 3, 'BSMM', 4, '1st', '2026-12-08 00:35:32'),
(620, 'MKT407', 'Marketing Research Project', 3, 'BSMM', 4, '1st', '2026-12-08 00:35:32'),
(621, 'MKT408', 'Marketing Elective 1', 3, 'BSMM', 4, '1st', '2026-12-08 00:35:32'),
(622, 'MKT409', 'Marketing Internship', 6, 'BSMM', 4, '2nd', '2026-12-08 00:35:32'),
(623, 'MKT410', 'Digital Campaign Management', 3, 'BSMM', 4, '2nd', '2026-12-08 00:35:32'),
(624, 'MKT411', 'Marketing Elective 2', 3, 'BSMM', 4, '2nd', '2026-12-08 00:35:32'),
(656, 'EDU106', 'Child and Adolescent Development', 3, 'BEED', 1, '1st', '2026-12-08 00:37:04'),
(657, 'EDU107', 'Principles of Teaching', 3, 'BEED', 1, '1st', '2026-12-08 00:37:04'),
(658, 'EDU108', 'Foundations of Education', 3, 'BEED', 1, '1st', '2026-12-08 00:37:04'),
(659, 'EDU109', 'The Teaching Profession', 3, 'BEED', 1, '2nd', '2026-12-08 00:37:04'),
(660, 'EDU110', 'Facilitating Learner-Centered Teaching', 3, 'BEED', 1, '2nd', '2026-12-08 00:37:04'),
(661, 'EDU111', 'Assessment of Student Learning 1', 3, 'BEED', 1, '2nd', '2026-12-08 00:37:04');
INSERT INTO `subjects` (`subject_id`, `subject_code`, `subject_name`, `units`, `program`, `year_level`, `semester`, `created_at`) VALUES
(662, 'EDU206', 'Teaching Mathematics in Elementary', 3, 'BEED', 2, '1st', '2026-12-08 00:37:04'),
(663, 'EDU207', 'Teaching Science in Elementary', 3, 'BEED', 2, '1st', '2026-12-08 00:37:04'),
(664, 'EDU208', 'Teaching English in Elementary', 3, 'BEED', 2, '1st', '2026-12-08 00:37:04'),
(665, 'EDU209', 'Teaching Filipino in Elementary', 3, 'BEED', 2, '2nd', '2026-12-08 00:37:04'),
(666, 'EDU210', 'Teaching Social Studies', 3, 'BEED', 2, '2nd', '2026-12-08 00:37:04'),
(667, 'EDU211', 'Assessment of Student Learning 2', 3, 'BEED', 2, '2nd', '2026-12-08 00:37:04'),
(668, 'EDU306', 'Technology for Teaching and Learning', 3, 'BEED', 3, '1st', '2026-12-08 00:37:04'),
(669, 'EDU307', 'Inclusive Education', 3, 'BEED', 3, '1st', '2026-12-08 00:37:04'),
(670, 'EDU308', 'Curriculum Development', 3, 'BEED', 3, '1st', '2026-12-08 00:37:04'),
(671, 'EDU309', 'Teaching Arts and Physical Education', 3, 'BEED', 3, '2nd', '2026-12-08 00:37:04'),
(672, 'EDU310', 'Classroom Management', 3, 'BEED', 3, '2nd', '2026-12-08 00:37:04'),
(673, 'EDU311', 'Research in Education', 3, 'BEED', 3, '2nd', '2026-12-08 00:37:04'),
(674, 'EDU406', 'Practice Teaching 1', 3, 'BEED', 4, '1st', '2026-12-08 00:37:04'),
(675, 'EDU407', 'Field Study 1', 3, 'BEED', 4, '1st', '2026-12-08 00:37:04'),
(676, 'EDU408', 'Elementary Education Elective 1', 3, 'BEED', 4, '1st', '2026-12-08 00:37:04'),
(677, 'EDU409', 'Practice Teaching 2', 6, 'BEED', 4, '2nd', '2026-12-08 00:37:04'),
(678, 'EDU410', 'Field Study 2', 3, 'BEED', 4, '2nd', '2026-12-08 00:37:04'),
(679, 'EDU411', 'Elementary Education Elective 2', 3, 'BEED', 4, '2nd', '2026-12-08 00:37:04'),
(680, 'SED106', 'Child and Adolescent Development', 3, 'BSED', 1, '1st', '2026-12-08 00:37:04'),
(681, 'SED107', 'Principles of Teaching', 3, 'BSED', 1, '1st', '2026-12-08 00:37:04'),
(682, 'SED108', 'Foundations of Education', 3, 'BSED', 1, '1st', '2026-12-08 00:37:04'),
(683, 'SED109', 'The Teaching Profession', 3, 'BSED', 1, '2nd', '2026-12-08 00:37:04'),
(684, 'SED110', 'Facilitating Learner-Centered Teaching', 3, 'BSED', 1, '2nd', '2026-12-08 00:37:04'),
(685, 'SED111', 'Assessment of Student Learning 1', 3, 'BSED', 1, '2nd', '2026-12-08 00:37:04'),
(686, 'SED206', 'Teaching Strategies and Methods', 3, 'BSED', 2, '1st', '2026-12-08 00:37:04'),
(687, 'SED207', 'Assessment of Student Learning 2', 3, 'BSED', 2, '1st', '2026-12-08 00:37:04'),
(688, 'SED208', 'Educational Technology', 3, 'BSED', 2, '1st', '2026-12-08 00:37:04'),
(689, 'SED209', 'Curriculum Development', 3, 'BSED', 2, '2nd', '2026-12-08 00:37:04'),
(690, 'SED210', 'Classroom Management', 3, 'BSED', 2, '2nd', '2026-12-08 00:37:04'),
(691, 'SED211', 'Inclusive Education', 3, 'BSED', 2, '2nd', '2026-12-08 00:37:04'),
(692, 'SED306', 'Research in Education', 3, 'BSED', 3, '1st', '2026-12-08 00:37:04'),
(693, 'SED307', 'Teaching Strategies in Major Field', 3, 'BSED', 3, '1st', '2026-12-08 00:37:04'),
(694, 'SED308', 'Measurement and Evaluation', 3, 'BSED', 3, '1st', '2026-12-08 00:37:04'),
(695, 'SED309', 'Educational Leadership', 3, 'BSED', 3, '2nd', '2026-12-08 00:37:04'),
(696, 'SED310', 'Guidance and Counseling', 3, 'BSED', 3, '2nd', '2026-12-08 00:37:04'),
(697, 'SED311', 'Instructional Materials Development', 3, 'BSED', 3, '2nd', '2026-12-08 00:37:04'),
(698, 'SED406', 'Field Study 1', 3, 'BSED', 4, '1st', '2026-12-08 00:37:04'),
(699, 'SED407', 'Practice Teaching 1', 3, 'BSED', 4, '1st', '2026-12-08 00:37:04'),
(700, 'SED408', 'Secondary Education Elective 1', 3, 'BSED', 4, '1st', '2026-12-08 00:37:04'),
(701, 'SED409', 'Field Study 2', 3, 'BSED', 4, '2nd', '2026-12-08 00:37:04'),
(702, 'SED410', 'Practice Teaching 2', 6, 'BSED', 4, '2nd', '2026-12-08 00:37:04'),
(703, 'SED411', 'Secondary Education Elective 2', 3, 'BSED', 4, '2nd', '2026-12-08 00:37:04'),
(719, 'HM106', 'Introduction to Hospitality Management', 3, 'BSHM', 1, '1st', '2026-12-08 00:38:28'),
(720, 'HM107', 'Food and Beverage Service 1', 3, 'BSHM', 1, '1st', '2026-12-08 00:38:28'),
(721, 'HM108', 'Front Office Operations', 3, 'BSHM', 1, '1st', '2026-12-08 00:38:28'),
(722, 'HM109', 'Housekeeping Operations', 3, 'BSHM', 1, '2nd', '2026-12-08 00:38:28'),
(723, 'HM110', 'Food Safety and Sanitation', 3, 'BSHM', 1, '2nd', '2026-12-08 00:38:28'),
(724, 'HM111', 'Hospitality Accounting', 3, 'BSHM', 1, '2nd', '2026-12-08 00:38:28'),
(725, 'HM206', 'Food and Beverage Service 2', 3, 'BSHM', 2, '1st', '2026-12-08 00:38:28'),
(726, 'HM207', 'Culinary Fundamentals', 3, 'BSHM', 2, '1st', '2026-12-08 00:38:28'),
(727, 'HM208', 'Hotel Operations Management', 3, 'BSHM', 2, '1st', '2026-12-08 00:38:28'),
(728, 'HM209', 'Hospitality Marketing', 3, 'BSHM', 2, '2nd', '2026-12-08 00:38:28'),
(729, 'HM210', 'Events Management', 3, 'BSHM', 2, '2nd', '2026-12-08 00:38:28'),
(730, 'HM211', 'Hospitality Human Resource Management', 3, 'BSHM', 2, '2nd', '2026-12-08 00:38:28'),
(731, 'HM306', 'Resort and Club Management', 3, 'BSHM', 3, '1st', '2026-12-08 00:38:28'),
(732, 'HM307', 'Revenue Management', 3, 'BSHM', 3, '1st', '2026-12-08 00:38:28'),
(733, 'HM308', 'Hospitality Law', 3, 'BSHM', 3, '1st', '2026-12-08 00:38:28'),
(734, 'HM309', 'Restaurant Management', 3, 'BSHM', 3, '2nd', '2026-12-08 00:38:28'),
(735, 'HM310', 'Quality Service Management', 3, 'BSHM', 3, '2nd', '2026-12-08 00:38:28'),
(736, 'HM311', 'Hospitality Research Methods', 3, 'BSHM', 3, '2nd', '2026-12-08 00:38:28'),
(737, 'HM406', 'Hospitality Strategic Management', 3, 'BSHM', 4, '1st', '2026-12-08 00:38:28'),
(738, 'HM407', 'Hospitality Entrepreneurship', 3, 'BSHM', 4, '1st', '2026-12-08 00:38:28'),
(739, 'HM408', 'Hospitality Elective 1', 3, 'BSHM', 4, '1st', '2026-12-08 00:38:28'),
(740, 'HM409', 'Hospitality Internship 1', 6, 'BSHM', 4, '2nd', '2026-12-08 00:38:28'),
(741, 'HM410', 'Hospitality Internship 2', 6, 'BSHM', 4, '2nd', '2026-12-08 00:38:28'),
(742, 'HM411', 'Hospitality Elective 2', 3, 'BSHM', 4, '2nd', '2026-12-08 00:38:28'),
(743, 'TM106', 'Introduction to Tourism Management', 3, 'BSTM', 1, '1st', '2026-12-08 00:38:28'),
(744, 'TM107', 'Tourism Principles and Practices', 3, 'BSTM', 1, '1st', '2026-12-08 00:38:28'),
(745, 'TM108', 'Geography of Tourism', 3, 'BSTM', 1, '1st', '2026-12-08 00:38:28'),
(746, 'TM109', 'Tour Guiding Fundamentals', 3, 'BSTM', 1, '2nd', '2026-12-08 00:38:28'),
(747, 'TM110', 'Travel Agency Operations', 3, 'BSTM', 1, '2nd', '2026-12-08 00:38:28'),
(748, 'TM111', 'Tourism and Hospitality Marketing', 3, 'BSTM', 1, '2nd', '2026-12-08 00:38:28'),
(749, 'TM206', 'Tourism Planning and Development', 3, 'BSTM', 2, '1st', '2026-12-08 00:38:28'),
(750, 'TM207', 'Airline Operations', 3, 'BSTM', 2, '1st', '2026-12-08 00:38:28'),
(751, 'TM208', 'Tourism Transportation', 3, 'BSTM', 2, '1st', '2026-12-08 00:38:28'),
(752, 'TM209', 'Ecotourism and Sustainable Tourism', 3, 'BSTM', 2, '2nd', '2026-12-08 00:38:28'),
(753, 'TM210', 'Events Management', 3, 'BSTM', 2, '2nd', '2026-12-08 00:38:28'),
(754, 'TM211', 'Tourism Laws and Regulations', 3, 'BSTM', 2, '2nd', '2026-12-08 00:38:28'),
(755, 'TM306', 'International Tourism', 3, 'BSTM', 3, '1st', '2026-12-08 00:38:28'),
(756, 'TM307', 'Tourism Research Methods', 3, 'BSTM', 3, '1st', '2026-12-08 00:38:28'),
(757, 'TM308', 'Destination Management', 3, 'BSTM', 3, '1st', '2026-12-08 00:38:28'),
(758, 'TM309', 'Tourism Entrepreneurship', 3, 'BSTM', 3, '2nd', '2026-12-08 00:38:28'),
(759, 'TM310', 'Cruise and Resort Tourism', 3, 'BSTM', 3, '2nd', '2026-12-08 00:38:28'),
(760, 'TM311', 'Tourism Policy and Planning', 3, 'BSTM', 3, '2nd', '2026-12-08 00:38:28'),
(761, 'TM406', 'Tourism Strategic Management', 3, 'BSTM', 4, '1st', '2026-12-08 00:38:28'),
(762, 'TM407', 'Tourism Project Development', 3, 'BSTM', 4, '1st', '2026-12-08 00:38:28'),
(763, 'TM408', 'Tourism Elective 1', 3, 'BSTM', 4, '1st', '2026-12-08 00:38:28'),
(764, 'TM409', 'Tourism Internship 1', 6, 'BSTM', 4, '2nd', '2026-12-08 00:38:28'),
(765, 'TM410', 'Tourism Internship 2', 6, 'BSTM', 4, '2nd', '2026-12-08 00:38:28'),
(766, 'TM411', 'Tourism Elective 2', 3, 'BSTM', 4, '2nd', '2026-12-08 00:38:28'),
(782, 'COM106', 'Introduction to Communication', 3, 'BACOMM', 1, '1st', '2026-12-08 00:40:10'),
(783, 'COM107', 'Communication Theory', 3, 'BACOMM', 1, '1st', '2026-12-08 00:40:10'),
(784, 'COM108', 'Introduction to Journalism', 3, 'BACOMM', 1, '1st', '2026-12-08 00:40:10'),
(785, 'COM109', 'Public Speaking', 3, 'BACOMM', 1, '2nd', '2026-12-08 00:40:10'),
(786, 'COM110', 'Media and Society', 3, 'BACOMM', 1, '2nd', '2026-12-08 00:40:10'),
(787, 'COM111', 'Writing for Communication', 3, 'BACOMM', 1, '2nd', '2026-12-08 00:40:10'),
(788, 'COM206', 'News Writing and Reporting', 3, 'BACOMM', 2, '1st', '2026-12-08 00:40:10'),
(789, 'COM207', 'Broadcast Communication', 3, 'BACOMM', 2, '1st', '2026-12-08 00:40:10'),
(790, 'COM208', 'Digital Media Production', 3, 'BACOMM', 2, '1st', '2026-12-08 00:40:10'),
(791, 'COM209', 'Development Communication', 3, 'BACOMM', 2, '2nd', '2026-12-08 00:40:10'),
(792, 'COM210', 'Communication Research 1', 3, 'BACOMM', 2, '2nd', '2026-12-08 00:40:10'),
(793, 'COM211', 'Advertising and Public Relations', 3, 'BACOMM', 2, '2nd', '2026-12-08 00:40:10'),
(794, 'COM306', 'Media Ethics and Laws', 3, 'BACOMM', 3, '1st', '2026-12-08 00:40:10'),
(795, 'COM307', 'Feature Writing', 3, 'BACOMM', 3, '1st', '2026-12-08 00:40:10'),
(796, 'COM308', 'Multimedia Communication', 3, 'BACOMM', 3, '1st', '2026-12-08 00:40:10'),
(797, 'COM309', 'Organizational Communication', 3, 'BACOMM', 3, '2nd', '2026-12-08 00:40:10'),
(798, 'COM310', 'Communication Research 2', 3, 'BACOMM', 3, '2nd', '2026-12-08 00:40:10'),
(799, 'COM311', 'Strategic Communication', 3, 'BACOMM', 3, '2nd', '2026-12-08 00:40:10'),
(800, 'COM406', 'Communication Campaign Planning', 3, 'BACOMM', 4, '1st', '2026-12-08 00:40:10'),
(801, 'COM407', 'Media Management', 3, 'BACOMM', 4, '1st', '2026-12-08 00:40:10'),
(802, 'COM408', 'Communication Elective 1', 3, 'BACOMM', 4, '1st', '2026-12-08 00:40:10'),
(803, 'COM409', 'Communication Internship 1', 6, 'BACOMM', 4, '2nd', '2026-12-08 00:40:10'),
(804, 'COM410', 'Communication Internship 2', 6, 'BACOMM', 4, '2nd', '2026-12-08 00:40:10'),
(805, 'COM411', 'Communication Elective 2', 3, 'BACOMM', 4, '2nd', '2026-12-08 00:40:10'),
(806, 'POL106', 'Introduction to Political Science', 3, 'BAPOLSCI', 1, '1st', '2026-12-08 00:40:10'),
(807, 'POL107', 'Philippine Government and Politics', 3, 'BAPOLSCI', 1, '1st', '2026-12-08 00:40:10'),
(808, 'POL108', 'Political Theory', 3, 'BAPOLSCI', 1, '1st', '2026-12-08 00:40:10'),
(809, 'POL109', 'Comparative Politics', 3, 'BAPOLSCI', 1, '2nd', '2026-12-08 00:40:10'),
(810, 'POL110', 'Introduction to Public Administration', 3, 'BAPOLSCI', 1, '2nd', '2026-12-08 00:40:10'),
(811, 'POL111', 'Philippine Constitution', 3, 'BAPOLSCI', 1, '2nd', '2026-12-08 00:40:10'),
(812, 'POL206', 'International Relations', 3, 'BAPOLSCI', 2, '1st', '2026-12-08 00:40:10'),
(813, 'POL207', 'Political Ideologies', 3, 'BAPOLSCI', 2, '1st', '2026-12-08 00:40:10'),
(814, 'POL208', 'Local Government Administration', 3, 'BAPOLSCI', 2, '1st', '2026-12-08 00:40:10'),
(815, 'POL209', 'Public Policy Analysis', 3, 'BAPOLSCI', 2, '2nd', '2026-12-08 00:40:10'),
(816, 'POL210', 'Political Research Methods', 3, 'BAPOLSCI', 2, '2nd', '2026-12-08 00:40:10'),
(817, 'POL211', 'Political Sociology', 3, 'BAPOLSCI', 2, '2nd', '2026-12-08 00:40:10'),
(818, 'POL306', 'Political Economy', 3, 'BAPOLSCI', 3, '1st', '2026-12-08 00:40:10'),
(819, 'POL307', 'International Organizations', 3, 'BAPOLSCI', 3, '1st', '2026-12-08 00:40:10'),
(820, 'POL308', 'Human Rights and Democracy', 3, 'BAPOLSCI', 3, '1st', '2026-12-08 00:40:10'),
(821, 'POL309', 'Philippine Foreign Relations', 3, 'BAPOLSCI', 3, '2nd', '2026-12-08 00:40:10'),
(822, 'POL310', 'Governance and Development', 3, 'BAPOLSCI', 3, '2nd', '2026-12-08 00:40:10'),
(823, 'POL311', 'Conflict and Peace Studies', 3, 'BAPOLSCI', 3, '2nd', '2026-12-08 00:40:10'),
(824, 'POL406', 'Advanced Political Analysis', 3, 'BAPOLSCI', 4, '1st', '2026-12-08 00:40:10'),
(825, 'POL407', 'Political Science Research 1', 3, 'BAPOLSCI', 4, '1st', '2026-12-08 00:40:10'),
(826, 'POL408', 'Political Science Elective 1', 3, 'BAPOLSCI', 4, '1st', '2026-12-08 00:40:10'),
(827, 'POL409', 'Political Science Research 2', 3, 'BAPOLSCI', 4, '2nd', '2026-12-08 00:40:10'),
(828, 'POL410', 'Public Policy Internship', 6, 'BAPOLSCI', 4, '2nd', '2026-12-08 00:40:10'),
(829, 'POL411', 'Political Science Elective 2', 3, 'BAPOLSCI', 4, '2nd', '2026-12-08 00:40:10'),
(830, 'MATH106', 'College Algebra', 3, 'BSMATH', 1, '1st', '2026-12-08 00:40:10'),
(831, 'MATH107', 'Trigonometry', 3, 'BSMATH', 1, '1st', '2026-12-08 00:40:10'),
(832, 'MATH108', 'Analytic Geometry', 3, 'BSMATH', 1, '1st', '2026-12-08 00:40:10'),
(833, 'MATH109', 'Calculus 1', 3, 'BSMATH', 1, '2nd', '2026-12-08 00:40:10'),
(834, 'MATH110', 'Introduction to Mathematical Proofs', 3, 'BSMATH', 1, '2nd', '2026-12-08 00:40:10'),
(835, 'MATH111', 'Linear Algebra 1', 3, 'BSMATH', 1, '2nd', '2026-12-08 00:40:10'),
(836, 'MATH206', 'Calculus 2', 3, 'BSMATH', 2, '1st', '2026-12-08 00:40:10'),
(837, 'MATH207', 'Differential Equations', 3, 'BSMATH', 2, '1st', '2026-12-08 00:40:10'),
(838, 'MATH208', 'Abstract Algebra 1', 3, 'BSMATH', 2, '1st', '2026-12-08 00:40:10'),
(839, 'MATH209', 'Real Analysis 1', 3, 'BSMATH', 2, '2nd', '2026-12-08 00:40:10'),
(840, 'MATH210', 'Probability and Statistics', 3, 'BSMATH', 2, '2nd', '2026-12-08 00:40:10'),
(841, 'MATH211', 'Number Theory', 3, 'BSMATH', 2, '2nd', '2026-12-08 00:40:10'),
(842, 'MATH306', 'Complex Analysis', 3, 'BSMATH', 3, '1st', '2026-12-08 00:40:10'),
(843, 'MATH307', 'Numerical Analysis', 3, 'BSMATH', 3, '1st', '2026-12-08 00:40:10'),
(844, 'MATH308', 'Abstract Algebra 2', 3, 'BSMATH', 3, '1st', '2026-12-08 00:40:10'),
(845, 'MATH309', 'Topology', 3, 'BSMATH', 3, '2nd', '2026-12-08 00:40:10'),
(846, 'MATH310', 'Mathematical Modeling', 3, 'BSMATH', 3, '2nd', '2026-12-08 00:40:10'),
(847, 'MATH311', 'Operations Research', 3, 'BSMATH', 3, '2nd', '2026-12-08 00:40:10'),
(848, 'MATH406', 'Real Analysis 2', 3, 'BSMATH', 4, '1st', '2026-12-08 00:40:10'),
(849, 'MATH407', 'Mathematical Research 1', 3, 'BSMATH', 4, '1st', '2026-12-08 00:40:10'),
(850, 'MATH408', 'Mathematics Elective 1', 3, 'BSMATH', 4, '1st', '2026-12-08 00:40:10'),
(851, 'MATH409', 'Mathematical Research 2', 3, 'BSMATH', 4, '2nd', '2026-12-08 00:40:10'),
(852, 'MATH410', 'Applied Mathematics', 3, 'BSMATH', 4, '2nd', '2026-12-08 00:40:10'),
(853, 'MATH411', 'Mathematics Elective 2', 3, 'BSMATH', 4, '2nd', '2026-12-08 00:40:10');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `status` enum('active','disabled') NOT NULL DEFAULT 'active',
  `email_verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password_hash`, `google_id`, `role`, `status`, `email_verified_at`, `created_at`) VALUES
(1, 'Ruth Loren Luneta', 'lunetaruthloren5@gmail.com', '$2y$10$0oL.R2LfW/jKVpp9IgvUBuUpUJTNZyzkesfV7GlEXDg4q7/hMnW3e', NULL, 'admin', 'active', '2026-12-08 12:54:35', '2026-12-08 04:54:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `unique_student_term` (`student_id`,`academic_year`,`semester`);

--
-- Indexes for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_enrollment_subject` (`enrollment_id`,`subject_id`),
  ADD KEY `fk_es_subject` (`subject_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`program_id`),
  ADD UNIQUE KEY `program_code` (`program_code`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_id` (`google_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `enrollment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=854;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `fk_enrollment_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON UPDATE CASCADE;

--
-- Constraints for table `enrollment_subjects`
--
ALTER TABLE `enrollment_subjects`
  ADD CONSTRAINT `fk_es_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`enrollment_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_es_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
