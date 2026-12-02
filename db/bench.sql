-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 03 Oca 2024, 17:51:56
-- Sunucu sürümü: 8.0.31
-- PHP Sürümü: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `bench`
--

DELIMITER $$
--
-- Yordamlar
--
DROP PROCEDURE IF EXISTS `aylara_gore_rezervasyon_sayisi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `aylara_gore_rezervasyon_sayisi` ()   SELECT 
  CONCAT(
    CASE 
      WHEN MONTH(reservations.date) = 1 THEN 'Ocak'
      WHEN MONTH(reservations.date) = 2 THEN 'Şubat'
      WHEN MONTH(reservations.date) = 3 THEN 'Mart'
      WHEN MONTH(reservations.date) = 4 THEN 'Nisan'
      WHEN MONTH(reservations.date) = 5 THEN 'Mayıs'
      WHEN MONTH(reservations.date) = 6 THEN 'Haziran'
      WHEN MONTH(reservations.date) = 7 THEN 'Temmuz'
      WHEN MONTH(reservations.date) = 8 THEN 'Ağustos'
      WHEN MONTH(reservations.date) = 9 THEN 'Eylül'
      WHEN MONTH(reservations.date) = 10 THEN 'Ekim'
      WHEN MONTH(reservations.date) = 11 THEN 'Kasım'
      WHEN MONTH(reservations.date) = 12 THEN 'Aralık'
    END,
    ' ',
    YEAR(reservations.date)
  ) AS ay_yil,
  COUNT(*) AS rez_sayisi 
FROM reservations 
GROUP BY YEAR(reservations.date), MONTH(reservations.date)
ORDER BY YEAR(reservations.date), MONTH(reservations.date)$$

DROP PROCEDURE IF EXISTS `aylara_gore_user_sayisi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `aylara_gore_user_sayisi` ()   SELECT 
  CONCAT(
    CASE 
      WHEN MONTH(users.created_time) = 1 THEN 'Ocak'
      WHEN MONTH(users.created_time) = 2 THEN 'Şubat'
      WHEN MONTH(users.created_time) = 3 THEN 'Mart'
      WHEN MONTH(users.created_time) = 4 THEN 'Nisan'
      WHEN MONTH(users.created_time) = 5 THEN 'Mayıs'
      WHEN MONTH(users.created_time) = 6 THEN 'Haziran'
      WHEN MONTH(users.created_time) = 7 THEN 'Temmuz'
      WHEN MONTH(users.created_time) = 8 THEN 'Ağustos'
      WHEN MONTH(users.created_time) = 9 THEN 'Eylül'
      WHEN MONTH(users.created_time) = 10 THEN 'Ekim'
      WHEN MONTH(users.created_time) = 11 THEN 'Kasım'
      WHEN MONTH(users.created_time) = 12 THEN 'Aralık'
    END,
    ' ',
    YEAR(users.created_time)
  ) AS ay_yil,
  COUNT(*) AS user_sayisi 
FROM users 
GROUP BY YEAR(users.created_time), MONTH(users.created_time)
ORDER BY YEAR(users.created_time), MONTH(users.created_time)$$

DROP PROCEDURE IF EXISTS `aylara_ve_sahalara_gore_rez_sayisi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `aylara_ve_sahalara_gore_rez_sayisi` ()   SELECT 
  CONCAT(
    CASE 
      WHEN MONTH(reservations.date) = 1 THEN 'Ocak'
      WHEN MONTH(reservations.date) = 2 THEN 'Şubat'
      WHEN MONTH(reservations.date) = 3 THEN 'Mart'
      WHEN MONTH(reservations.date) = 4 THEN 'Nisan'
      WHEN MONTH(reservations.date) = 5 THEN 'Mayıs'
      WHEN MONTH(reservations.date) = 6 THEN 'Haziran'
      WHEN MONTH(reservations.date) = 7 THEN 'Temmuz'
      WHEN MONTH(reservations.date) = 8 THEN 'Ağustos'
      WHEN MONTH(reservations.date) = 9 THEN 'Eylül'
      WHEN MONTH(reservations.date) = 10 THEN 'Ekim'
      WHEN MONTH(reservations.date) = 11 THEN 'Kasım'
      WHEN MONTH(reservations.date) = 12 THEN 'Aralık'
    END,
    ' ',
    YEAR(reservations.date)
  ) AS ay_yil,
  COUNT(CASE WHEN field_id = 1 THEN 1 ELSE NULL END) AS BUCA_1,
  COUNT(CASE WHEN field_id = 2 THEN 1 ELSE NULL END) AS BUCA_2,
  COUNT(CASE WHEN field_id = 3 THEN 1 ELSE NULL END) AS BORNOVA_3,
  COUNT(CASE WHEN field_id = 4 THEN 1 ELSE NULL END) AS BALÇOVA_4,

FROM reservations 
GROUP BY YEAR(reservations.date), MONTH(reservations.date)
ORDER BY COUNT(*) DESC$$

DROP PROCEDURE IF EXISTS `dashboard_sayi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `dashboard_sayi` ()   SELECT
  (SELECT COUNT(id) FROM users) AS user_count,
  (SELECT COUNT(id) FROM reservations) AS reservation_count,
  (SELECT COUNT(id) FROM fields) AS field_count$$

DROP PROCEDURE IF EXISTS `gunlere_gore_rezervasyon_sayisi`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `gunlere_gore_rezervasyon_sayisi` ()   SELECT 
  CONCAT(
    CASE 
      WHEN DAYOFWEEK(reservations.date) = 2 THEN 'Pazartesi'
      WHEN DAYOFWEEK(reservations.date) = 3 THEN 'Salı'
      WHEN DAYOFWEEK(reservations.date) = 4 THEN 'Çarşamba'
      WHEN DAYOFWEEK(reservations.date) = 5 THEN 'Perşembe'
      WHEN DAYOFWEEK(reservations.date) = 6 THEN 'Cuma'
      WHEN DAYOFWEEK(reservations.date) = 7 THEN 'Cumartesi'
      WHEN DAYOFWEEK(reservations.date) = 1 THEN 'Pazar'
    END,
    ' '
  ) AS gun,
  COUNT(*) AS rez_sayisi 
FROM reservations 
GROUP BY DAYOFWEEK(reservations.date)
ORDER BY CASE WHEN DAYOFWEEK(reservations.date) >= 2 THEN DAYOFWEEK(reservations.date) - 1 ELSE 6 END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `fields`
--

DROP TABLE IF EXISTS `fields`;
CREATE TABLE IF NOT EXISTS `fields` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `price` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `fields`
--

INSERT INTO `fields` (`id`, `name`, `price`) VALUES
(1, 'BUCA 1 NOLU SAHA', 1820),
(2, 'BUCA 2 NOLU SAHA', 1820)
(3, 'BORNOVA 3 NOLU SAHA', 1820)
(4, 'BALÇOVA 4 NOLU SAHA', 1820);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `reservations`
--

DROP TABLE IF EXISTS `reservations`;
CREATE TABLE IF NOT EXISTS `reservations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `time_id` int NOT NULL,
  `field_id` int NOT NULL,
  `date` date NOT NULL,
  `status` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `field_id` (`field_id`),
  KEY `reservations_ibfk_3` (`time_id`)
) ENGINE=InnoDB AUTO_INCREMENT=317 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `time_id`, `field_id`, `date`, `status`) VALUES
(86, 1, 3, 1, '2023-08-12', 1),
(87, 1, 2, 1, '2023-08-08', 1),
(89, 12, 7, 1, '2023-09-03', 1),
(90, 12, 3, 1, '2023-07-22', 1),
(91, 12, 5, 1, '2023-07-09', 1),
(92, 12, 6, 1, '2023-09-09', 1),
(93, 13, 5, 1, '2023-08-19', 1),
(94, 13, 5, 1, '2023-08-05', 1),
(95, 13, 8, 1, '2023-07-28', 1),
(96, 13, 2, 1, '2023-08-03', 1),
(97, 13, 7, 1, '2023-09-22', 1),
(98, 13, 6, 1, '2023-08-11', 1),
(99, 13, 2, 1, '2023-08-21', 1),
(100, 13, 2, 1, '2023-08-07', 1),
(107, 15, 1, 1, '2023-08-26', 1),
(108, 15, 7, 1, '2023-09-15', 1),
(109, 15, 8, 1, '2023-07-31', 1),
(111, 16, 7, 1, '2023-09-17', 1),
(112, 16, 4, 1, '2023-09-08', 1),
(113, 16, 4, 1, '2023-07-18', 1),
(114, 16, 6, 1, '2023-09-04', 1),
(115, 16, 7, 1, '2023-09-30', 1),
(116, 17, 1, 1, '2023-09-17', 1),
(117, 17, 5, 1, '2023-07-23', 1),
(118, 17, 8, 1, '2023-08-31', 1),
(119, 17, 8, 1, '2023-08-26', 1),
(120, 17, 1, 1, '2023-07-08', 1),
(121, 18, 1, 1, '2023-08-19', 1),
(122, 18, 7, 1, '2023-08-13', 1),
(123, 18, 3, 1, '2023-09-08', 1),
(124, 18, 5, 1, '2023-08-02', 1),
(125, 18, 7, 1, '2023-08-17', 1),
(126, 18, 7, 1, '2023-08-15', 1),
(127, 19, 3, 1, '2023-09-26', 1),
(128, 19, 4, 1, '2023-07-24', 1),
(129, 19, 8, 1, '2023-08-11', 1),
(130, 19, 1, 1, '2023-08-11', 1),
(131, 19, 5, 1, '2023-09-22', 1),
(132, 20, 5, 1, '2023-07-20', 1),
(133, 20, 2, 1, '2023-07-31', 1),
(134, 20, 7, 1, '2023-09-30', 1),
(135, 20, 6, 1, '2023-09-29', 1),
(136, 21, 4, 1, '2023-09-27', 1),
(137, 21, 7, 1, '2023-09-16', 1),
(138, 21, 7, 1, '2023-08-01', 1),
(139, 21, 4, 1, '2023-07-14', 1),
(140, 22, 1, 1, '2023-09-07', 1),
(141, 22, 2, 1, '2023-07-25', 1),
(142, 22, 7, 1, '2023-07-12', 1),
(143, 22, 4, 1, '2023-09-12', 1),
(144, 23, 3, 1, '2023-08-27', 1),
(145, 23, 1, 1, '2023-09-07', 1),
(146, 23, 1, 1, '2023-09-16', 1),
(147, 24, 4, 1, '2023-09-27', 1),
(148, 24, 6, 1, '2023-07-27', 1),
(149, 24, 4, 1, '2023-08-19', 1),
(150, 24, 2, 1, '2023-09-14', 1),
(151, 25, 4, 1, '2023-08-17', 1),
(152, 25, 6, 1, '2023-07-09', 1),
(153, 25, 5, 1, '2023-09-24', 1),
(154, 25, 8, 1, '2023-08-01', 1),
(155, 25, 1, 1, '2023-09-26', 1),
(156, 25, 3, 1, '2023-09-06', 1),
(157, 26, 6, 1, '2023-09-13', 1),
(158, 26, 6, 1, '2023-09-17', 1),
(159, 26, 3, 1, '2023-09-15', 1),
(160, 27, 4, 1, '2023-08-23', 1),
(161, 27, 7, 1, '2023-08-08', 1),
(162, 27, 1, 1, '2023-08-02', 1),
(163, 27, 8, 1, '2023-08-16', 1),
(164, 28, 6, 1, '2023-08-15', 1),
(165, 28, 8, 1, '2023-09-24', 1),
(166, 28, 3, 1, '2023-07-16', 1),
(168, 28, 3, 1, '2023-09-19', 1),
(169, 29, 6, 1, '2023-07-11', 1),
(170, 29, 2, 1, '2023-09-27', 1),
(171, 29, 2, 1, '2023-08-13', 1),
(172, 29, 5, 1, '2023-08-12', 1),
(173, 29, 4, 1, '2023-09-21', 1),
(174, 30, 6, 1, '2023-07-10', 1),
(175, 30, 1, 1, '2023-09-13', 1),
(176, 30, 2, 1, '2023-09-07', 1),
(177, 30, 8, 1, '2023-07-29', 1),
(178, 12, 2, 1, '2023-07-28', 1),
(179, 1, 5, 1, '2023-12-28', 1),
(180, 59, 7, 1, '2023-09-03', 1),
(181, 16, 5, 2, '2023-10-27', 1),
(182, 27, 2, 1, '2023-11-12', 1),
(183, 57, 1, 1, '2023-11-13', 1),
(184, 48, 1, 1, '2023-10-31', 1),
(185, 23, 7, 1, '2024-01-20', 0),
(186, 56, 6, 2, '2023-11-10', 1),
(187, 36, 8, 2, '2023-09-28', 1),
(188, 32, 2, 2, '2023-11-16', 1),
(189, 25, 6, 2, '2023-11-24', 1),
(190, 49, 1, 2, '2023-09-08', 1),
(191, 24, 7, 1, '2023-10-16', 1),
(192, 34, 2, 2, '2023-10-07', 1),
(193, 55, 4, 1, '2023-08-15', 1),
(194, 47, 5, 2, '2023-12-31', 1),
(195, 59, 4, 2, '2024-01-06', 0),
(196, 25, 7, 1, '2023-09-27', 1),
(197, 25, 5, 2, '2023-09-04', 1),
(198, 51, 5, 2, '2023-12-24', 1),
(199, 49, 2, 2, '2023-12-28', 1),
(200, 26, 1, 1, '2024-01-12', 0),
(201, 22, 4, 1, '2023-09-29', 1),
(202, 38, 8, 2, '2023-11-19', 1),
(203, 27, 7, 1, '2023-11-23', 1),
(204, 29, 8, 2, '2023-09-20', 1),
(205, 43, 5, 2, '2023-10-21', 1),
(206, 41, 7, 1, '2023-11-23', 1),
(207, 31, 2, 2, '2023-12-20', 1),
(208, 19, 4, 2, '2024-01-06', 0),
(209, 48, 2, 2, '2023-11-09', 1),
(210, 50, 3, 2, '2023-10-22', 1),
(211, 39, 5, 1, '2023-10-21', 1),
(212, 13, 8, 2, '2023-12-13', 1),
(213, 32, 8, 1, '2023-11-14', 1),
(214, 12, 4, 1, '2023-09-03', 1),
(215, 31, 5, 2, '2023-11-14', 1),
(216, 17, 8, 1, '2023-11-08', 1),
(217, 25, 1, 2, '2023-09-07', 1),
(218, 45, 1, 2, '2023-11-30', 1),
(219, 32, 2, 2, '2023-09-13', 1),
(220, 44, 6, 2, '2023-09-02', 1),
(221, 42, 7, 1, '2024-01-17', 0),
(222, 32, 4, 2, '2024-01-12', 0),
(223, 43, 5, 2, '2023-08-22', 1),
(224, 17, 4, 2, '2023-10-10', 1),
(225, 40, 7, 1, '2023-11-30', 1),
(226, 57, 6, 2, '2023-08-16', 1),
(228, 46, 8, 2, '2024-01-01', 1),
(229, 55, 8, 1, '2023-09-02', 1),
(230, 12, 5, 1, '2023-12-02', 1),
(231, 58, 7, 1, '2023-09-14', 1),
(232, 43, 5, 1, '2024-01-28', 0),
(233, 32, 1, 1, '2023-11-07', 1),
(234, 31, 5, 1, '2024-01-28', 0),
(235, 45, 6, 1, '2023-11-03', 1),
(236, 22, 5, 1, '2023-12-18', 1),
(237, 52, 8, 2, '2023-09-15', 1),
(238, 16, 7, 2, '2023-09-24', 1),
(239, 31, 2, 2, '2023-08-17', 1),
(240, 28, 5, 2, '2023-08-19', 1),
(241, 12, 8, 1, '2023-10-31', 1),
(243, 36, 7, 2, '2023-09-29', 1),
(244, 16, 5, 2, '2023-11-01', 1),
(245, 33, 7, 2, '2023-10-03', 1),
(246, 59, 8, 2, '2023-10-07', 1),
(247, 52, 2, 1, '2023-11-12', 1),
(248, 33, 5, 2, '2023-11-13', 1),
(249, 47, 8, 2, '2023-08-18', 1),
(250, 35, 3, 2, '2023-12-21', 1),
(251, 16, 1, 1, '2023-10-18', 1),
(252, 56, 4, 1, '2024-01-05', 0),
(253, 57, 4, 1, '2023-12-29', 1),
(254, 35, 8, 1, '2023-08-17', 1),
(255, 46, 4, 2, '2023-12-11', 1),
(256, 39, 6, 2, '2023-09-12', 1),
(257, 12, 5, 2, '2023-12-13', 1),
(258, 40, 7, 1, '2023-09-30', 1),
(260, 34, 2, 2, '2024-01-22', 0),
(261, 41, 1, 2, '2023-11-14', 1),
(262, 32, 4, 1, '2023-08-24', 1),
(264, 52, 8, 1, '2023-12-01', 1),
(265, 28, 6, 1, '2023-09-19', 1),
(266, 48, 1, 2, '2023-12-18', 1),
(267, 52, 7, 2, '2023-10-29', 1),
(268, 55, 1, 2, '2023-12-15', 1),
(269, 56, 4, 1, '2023-09-06', 1),
(270, 57, 2, 1, '2023-11-11', 1),
(271, 29, 6, 2, '2023-11-07', 1),
(272, 58, 2, 1, '2024-01-19', 0),
(273, 30, 1, 1, '2023-12-21', 1),
(274, 39, 4, 2, '2023-11-23', 1),
(275, 38, 8, 2, '2023-10-28', 1),
(276, 50, 5, 2, '2024-01-07', 0),
(277, 49, 3, 2, '2023-08-26', 1),
(278, 37, 3, 1, '2023-09-12', 1),
(279, 53, 6, 2, '2023-12-21', 1),
(280, 55, 2, 1, '2023-08-26', 1),
(281, 16, 2, 2, '2023-08-17', 1),
(282, 60, 7, 1, '2023-08-23', 1),
(283, 13, 8, 2, '2023-11-22', 1),
(284, 56, 7, 1, '2023-08-17', 1),
(285, 59, 7, 1, '2023-12-09', 1),
(286, 33, 2, 1, '2023-09-16', 1),
(287, 15, 7, 2, '2024-01-29', 0),
(288, 58, 6, 2, '2023-10-04', 1),
(297, 25, 4, 1, '2023-12-01', 1),
(298, 60, 2, 1, '2023-11-15', 1),
(300, 1, 2, 1, '2023-12-30', 1),
(301, 1, 2, 1, '2023-12-27', 1),
(302, 1, 1, 1, '2023-12-27', 1),
(303, 12, 2, 1, '2024-01-05', 0),
(305, 15, 7, 1, '2023-12-30', 1),
(306, 15, 3, 1, '2023-12-28', 1),
(308, 1, 1, 1, '2023-12-29', 1),
(310, 1, 6, 1, '2023-12-29', 1),
(312, 63, 7, 1, '2023-12-29', 1),
(313, 1, 4, 1, '2024-01-03', 0);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `times`
--

DROP TABLE IF EXISTS `times`;
CREATE TABLE IF NOT EXISTS `times` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slot` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `times`
--

INSERT INTO `times` (`id`, `slot`) VALUES
(1, '17:00 - 18:00'),
(2, '18:00 - 19:00'),
(3, '19:00 - 20:00'),
(4, '20:00 - 21:00'),
(5, '21:00 - 22:00'),
(6, '22:00 - 23:00'),
(7, '23:00 - 00:00'),
(8, '00:00 - 01:00');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `phone_number` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `isAdmin` tinyint(1) NOT NULL DEFAULT '0',
  `created_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `phone_number`, `password`, `isAdmin`, `created_time`) VALUES
(1, 'demo_admin', 'demo_admin@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 1, '2023-07-01 17:49:48'),
(12, 'demo_user12', 'demo_user12@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-19 09:06:46'),
(13, 'demo_user13', 'demo_user13@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-17 18:46:03'),
(15, 'demo_user15', 'demo_user15@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-15 03:08:11'),
(16, 'demo_user16', 'demo_user16@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-01 18:57:29'),
(17, 'demo_user17', 'demo_user17@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-18 06:16:45'),
(18, 'demo_user18', 'demo_user18@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-29 05:37:27'),
(19, 'demo_user19', 'demo_user19@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-29 09:17:02'),
(20, 'demo_user20', 'demo_user20@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-10 02:51:15'),
(21, 'demo_user21', 'demo_user21@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-14 20:12:51'),
(22, 'demo_user22', 'demo_user22@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-19 10:42:50'),
(23, 'demo_user23', 'demo_user23@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-18 09:49:28'),
(24, 'demo_user24', 'demo_user24@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-09 07:11:09'),
(25, 'demo_user25', 'demo_user25@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-17 23:21:12'),
(26, 'demo_user26', 'demo_user26@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-30 23:12:36'),
(27, 'demo_user27', 'demo_user27@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-15 12:11:42'),
(28, 'demo_user28', 'demo_user28@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-14 15:20:40'),
(29, 'demo_user29', 'demo_user29@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-02 06:20:34'),
(30, 'demo_user30', 'demo_user30@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-09-30 16:46:56'),
(31, 'demo_user31', 'demo_user31@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-23 09:46:52'),
(32, 'demo_user32', 'demo_user32@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-09-01 19:51:55'),
(33, 'demo_user33', 'demo_user33@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-25 07:46:46'),
(34, 'demo_user34', 'demo_user34@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-10 00:36:28'),
(35, 'demo_user35', 'demo_user35@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-20 06:23:39'),
(36, 'demo_user36', 'demo_user36@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-23 03:27:17'),
(37, 'demo_user37', 'demo_user37@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-28 05:11:36'),
(38, 'demo_user38', 'demo_user38@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-08 15:36:09'),
(39, 'demo_user39', 'demo_user39@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-09-25 04:38:15'),
(40, 'demo_user40', 'demo_user40@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-06 17:16:40'),
(41, 'demo_user41', 'demo_user41@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-26 14:40:54'),
(42, 'demo_user42', 'demo_user42@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-10 07:22:14'),
(43, 'demo_user43', 'demo_user43@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-09-09 07:00:47'),
(44, 'demo_user44', 'demo_user44@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-17 12:57:13'),
(45, 'demo_user45', 'demo_user45@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-27 19:43:44'),
(46, 'demo_user46', 'demo_user46@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-19 04:40:54'),
(47, 'demo_user47', 'demo_user47@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-26 16:37:53'),
(48, 'demo_user48', 'demo_user48@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-07 06:54:27'),
(49, 'demo_user49', 'demo_user49@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-25 22:50:55'),
(50, 'demo_user50', 'demo_user50@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-18 04:37:20'),
(51, 'demo_user51', 'demo_user51@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-03 12:21:40'),
(52, 'demo_user52', 'demo_user52@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-31 14:08:37'),
(53, 'demo_user53', 'demo_user53@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-07-25 09:38:06'),
(54, 'demo_user54', 'demo_user54@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-10-25 22:38:31'),
(55, 'demo_user55', 'demo_user55@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-30 02:30:36'),
(56, 'demo_user56', 'demo_user56@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-20 06:49:43'),
(57, 'demo_user57', 'demo_user57@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-02 12:24:34'),
(58, 'demo_user58', 'demo_user58@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-09-21 14:52:04'),
(59, 'demo_user59', 'demo_user59@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-11-07 06:00:32'),
(60, 'demo_user60', 'demo_user60@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-08-08 23:38:43'),
(61, 'demo_user61', 'demo_user61@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-28 01:09:51'),
(62, 'demo_user62', 'demo_user62@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-29 03:50:25'),
(63, 'demo_user63', 'demo_user63@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2023-12-29 04:24:29'),
(65, 'demo_user65', 'demo_user65@example.com', '555 000 00 00', '$2a$10$.hORO2MgO1AFjxd0HP.BFOGNWWN0vDUvTQEPCywEdE4VKByMIEiEK', 0, '2024-01-02 18:44:43');

--
-- Tetikleyiciler `users`
--
DROP TRIGGER IF EXISTS `created_time_trigger`;
DELIMITER $$
CREATE TRIGGER `created_time_trigger` BEFORE INSERT ON `users` FOR EACH ROW SET new.created_time = now()
$$
DELIMITER ;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservations_ibfk_3` FOREIGN KEY (`time_id`) REFERENCES `times` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
