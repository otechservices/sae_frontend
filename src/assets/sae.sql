-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : ven. 04 juil. 2025 à 15:50
-- Version du serveur : 8.2.0
-- Version de PHP : 8.1.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `sae`
--

-- --------------------------------------------------------

--
-- Structure de la table `archived_logs`
--

DROP TABLE IF EXISTS `archived_logs`;
CREATE TABLE IF NOT EXISTS `archived_logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `file_path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE IF NOT EXISTS `documents` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `titre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statut` enum('en_attente','valide','rejete') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fichier_path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash_sha256` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_depot` datetime NOT NULL,
  `valide_par` bigint UNSIGNED DEFAULT NULL,
  `date_validation` datetime DEFAULT NULL,
  `motif_rejet` text COLLATE utf8mb4_unicode_ci,
  `utilisateur_id` bigint UNSIGNED NOT NULL,
  `dossier_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type_emplacement` enum('Chrono','Carton','Armoire','Autre') COLLATE utf8mb4_unicode_ci NOT NULL,
  `emplacement` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `documents_valide_par_foreign` (`valide_par`),
  KEY `documents_utilisateur_id_foreign` (`utilisateur_id`),
  KEY `documents_dossier_id_foreign` (`dossier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `documents`
--

INSERT INTO `documents` (`id`, `titre`, `statut`, `fichier_path`, `hash_sha256`, `date_depot`, `valide_par`, `date_validation`, `motif_rejet`, `utilisateur_id`, `dossier_id`, `deleted_at`, `created_at`, `updated_at`, `type_emplacement`, `emplacement`, `description`) VALUES
(1, 'Ceci est un test', 'en_attente', 'https://fs-ots-bucket.s3.eu-west-3.amazonaws.com/G1G-DOSSIER 1/G1G-DOSSIER 1-1/Gouvernance et contrôle/Administration Générale/am (1).pdf__lILbrrJHhIcetLzkUM30_120927358748.pdf', '2ac770cd7ab2544a5cdefa752c902a6361094e0d3981d35edd21e9d67872ed05', '2025-07-04 12:09:44', NULL, NULL, NULL, 39, 5, NULL, '2025-07-04 11:09:44', '2025-07-04 11:09:44', 'Chrono', '17', 'test');

-- --------------------------------------------------------

--
-- Structure de la table `dossiers`
--

DROP TABLE IF EXISTS `dossiers`;
CREATE TABLE IF NOT EXISTS `dossiers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `regle_conservation_id` bigint UNSIGNED DEFAULT NULL,
  `visibilite` enum('publique','restreinte') COLLATE utf8mb4_unicode_ci NOT NULL,
  `types_autorises` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `emplacement` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sous_serie_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `dossiers_parent_id_foreign` (`parent_id`),
  KEY `dossiers_regle_conservation_id_foreign` (`regle_conservation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `dossiers`
--

INSERT INTO `dossiers` (`id`, `nom`, `parent_id`, `regle_conservation_id`, `visibilite`, `types_autorises`, `created_at`, `updated_at`, `emplacement`, `sous_serie_id`) VALUES
(4, 'G1G-DOSSIER 1', NULL, 1, 'publique', '[\"pdf\"]', '2025-07-03 20:17:30', '2025-07-03 20:17:30', 'G1G-DOSSIER 1/Gouvernance et contrôle/Administration Générale', 1),
(5, 'G1G-DOSSIER 1-1', 4, 1, 'publique', '[\"pdf\"]', '2025-07-03 20:18:24', '2025-07-03 20:18:24', 'G1G-DOSSIER 1/G1G-DOSSIER 1-1/Gouvernance et contrôle/Administration Générale', 1);

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `journal_audits`
--

DROP TABLE IF EXISTS `journal_audits`;
CREATE TABLE IF NOT EXISTS `journal_audits` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `action` enum('consultation','telechargement') COLLATE utf8mb4_unicode_ci NOT NULL,
  `utilisateur_id` bigint UNSIGNED NOT NULL,
  `document_id` bigint UNSIGNED NOT NULL,
  `date_action` datetime NOT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `journal_audits_utilisateur_id_foreign` (`utilisateur_id`),
  KEY `journal_audits_document_id_foreign` (`document_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `logs`
--

DROP TABLE IF EXISTS `logs`;
CREATE TABLE IF NOT EXISTS `logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `action_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `done_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `origin` enum('AUTH','EDITION','ACTIVITE','RAPPORT') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `logs_done_by_foreign` (`done_by`)
) ENGINE=InnoDB AUTO_INCREMENT=178 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `logs`
--

INSERT INTO `logs` (`id`, `action_name`, `description`, `done_by`, `created_at`, `updated_at`, `origin`) VALUES
(1, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:37:26', '2025-07-03 19:37:26', 'AUTH'),
(2, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:37:27', '2025-07-03 19:37:27', 'AUTH'),
(3, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:37:30', '2025-07-03 19:37:30', 'AUTH'),
(4, 'Enregistrement d\'un serie', '{\"code\":\"G\",\"name\":\"Administration G\\u00e9n\\u00e9rale\",\"description\":\"Tout document de ce genre\"}', 39, '2025-07-03 19:38:51', '2025-07-03 19:38:51', 'AUTH'),
(5, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:38:51', '2025-07-03 19:38:51', 'AUTH'),
(6, 'Récupération de la liste des sousSeries', '[]', 39, '2025-07-03 19:38:53', '2025-07-03 19:38:53', 'AUTH'),
(7, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:38:54', '2025-07-03 19:38:54', 'AUTH'),
(8, 'Enregistrement d\'un sousSerie', '{\"code\":\"1G\",\"name\":\"Gouvernance et contr\\u00f4le\",\"description\":\"Codir, Comit\\u00e9 PIP, Inspection-Audit\",\"serie_id\":1}', 39, '2025-07-03 19:39:49', '2025-07-03 19:39:49', 'AUTH'),
(9, 'Récupération de la liste des sousSeries', '[]', 39, '2025-07-03 19:39:50', '2025-07-03 19:39:50', 'AUTH'),
(10, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:40:02', '2025-07-03 19:40:02', 'AUTH'),
(11, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:40:02', '2025-07-03 19:40:02', 'AUTH'),
(12, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:41:56', '2025-07-03 19:41:56', 'AUTH'),
(13, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:41:57', '2025-07-03 19:41:57', 'AUTH'),
(14, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:42:25', '2025-07-03 19:42:25', 'AUTH'),
(15, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:42:26', '2025-07-03 19:42:26', 'AUTH'),
(16, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:42:39', '2025-07-03 19:42:39', 'AUTH'),
(17, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:42:40', '2025-07-03 19:42:40', 'AUTH'),
(18, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:43:15', '2025-07-03 19:43:15', 'AUTH'),
(19, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:43:16', '2025-07-03 19:43:16', 'AUTH'),
(20, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:43:16', '2025-07-03 19:43:16', 'AUTH'),
(21, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:43:49', '2025-07-03 19:43:49', 'AUTH'),
(22, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:43:50', '2025-07-03 19:43:50', 'AUTH'),
(23, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:43:52', '2025-07-03 19:43:52', 'AUTH'),
(24, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:44:15', '2025-07-03 19:44:15', 'AUTH'),
(25, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:44:16', '2025-07-03 19:44:16', 'AUTH'),
(26, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:44:17', '2025-07-03 19:44:17', 'AUTH'),
(27, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:44:50', '2025-07-03 19:44:50', 'AUTH'),
(28, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:44:51', '2025-07-03 19:44:51', 'AUTH'),
(29, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:44:52', '2025-07-03 19:44:52', 'AUTH'),
(30, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:45:38', '2025-07-03 19:45:38', 'AUTH'),
(31, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:45:39', '2025-07-03 19:45:39', 'AUTH'),
(32, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:45:40', '2025-07-03 19:45:40', 'AUTH'),
(33, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:46:02', '2025-07-03 19:46:02', 'AUTH'),
(34, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:46:03', '2025-07-03 19:46:03', 'AUTH'),
(35, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:46:04', '2025-07-03 19:46:04', 'AUTH'),
(36, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:50:11', '2025-07-03 19:50:11', 'AUTH'),
(37, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:50:11', '2025-07-03 19:50:11', 'AUTH'),
(38, 'Récupération de la liste des series', 'SQLSTATE[42S22]: Column not found: 1054 Champ \'dossiers.sous_serie_id\' inconnu dans where clause (Connection: mysql, SQL: select * from `dossiers` where `dossiers`.`sous_serie_id` in (1))', 39, '2025-07-03 19:50:12', '2025-07-03 19:50:12', 'AUTH'),
(39, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:52:53', '2025-07-03 19:52:53', 'AUTH'),
(40, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:53:01', '2025-07-03 19:53:01', 'AUTH'),
(41, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:53:01', '2025-07-03 19:53:01', 'AUTH'),
(42, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:53:02', '2025-07-03 19:53:02', 'AUTH'),
(43, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:53:31', '2025-07-03 19:53:31', 'AUTH'),
(44, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:53:32', '2025-07-03 19:53:32', 'AUTH'),
(45, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:53:32', '2025-07-03 19:53:32', 'AUTH'),
(46, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:54:02', '2025-07-03 19:54:02', 'AUTH'),
(47, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:54:02', '2025-07-03 19:54:02', 'AUTH'),
(48, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:54:03', '2025-07-03 19:54:03', 'AUTH'),
(49, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:55:19', '2025-07-03 19:55:19', 'AUTH'),
(50, 'Enregistrement d\'une règle de conservation', '{\"nom\":\"Pr\\u00e9-archivage administration g\\u00e9n\\u00e9rale\",\"duree_annees\":7,\"action_post_duree\":\"anonymisation\"}', 39, '2025-07-03 19:57:05', '2025-07-03 19:57:05', 'AUTH'),
(51, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:57:06', '2025-07-03 19:57:06', 'AUTH'),
(52, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 19:57:10', '2025-07-03 19:57:10', 'AUTH'),
(53, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 19:57:10', '2025-07-03 19:57:10', 'AUTH'),
(54, 'Récupération de la liste des series', '[]', 39, '2025-07-03 19:57:10', '2025-07-03 19:57:10', 'AUTH'),
(55, 'Enregistrement d\'un dossier', 'SQLSTATE[HY000]: General error: 1364 Field \'sous_serie_id\' doesn\'t have a default value (Connection: mysql, SQL: insert into `dossiers` (`nom`, `regle_conservation_id`, `updated_at`, `created_at`) values (G1G-DOSSIER 1, 1, 2025-07-03 20:57:35, 2025-07-03 20:57:35))', 39, '2025-07-03 19:57:35', '2025-07-03 19:57:35', 'AUTH'),
(56, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:00:24', '2025-07-03 20:00:24', 'AUTH'),
(57, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:00:25', '2025-07-03 20:00:25', 'AUTH'),
(58, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:00:26', '2025-07-03 20:00:26', 'AUTH'),
(59, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:00:36', '2025-07-03 20:00:36', 'AUTH'),
(60, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:00:37', '2025-07-03 20:00:37', 'AUTH'),
(61, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:00:37', '2025-07-03 20:00:37', 'AUTH'),
(62, 'Enregistrement d\'un dossier', '{\"nom\":\"G1G-DOSSIER 1\",\"parent_id\":null,\"sous_serie_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"]}', 39, '2025-07-03 20:00:57', '2025-07-03 20:00:57', 'AUTH'),
(63, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:00:57', '2025-07-03 20:00:57', 'AUTH'),
(64, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:03:14', '2025-07-03 20:03:14', 'AUTH'),
(65, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:03:27', '2025-07-03 20:03:27', 'AUTH'),
(66, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:03:27', '2025-07-03 20:03:27', 'AUTH'),
(67, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:03:28', '2025-07-03 20:03:28', 'AUTH'),
(68, 'Enregistrement d\'un dossier', '{\"nom\":\"G1G-DOSSIER 1-1\",\"parent_id\":1,\"sous_serie_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"]}', 39, '2025-07-03 20:03:52', '2025-07-03 20:03:52', 'AUTH'),
(69, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:03:53', '2025-07-03 20:03:53', 'AUTH'),
(70, 'Suppression d\'un dossier', '{\"id\":2,\"nom\":\"G1G-DOSSIER 1-1\",\"parent_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"],\"created_at\":\"2025-07-03T21:03:52.000000Z\",\"updated_at\":\"2025-07-03T21:03:52.000000Z\",\"emplacement\":\"G1G-DOSSIER 1-1\",\"sous_serie_id\":1}', 39, '2025-07-03 20:13:18', '2025-07-03 20:13:18', 'AUTH'),
(71, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:13:18', '2025-07-03 20:13:18', 'AUTH'),
(72, 'Suppression d\'un dossier', '{\"id\":1,\"nom\":\"G1G-DOSSIER 1\",\"parent_id\":null,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"],\"created_at\":\"2025-07-03T21:00:57.000000Z\",\"updated_at\":\"2025-07-03T21:00:57.000000Z\",\"emplacement\":\"G1G-DOSSIER 1\",\"sous_serie_id\":1}', 39, '2025-07-03 20:13:23', '2025-07-03 20:13:23', 'AUTH'),
(73, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:13:23', '2025-07-03 20:13:23', 'AUTH'),
(74, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:14:41', '2025-07-03 20:14:41', 'AUTH'),
(75, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:14:43', '2025-07-03 20:14:43', 'AUTH'),
(76, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:14:44', '2025-07-03 20:14:44', 'AUTH'),
(77, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:15:13', '2025-07-03 20:15:13', 'AUTH'),
(78, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:15:15', '2025-07-03 20:15:15', 'AUTH'),
(79, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:15:18', '2025-07-03 20:15:18', 'AUTH'),
(80, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:15:30', '2025-07-03 20:15:30', 'AUTH'),
(81, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:15:32', '2025-07-03 20:15:32', 'AUTH'),
(82, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:15:33', '2025-07-03 20:15:33', 'AUTH'),
(83, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:15:46', '2025-07-03 20:15:46', 'AUTH'),
(84, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:15:47', '2025-07-03 20:15:47', 'AUTH'),
(85, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:15:48', '2025-07-03 20:15:48', 'AUTH'),
(86, 'Enregistrement d\'un dossier', '{\"nom\":\"G1G-DOSSIER 1\",\"parent_id\":null,\"sous_serie_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"]}', 39, '2025-07-03 20:16:11', '2025-07-03 20:16:11', 'AUTH'),
(87, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:16:13', '2025-07-03 20:16:13', 'AUTH'),
(88, 'Suppression d\'un dossier', '{\"id\":3,\"nom\":\"G1G-DOSSIER 1\",\"parent_id\":null,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"],\"created_at\":\"2025-07-03T21:16:11.000000Z\",\"updated_at\":\"2025-07-03T21:16:11.000000Z\",\"emplacement\":\"\\/Gouvernance et contr\\u00f4le\\/Administration G\\u00e9n\\u00e9rale\",\"sous_serie_id\":1}', 39, '2025-07-03 20:17:07', '2025-07-03 20:17:07', 'AUTH'),
(89, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:17:09', '2025-07-03 20:17:09', 'AUTH'),
(90, 'Enregistrement d\'un dossier', '{\"nom\":\"G1G-DOSSIER 1\",\"parent_id\":null,\"sous_serie_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"]}', 39, '2025-07-03 20:17:30', '2025-07-03 20:17:30', 'AUTH'),
(91, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:17:31', '2025-07-03 20:17:31', 'AUTH'),
(92, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:18:06', '2025-07-03 20:18:06', 'AUTH'),
(93, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-03 20:18:08', '2025-07-03 20:18:08', 'AUTH'),
(94, 'Récupération de la liste des series', '[]', 39, '2025-07-03 20:18:10', '2025-07-03 20:18:10', 'AUTH'),
(95, 'Enregistrement d\'un dossier', '{\"nom\":\"G1G-DOSSIER 1-1\",\"parent_id\":4,\"sous_serie_id\":1,\"regle_conservation_id\":1,\"visibilite\":\"publique\",\"types_autorises\":[\"pdf\"]}', 39, '2025-07-03 20:18:24', '2025-07-03 20:18:24', 'AUTH'),
(96, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-03 20:18:25', '2025-07-03 20:18:25', 'AUTH'),
(97, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 10:57:20', '2025-07-04 10:57:20', 'AUTH'),
(98, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 10:57:22', '2025-07-04 10:57:22', 'AUTH'),
(99, 'Récupération de la liste des series', '[]', 39, '2025-07-04 10:57:23', '2025-07-04 10:57:23', 'AUTH'),
(100, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 10:57:24', '2025-07-04 10:57:24', 'AUTH'),
(101, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 10:57:51', '2025-07-04 10:57:51', 'AUTH'),
(102, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 10:57:51', '2025-07-04 10:57:51', 'AUTH'),
(103, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 10:57:52', '2025-07-04 10:57:52', 'AUTH'),
(104, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 10:57:52', '2025-07-04 10:57:52', 'AUTH'),
(105, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 10:57:53', '2025-07-04 10:57:53', 'AUTH'),
(106, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:05:53', '2025-07-04 11:05:53', 'AUTH'),
(107, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:05:57', '2025-07-04 11:05:57', 'AUTH'),
(108, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:08:50', '2025-07-04 11:08:50', 'AUTH'),
(109, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:08:51', '2025-07-04 11:08:51', 'AUTH'),
(110, 'Enregistrement d\'un document', '{\"titre\":\"Ceci est un test\",\"fichier\":{},\"dossier_id\":\"5\",\"type_emplacement\":\"Chrono\",\"emplacement\":\"17\",\"description\":\"test\",\"metadonnees\":[]}', 39, '2025-07-04 11:09:44', '2025-07-04 11:09:44', 'AUTH'),
(111, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:09:45', '2025-07-04 11:09:45', 'AUTH'),
(112, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:13:51', '2025-07-04 11:13:51', 'AUTH'),
(113, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:13:54', '2025-07-04 11:13:54', 'AUTH'),
(114, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:14:18', '2025-07-04 11:14:18', 'AUTH'),
(115, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:14:20', '2025-07-04 11:14:20', 'AUTH'),
(116, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:16:12', '2025-07-04 11:16:12', 'AUTH'),
(117, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:16:14', '2025-07-04 11:16:14', 'AUTH'),
(118, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:18:20', '2025-07-04 11:18:20', 'AUTH'),
(119, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:18:21', '2025-07-04 11:18:21', 'AUTH'),
(120, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:19:41', '2025-07-04 11:19:41', 'AUTH'),
(121, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:19:43', '2025-07-04 11:19:43', 'AUTH'),
(122, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:19:55', '2025-07-04 11:19:55', 'AUTH'),
(123, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:19:57', '2025-07-04 11:19:57', 'AUTH'),
(124, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:21:44', '2025-07-04 11:21:44', 'AUTH'),
(125, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:21:47', '2025-07-04 11:21:47', 'AUTH'),
(126, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:22:07', '2025-07-04 11:22:07', 'AUTH'),
(127, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:22:08', '2025-07-04 11:22:08', 'AUTH'),
(128, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:23:29', '2025-07-04 11:23:29', 'AUTH'),
(129, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:23:31', '2025-07-04 11:23:31', 'AUTH'),
(130, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:24:29', '2025-07-04 11:24:29', 'AUTH'),
(131, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:24:31', '2025-07-04 11:24:31', 'AUTH'),
(132, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:28:11', '2025-07-04 11:28:11', 'AUTH'),
(133, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:28:14', '2025-07-04 11:28:14', 'AUTH'),
(134, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:29:46', '2025-07-04 11:29:46', 'AUTH'),
(135, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:29:47', '2025-07-04 11:29:47', 'AUTH'),
(136, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:30:29', '2025-07-04 11:30:29', 'AUTH'),
(137, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:30:31', '2025-07-04 11:30:31', 'AUTH'),
(138, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:30:52', '2025-07-04 11:30:52', 'AUTH'),
(139, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:30:53', '2025-07-04 11:30:53', 'AUTH'),
(140, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:33:01', '2025-07-04 11:33:01', 'AUTH'),
(141, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:33:02', '2025-07-04 11:33:02', 'AUTH'),
(142, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:33:43', '2025-07-04 11:33:43', 'AUTH'),
(143, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:40:03', '2025-07-04 11:40:03', 'AUTH'),
(144, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 11:40:03', '2025-07-04 11:40:03', 'AUTH'),
(145, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:40:04', '2025-07-04 11:40:04', 'AUTH'),
(146, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:40:29', '2025-07-04 11:40:29', 'AUTH'),
(147, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 11:40:31', '2025-07-04 11:40:31', 'AUTH'),
(148, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:40:31', '2025-07-04 11:40:31', 'AUTH'),
(149, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:40:45', '2025-07-04 11:40:45', 'AUTH'),
(150, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 11:40:45', '2025-07-04 11:40:45', 'AUTH'),
(151, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:40:46', '2025-07-04 11:40:46', 'AUTH'),
(152, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:40:54', '2025-07-04 11:40:54', 'AUTH'),
(153, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:40:55', '2025-07-04 11:40:55', 'AUTH'),
(154, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:42:45', '2025-07-04 11:42:45', 'AUTH'),
(155, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 11:42:45', '2025-07-04 11:42:45', 'AUTH'),
(156, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:42:45', '2025-07-04 11:42:45', 'AUTH'),
(157, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:42:48', '2025-07-04 11:42:48', 'AUTH'),
(158, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:42:48', '2025-07-04 11:42:48', 'AUTH'),
(159, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:43:01', '2025-07-04 11:43:01', 'AUTH'),
(160, 'Récupération de la liste des dossiers', '[]', 39, '2025-07-04 11:45:50', '2025-07-04 11:45:50', 'AUTH'),
(161, 'Récupération de la liste des règles de conservation', '[]', 39, '2025-07-04 11:45:50', '2025-07-04 11:45:50', 'AUTH'),
(162, 'Récupération de la liste des series', '[]', 39, '2025-07-04 11:45:51', '2025-07-04 11:45:51', 'AUTH'),
(163, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:45:57', '2025-07-04 11:45:57', 'AUTH'),
(164, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 11:49:51', '2025-07-04 11:49:51', 'AUTH'),
(165, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:02:03', '2025-07-04 12:02:03', 'AUTH'),
(166, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:04:10', '2025-07-04 12:04:10', 'AUTH'),
(167, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:04:18', '2025-07-04 12:04:18', 'AUTH'),
(168, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:04:59', '2025-07-04 12:04:59', 'AUTH'),
(169, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:06:04', '2025-07-04 12:06:04', 'AUTH'),
(170, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:06:17', '2025-07-04 12:06:17', 'AUTH'),
(171, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:06:27', '2025-07-04 12:06:27', 'AUTH'),
(172, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:07:03', '2025-07-04 12:07:03', 'AUTH'),
(173, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:07:45', '2025-07-04 12:07:45', 'AUTH'),
(174, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:18:58', '2025-07-04 12:18:58', 'AUTH'),
(175, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:21:01', '2025-07-04 12:21:01', 'AUTH'),
(176, 'Récupération de la liste des documents', '[]', 39, '2025-07-04 12:21:29', '2025-07-04 12:21:29', 'AUTH'),
(177, 'Déconnexion de l\'utilisateur', '[]', 39, '2025-07-04 12:21:51', '2025-07-04 12:21:51', 'AUTH');

-- --------------------------------------------------------

--
-- Structure de la table `metadonnees`
--

DROP TABLE IF EXISTS `metadonnees`;
CREATE TABLE IF NOT EXISTS `metadonnees` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `cle` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valeur` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `metadonnees_document_id_foreign` (`document_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_01_29_104735_create_verifications_table', 1),
(6, '2024_10_08_143841_create_permission_tables', 1),
(7, '2024_10_09_090947_add_fields_to_users_table', 1),
(8, '2024_10_11_072022_create_settings_table', 1),
(9, '2024_10_15_202335_create_logs_table', 1),
(10, '2024_10_15_220857_create_archived_logs_table', 1),
(11, '2024_11_08_122338_create_user_settings_table', 1),
(12, '2024_11_08_214833_add_field_to_verifications_table', 1),
(13, '2024_11_09_092559_add_fields_to_user_settings_table', 1),
(14, '2024_12_02_174409_add_field_to_logs_table', 1),
(15, '2025_02_11_114401_add_softs_fields_to_backend_auth_table', 1),
(16, '2025_02_21_203044_create_notifications_table', 1),
(17, '2025_03_06_184926_add_fields_to_logs_table', 1),
(18, '2025_03_08_083557_create_jobs_table', 1),
(19, '2025_03_15_104527_add_field_to_notifications_table', 1),
(20, '2025_06_05_113845_create_regle_conservations_table', 1),
(21, '2025_06_05_113919_create_dossiers_table', 1),
(22, '2025_06_05_114004_create_documents_table', 1),
(23, '2025_06_05_114104_create_metadonnees_table', 1),
(24, '2025_06_05_114119_create_journal_audits_table', 1),
(25, '2025_06_10_091525_add_emplacement_to_dossiers_table', 1),
(26, '2025_06_24_145433_add_fields_to_documents_table', 2),
(27, '2025_06_24_162433_add_fields_to_documents_table', 3),
(28, '2025_07_03_162144_create_series_table', 4),
(29, '2025_07_03_162150_create_sous_series_table', 4),
(30, '2025_07_03_185222_add_fields_to_documents_table', 5),
(31, '2025_07_03_185222_add_fields_to_dossiers_table', 6);

-- --------------------------------------------------------

--
-- Structure de la table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(3, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 38),
(2, 'App\\Models\\User', 39),
(1, 'App\\Models\\User', 43),
(4, 'App\\Models\\User', 44),
(5, 'App\\Models\\User', 45);

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` json NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `file` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `feature_name` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `feature_name`, `created_at`, `updated_at`) VALUES
(1, 'LISTER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(2, 'LISTER ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(3, 'LISTER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(4, 'LISTER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(5, 'LISTER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(6, 'LISTER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(7, 'LISTER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(8, 'RECUPERER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(9, 'RECUPERER ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(10, 'RECUPERER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(11, 'RECUPERER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(12, 'RECUPERER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(13, 'RECUPERER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(14, 'RECUPERER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(15, 'RECUPERER LISTE UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(16, 'RECUPERER LISTE ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(17, 'RECUPERER LISTE PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(18, 'RECUPERER LISTE PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(19, 'RECUPERER LISTE DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(20, 'RECUPERER LISTE DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(21, 'RECUPERER LISTE REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(22, 'CREER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(23, 'CREER ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(24, 'CREER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(25, 'CREER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(26, 'CREER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(27, 'CREER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(28, 'CREER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(29, 'MODIFIER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(30, 'MODIFIER ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(31, 'MODIFIER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(32, 'MODIFIER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(33, 'MODIFIER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(34, 'MODIFIER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(35, 'MODIFIER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(36, 'SUPPRIMER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(37, 'SUPPRIMER ROLE', 'api', 'ROLE', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(38, 'SUPPRIMER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(39, 'SUPPRIMER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(40, 'SUPPRIMER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(41, 'SUPPRIMER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(42, 'SUPPRIMER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(43, 'CHANGER_STATUT UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:34', '2025-06-10 08:32:34'),
(44, 'CHANGER_STATUT ROLE', 'api', 'ROLE', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(45, 'CHANGER_STATUT PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(46, 'CHANGER_STATUT PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(47, 'CHANGER_STATUT DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(48, 'CHANGER_STATUT DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(49, 'CHANGER_STATUT REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(50, 'EXPORTER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(51, 'EXPORTER ROLE', 'api', 'ROLE', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(52, 'EXPORTER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(53, 'EXPORTER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(54, 'EXPORTER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(55, 'EXPORTER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(56, 'EXPORTER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(57, 'IMPORTER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(58, 'IMPORTER ROLE', 'api', 'ROLE', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(59, 'IMPORTER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(60, 'IMPORTER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(61, 'IMPORTER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(62, 'IMPORTER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(63, 'IMPORTER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(64, 'IMPRIMER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(65, 'IMPRIMER ROLE', 'api', 'ROLE', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(66, 'IMPRIMER PERMISSION', 'api', 'PERMISSION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(67, 'IMPRIMER PROFIL', 'api', 'PROFIL', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(68, 'IMPRIMER DOCUMENT', 'api', 'DOCUMENT', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(69, 'IMPRIMER DOSSIER', 'api', 'DOSSIER', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(70, 'IMPRIMER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(71, 'LISTER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(72, 'LISTER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(73, 'LISTER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(74, 'LISTER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(75, 'LISTER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(76, 'LISTER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(77, 'LISTER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(78, 'RECUPERER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(79, 'RECUPERER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(80, 'RECUPERER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(81, 'RECUPERER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(82, 'RECUPERER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(83, 'RECUPERER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(84, 'RECUPERER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(85, 'RECUPERER LISTE PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(86, 'RECUPERER LISTE PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(87, 'RECUPERER LISTE LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(88, 'RECUPERER LISTE NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(89, 'RECUPERER LISTE OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(90, 'RECUPERER LISTE TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(91, 'RECUPERER LISTE AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(92, 'CREER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(93, 'CREER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(94, 'CREER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(95, 'CREER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(96, 'CREER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(97, 'CREER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(98, 'CREER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(99, 'MODIFIER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(100, 'MODIFIER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(101, 'MODIFIER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(102, 'MODIFIER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(103, 'MODIFIER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(104, 'MODIFIER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(105, 'MODIFIER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(106, 'SUPPRIMER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(107, 'SUPPRIMER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(108, 'SUPPRIMER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(109, 'SUPPRIMER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(110, 'SUPPRIMER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(111, 'SUPPRIMER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(112, 'SUPPRIMER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(113, 'CHANGER_STATUT PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(114, 'CHANGER_STATUT PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(115, 'CHANGER_STATUT LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(116, 'CHANGER_STATUT NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(117, 'CHANGER_STATUT OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(118, 'CHANGER_STATUT TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(119, 'CHANGER_STATUT AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(120, 'EXPORTER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(121, 'EXPORTER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(122, 'EXPORTER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(123, 'EXPORTER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(124, 'EXPORTER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(125, 'EXPORTER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(126, 'EXPORTER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(127, 'IMPORTER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(128, 'IMPORTER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(129, 'IMPORTER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(130, 'IMPORTER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(131, 'IMPORTER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(132, 'IMPORTER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(133, 'IMPORTER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(134, 'IMPRIMER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(135, 'IMPRIMER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(136, 'IMPRIMER LOG', 'api', 'LOG', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(137, 'IMPRIMER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(138, 'IMPRIMER OTP', 'api', 'OTP', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(139, 'IMPRIMER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(140, 'IMPRIMER AUDIT', 'api', 'AUDIT', '2025-06-24 16:41:26', '2025-06-24 16:41:26'),
(142, 'LISTER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:55', '2025-06-24 19:29:55'),
(143, 'RECUPERER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:55', '2025-06-24 19:29:55'),
(144, 'RECUPERER LISTE CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:55', '2025-06-24 19:29:55'),
(145, 'CREER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(146, 'MODIFIER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(147, 'SUPPRIMER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(148, 'CHANGER_STATUT CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(149, 'EXPORTER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(150, 'IMPORTER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(151, 'IMPRIMER CONSULTATION DOCUMENT', 'api', 'CONSULTATION DOCUMENT', '2025-06-24 19:29:56', '2025-06-24 19:29:56'),
(152, 'RECHERCHER UTILISATEUR', 'api', 'UTILISATEUR', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(153, 'RECHERCHER ROLE', 'api', 'ROLE', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(154, 'RECHERCHER PERMISSION', 'api', 'PERMISSION', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(155, 'RECHERCHER PROFIL', 'api', 'PROFIL', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(156, 'RECHERCHER PARAMETRE', 'api', 'PARAMETRE', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(157, 'RECHERCHER PARAMETRE UTILISATEUR', 'api', 'PARAMETRE UTILISATEUR', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(158, 'RECHERCHER LOG', 'api', 'LOG', '2025-06-24 20:23:53', '2025-06-24 20:23:53'),
(159, 'RECHERCHER NOTIFICATION', 'api', 'NOTIFICATION', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(160, 'RECHERCHER OTP', 'api', 'OTP', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(161, 'RECHERCHER TABLEAU DE BORD', 'api', 'TABLEAU DE BORD', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(162, 'RECHERCHER AUDIT', 'api', 'AUDIT', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(163, 'RECHERCHER DOCUMENT', 'api', 'DOCUMENT', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(164, 'RECHERCHER DOSSIER', 'api', 'DOSSIER', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(165, 'RECHERCHER REGLE CONSERVATION', 'api', 'REGLE CONSERVATION', '2025-06-24 20:23:54', '2025-06-24 20:23:54'),
(166, 'LISTER SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(167, 'LISTER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(168, 'RECUPERER SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(169, 'RECUPERER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(170, 'RECUPERER LISTE SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(171, 'RECUPERER LISTE SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(172, 'CREER SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(173, 'CREER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(174, 'MODIFIER SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(175, 'MODIFIER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(176, 'SUPPRIMER SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(177, 'SUPPRIMER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(178, 'CHANGER_STATUT SERIE', 'api', 'SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(179, 'CHANGER_STATUT SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:57', '2025-07-03 15:59:57'),
(180, 'EXPORTER SERIE', 'api', 'SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(181, 'EXPORTER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(182, 'IMPORTER SERIE', 'api', 'SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(183, 'IMPORTER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(184, 'IMPRIMER SERIE', 'api', 'SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(185, 'IMPRIMER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(186, 'RECHERCHER SERIE', 'api', 'SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58'),
(187, 'RECHERCHER SOUS SERIE', 'api', 'SOUS SERIE', '2025-07-03 15:59:58', '2025-07-03 15:59:58');

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `regle_conservations`
--

DROP TABLE IF EXISTS `regle_conservations`;
CREATE TABLE IF NOT EXISTS `regle_conservations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duree_annees` int NOT NULL,
  `action_post_duree` enum('destruction','anonymisation') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `regle_conservations`
--

INSERT INTO `regle_conservations` (`id`, `nom`, `duree_annees`, `action_post_duree`, `created_at`, `updated_at`) VALUES
(1, 'Pré-archivage administration générale', 7, 'destruction', '2025-07-03 19:57:05', '2025-07-03 19:57:05');

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'api', '2025-06-10 08:32:35', '2025-06-10 08:32:35'),
(2, 'Archiviste', 'api', '2025-06-24 16:40:55', '2025-06-24 16:40:55'),
(3, 'Admin', 'api', '2025-06-24 19:41:44', '2025-06-24 19:41:44'),
(4, 'Numérisation', 'api', '2025-06-24 19:41:51', '2025-06-24 19:41:51'),
(5, 'Visiteur', 'api', '2025-06-24 19:41:57', '2025-06-24 19:41:57');

-- --------------------------------------------------------

--
-- Structure de la table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(5, 2),
(6, 2),
(7, 2),
(12, 2),
(13, 2),
(14, 2),
(26, 2),
(27, 2),
(28, 2),
(33, 2),
(34, 2),
(35, 2),
(40, 2),
(41, 2),
(42, 2),
(47, 2),
(48, 2),
(49, 2),
(77, 2),
(84, 2),
(98, 2),
(105, 2),
(112, 2),
(119, 2),
(142, 2),
(163, 2),
(166, 2),
(167, 2),
(168, 2),
(169, 2),
(172, 2),
(173, 2),
(174, 2),
(175, 2),
(176, 2),
(177, 2),
(178, 2),
(179, 2),
(1, 3),
(2, 3),
(3, 3),
(4, 3),
(8, 3),
(9, 3),
(10, 3),
(11, 3),
(15, 3),
(22, 3),
(23, 3),
(24, 3),
(25, 3),
(29, 3),
(30, 3),
(31, 3),
(32, 3),
(36, 3),
(37, 3),
(38, 3),
(39, 3),
(43, 3),
(44, 3),
(76, 3),
(5, 4),
(6, 4),
(12, 4),
(13, 4),
(21, 4),
(26, 4),
(27, 4),
(33, 4),
(34, 4),
(40, 4),
(41, 4),
(48, 4),
(142, 4),
(163, 4),
(20, 5),
(21, 5),
(142, 5),
(163, 5);

-- --------------------------------------------------------

--
-- Structure de la table `series`
--

DROP TABLE IF EXISTS `series`;
CREATE TABLE IF NOT EXISTS `series` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `series`
--

INSERT INTO `series` (`id`, `code`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'G', 'Administration Générale', 'Tout document de ce genre', '2025-07-03 19:38:51', '2025-07-03 19:38:51');

-- --------------------------------------------------------

--
-- Structure de la table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'name', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(2, 'slogan', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(3, 'logo-dark', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(4, 'logo-color', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(5, 'logo-light', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(6, 'address', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(7, 'phone', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(8, 'email', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL),
(9, 'site', NULL, '2025-06-10 08:32:33', '2025-06-10 08:32:33', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `sous_series`
--

DROP TABLE IF EXISTS `sous_series`;
CREATE TABLE IF NOT EXISTS `sous_series` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `serie_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sous_series`
--

INSERT INTO `sous_series` (`id`, `code`, `name`, `description`, `serie_id`, `created_at`, `updated_at`) VALUES
(1, '1G', 'Gouvernance et contrôle', 'Codir, Comité PIP, Inspection-Audit', 1, '2025-07-03 19:39:49', '2025-07-03 19:39:49');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastname` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firstname` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birthdate` date DEFAULT NULL,
  `birthplace` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_first_connexion` tinyint(1) NOT NULL DEFAULT '1',
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_otp` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `code`, `name`, `lastname`, `firstname`, `birthdate`, `birthplace`, `address`, `phone`, `photo`, `is_active`, `is_first_connexion`, `email`, `email_verified_at`, `password`, `token`, `code_otp`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '001', 'Nom Admin Prénom Admin', 'Nom Admin', 'Prénom Admin', '1980-01-01', 'Cityville', '123 Admin Street, Cityville', 'admin@gmail.com', NULL, 1, 1, 'admin@gmail.com', NULL, '$2y$12$JHMCM1wvCFb.hqB4G/ChJ.zG1OoSYKeT8dhx4e.ZMsmHDY4iX7mCS', NULL, NULL, NULL, '2025-06-10 08:32:36', '2025-06-24 20:11:12', NULL),
(2, '002', 'Upton Herminio', 'Upton', 'Herminio', NULL, NULL, NULL, NULL, NULL, 1, 1, 'marta92@example.com', '2025-06-10 08:32:43', '$2y$12$ZA1SNwYWvonrzFMO2pFfOOM2YJd4/NcMDV/T5BJh89If2Gn.IGm6q', NULL, NULL, 'dRE5usb0Lg', '2025-06-10 08:32:43', '2025-06-24 20:11:13', NULL),
(3, '003', 'Lebsack Neva', 'Lebsack', 'Neva', NULL, NULL, NULL, NULL, NULL, 1, 1, 'nblanda@example.com', '2025-06-10 08:32:43', '$2y$12$2vS2T/554NGWyQD9Mq43/uwO4FVCAKPdsuW7P2YaU4XDL/7.OVuKi', NULL, NULL, 'Bgu8ZgSizn', '2025-06-10 08:32:43', '2025-06-24 20:11:13', NULL),
(4, '004', 'Schamberger Vicente', 'Schamberger', 'Vicente', NULL, NULL, NULL, NULL, NULL, 1, 1, 'schuster.jayne@example.org', '2025-06-10 08:32:43', '$2y$12$jWBe87jz8rd54FNMvrBSRurBhm.eHuelm3sGhpIdo0phhgmhYQOUC', NULL, NULL, 'pdDdD4cecW', '2025-06-10 08:32:43', '2025-06-24 20:11:14', NULL),
(5, '005', 'Oberbrunner Antonina', 'Oberbrunner', 'Antonina', NULL, NULL, NULL, NULL, NULL, 1, 1, 'steuber.kamron@example.com', '2025-06-10 08:32:43', '$2y$12$99lPDMA1gGi..mnSNbmyoen9O4/aqF1ec4KM.sFtZnAjc.QdwOc3m', NULL, NULL, 'sRI24ibrFr', '2025-06-10 08:32:43', '2025-06-24 20:11:14', NULL),
(6, '006', 'Thiel Roosevelt', 'Thiel', 'Roosevelt', NULL, NULL, NULL, NULL, NULL, 1, 1, 'rod47@example.net', '2025-06-10 08:32:43', '$2y$12$3fRethFJXboE5kIv50Ig1OAoWBjSkQuMIeV.yx1IcOt7GxmHmRPfW', NULL, NULL, '1X1RiHVDZG', '2025-06-10 08:32:44', '2025-06-24 20:11:14', NULL),
(7, '007', 'Hagenes Tod', 'Hagenes', 'Tod', NULL, NULL, NULL, NULL, NULL, 1, 1, 'holly14@example.com', '2025-06-10 08:32:43', '$2y$12$uZN3ewMmlFM0C/zzRx1UDemTKU0k.Fezqg3uCfL6V05R2w8M6daYO', NULL, NULL, 'Y5YzDGunrP', '2025-06-10 08:32:44', '2025-06-24 20:11:15', NULL),
(8, '008', 'Marquardt Katherine', 'Marquardt', 'Katherine', NULL, NULL, NULL, NULL, NULL, 1, 1, 'gcollier@example.com', '2025-06-10 08:32:43', '$2y$12$xmj/pvoOHUTtdhP08P4TceTyfEll8X.AcARaT3KsqcxcO3sXiCd.e', NULL, NULL, 'AIFwc20dm6', '2025-06-10 08:32:44', '2025-06-24 20:11:15', NULL),
(9, '009', 'Effertz Adam', 'Effertz', 'Adam', NULL, NULL, NULL, NULL, NULL, 1, 1, 'general37@example.com', '2025-06-10 08:32:43', '$2y$12$uNhx27xZKRzX68Xir9awHuWjFeGSXLHLMPl7KfYQkodsM9df97PfC', NULL, NULL, 'x0SVp0zyWW', '2025-06-10 08:32:44', '2025-06-24 20:11:16', NULL),
(10, '010', 'Nienow Erna', 'Nienow', 'Erna', NULL, NULL, NULL, NULL, NULL, 1, 1, 'lorna.vandervort@example.com', '2025-06-10 08:32:43', '$2y$12$EYGYVf3dgcFqrEmYg.95x.RRle/rDatPXjPZU0zfYtg/NDvRq1MGO', NULL, NULL, 'SuwVbgGn46', '2025-06-10 08:32:44', '2025-06-24 20:11:16', NULL),
(11, '011', 'Champlin Martin', 'Champlin', 'Martin', NULL, NULL, NULL, NULL, NULL, 1, 1, 'blanche.metz@example.net', '2025-06-10 08:32:43', '$2y$12$pbF5jno06tL8zb9tJnlJHO7xFLOlOKBTXZou.ItTW.AbCLCT4uAAu', NULL, NULL, 'dVZXg74GmU', '2025-06-10 08:32:44', '2025-06-24 20:11:17', NULL),
(12, '012', 'Connelly Jamel', 'Connelly', 'Jamel', NULL, NULL, NULL, NULL, NULL, 1, 1, 'astrid96@example.org', '2025-06-10 08:32:44', '$2y$12$bUi3gGMwnupqYjE7Kg001eDelxwcreb8anmnnkZKWxaU9cGKsdb/m', NULL, NULL, 'L3QJaISr2K', '2025-06-10 08:32:45', '2025-06-24 20:11:17', NULL),
(13, '013', 'Grant Roosevelt', 'Grant', 'Roosevelt', NULL, NULL, NULL, NULL, NULL, 1, 1, 'thaddeus87@example.net', '2025-06-10 08:32:45', '$2y$12$IgTGMb7Ox.Y4kjJuFiG0Mu/p5blR/6M7c.PFHH2RF7bK7y/YIDIp2', NULL, NULL, 'd7f84EMrR2', '2025-06-10 08:32:45', '2025-06-24 20:11:18', NULL),
(14, '014', 'Mosciski Abner', 'Mosciski', 'Abner', NULL, NULL, NULL, NULL, NULL, 1, 1, 'hlangworth@example.org', '2025-06-10 08:32:45', '$2y$12$CT2jJV9E9fMkKy9KJWVGhesiMncz9PiNWF/W7/1i.th.Nmesr/2CO', NULL, NULL, 'ACDylRUPCQ', '2025-06-10 08:32:45', '2025-06-24 20:11:18', NULL),
(15, '015', 'Greenfelder Orval', 'Greenfelder', 'Orval', NULL, NULL, NULL, NULL, NULL, 1, 1, 'mstokes@example.net', '2025-06-10 08:32:45', '$2y$12$ml5DQs4eWy1RESLI1s0eKuU5aok2648J6.bHHzcsvzidkjMJvQtFm', NULL, NULL, 'le0rOZDKOZ', '2025-06-10 08:32:45', '2025-06-24 20:11:19', NULL),
(16, '016', 'Crist Fletcher', 'Crist', 'Fletcher', NULL, NULL, NULL, NULL, NULL, 1, 1, 'ruecker.ewell@example.net', '2025-06-10 08:32:45', '$2y$12$KVckVmwWZCLJkXiltY9npur1u1Gu2rfbhvvEZ4JyNHMyvcRjrnnIe', NULL, NULL, 'pQMsk4XXou', '2025-06-10 08:32:45', '2025-06-24 20:11:20', NULL),
(17, '017', 'Vandervort Jonas', 'Vandervort', 'Jonas', NULL, NULL, NULL, NULL, NULL, 1, 1, 'ernie01@example.org', '2025-06-10 08:32:46', '$2y$12$db12OigEXW7FKkGSt/g8veEyoPsMIZbbwHCRpm5C32M6OpT.LTQLS', NULL, NULL, 'yuXz7jqFkL', '2025-06-10 08:32:46', '2025-06-24 20:11:21', NULL),
(18, '018', 'Brown Keven', 'Brown', 'Keven', NULL, NULL, NULL, NULL, NULL, 1, 1, 'kirlin.judy@example.com', '2025-06-10 08:32:46', '$2y$12$jM9x0nVRCtBVJAXbVpwSU.YqR8KtgKqtqHzN4YKX0sDspOuYKNyey', NULL, NULL, 'SboSJGVH5x', '2025-06-10 08:32:46', '2025-06-24 20:11:21', NULL),
(19, '019', 'Kuvalis Miles', 'Kuvalis', 'Miles', NULL, NULL, NULL, NULL, NULL, 1, 1, 'dion.schmidt@example.net', '2025-06-10 08:32:46', '$2y$12$v2uRH2q3tu24R82zrHZGm.MaUM/vKk9PWN/LXSbxxozlgnKFmJZ9e', NULL, NULL, 'GeZC6ua1by', '2025-06-10 08:32:46', '2025-06-24 20:11:22', NULL),
(20, '020', 'DuBuque Justyn', 'DuBuque', 'Justyn', NULL, NULL, NULL, NULL, NULL, 1, 1, 'kade.wintheiser@example.com', '2025-06-10 08:32:46', '$2y$12$S3VE/KeyjjNYqXm4rS4lb.DiCU1P1UdNfpWQDb/xsiwKCw3q8lRqy', NULL, NULL, 'RN9lxatGrK', '2025-06-10 08:32:46', '2025-06-24 20:11:22', NULL),
(21, '021', 'Vandervort Fredy', 'Vandervort', 'Fredy', NULL, NULL, NULL, NULL, NULL, 1, 1, 'aufderhar.myrtis@example.com', '2025-06-10 08:32:47', '$2y$12$ojkc4fwSVi8cm5eZTMBIl..q3KXUw.FZabVTUUCBY8.EVU/VYpZsO', NULL, NULL, 'yaKnFnrJ9A', '2025-06-10 08:32:47', '2025-06-24 20:11:23', NULL),
(22, '022', 'Adams Abby', 'Adams', 'Abby', NULL, NULL, NULL, NULL, NULL, 1, 1, 'margie.ernser@example.com', '2025-06-10 08:32:47', '$2y$12$0k.38/2QDFCT5r.6bz41gum96yxOX8jzeZuU7aS3aTS3OjUPVMfXW', NULL, NULL, 'KX0xbi6bPW', '2025-06-10 08:32:47', '2025-06-24 20:11:24', NULL),
(23, '023', 'Kertzmann Carlotta', 'Kertzmann', 'Carlotta', NULL, NULL, NULL, NULL, NULL, 1, 1, 'swift.russel@example.com', '2025-06-10 08:32:47', '$2y$12$vUqcGvOHNrSJL9ATQkCzPu7g3Mv9ZdTGhLz56XXIWshJSJMUguc6.', NULL, NULL, 'Zx4Gkp7N1C', '2025-06-10 08:32:47', '2025-06-24 20:11:24', NULL),
(24, '024', 'Ledner Denis', 'Ledner', 'Denis', NULL, NULL, NULL, NULL, NULL, 1, 1, 'gskiles@example.com', '2025-06-10 08:32:47', '$2y$12$THJ38j3XmAJMzeLrIaVT6e3Q3uIC2i2EAYmJymGCV9SifrcQBfL0e', NULL, NULL, '23UC6VE3xU', '2025-06-10 08:32:47', '2025-06-24 20:11:25', NULL),
(25, '025', 'Hahn Nathanael', 'Hahn', 'Nathanael', NULL, NULL, NULL, NULL, NULL, 1, 1, 'ayla52@example.org', '2025-06-10 08:32:47', '$2y$12$qn6AtCSBphvH2iRGbpVJTOHyVe.IsAnaAEBBMvqtMovcd8JpD84vW', NULL, NULL, 'hHpGjtzERL', '2025-06-10 08:32:47', '2025-06-24 20:11:26', NULL),
(26, '026', 'Herman Chase', 'Herman', 'Chase', NULL, NULL, NULL, NULL, NULL, 1, 1, 'yasmeen.dickinson@example.org', '2025-06-10 08:32:47', '$2y$12$6GjCUCtLYjqMvzHfqn0Doehor3CpaAFEJdrWDsrAgv8cyAqW4GhZG', NULL, NULL, 'xe6mKl3WTO', '2025-06-10 08:32:47', '2025-06-24 20:11:26', NULL),
(27, '027', 'Schinner Gillian', 'Schinner', 'Gillian', NULL, NULL, NULL, NULL, NULL, 1, 1, 'nayeli09@example.com', '2025-06-10 08:32:48', '$2y$12$4AVCgMVjPcgoC9WTehmaLODKZabHPoY4un1BB2rdUwYZi..9FORUK', NULL, NULL, 'tlylfvow0v', '2025-06-10 08:32:48', '2025-06-24 20:11:27', NULL),
(28, '028', 'Quitzon Luna', 'Quitzon', 'Luna', NULL, NULL, NULL, NULL, NULL, 1, 1, 'twatsica@example.com', '2025-06-10 08:32:48', '$2y$12$RWAbzvviKUBnMV3pDeDBm.je1.y0BMWZLVyLNrWHiZrFxAKVPUmM.', NULL, NULL, 'W8Mp4qvKZe', '2025-06-10 08:32:48', '2025-06-24 20:11:27', NULL),
(29, '029', 'Jones Alexandro', 'Jones', 'Alexandro', NULL, NULL, NULL, NULL, NULL, 1, 1, 'jerrell01@example.com', '2025-06-10 08:32:48', '$2y$12$PAAR8kDjEG2hx1F17Z6lkeTruXz6DAO4k2dOEzuTM2/QjPERb9AJy', NULL, NULL, 'wN6yKaQCGQ', '2025-06-10 08:32:48', '2025-06-24 20:11:27', NULL),
(30, '030', 'Bayer Toni', 'Bayer', 'Toni', NULL, NULL, NULL, NULL, NULL, 1, 1, 'reggie.schuppe@example.com', '2025-06-10 08:32:48', '$2y$12$liQo/pBM7Ar6VsmCTXY6/OtG/nwBaJ1VBqcS0PFEIr6/ldCVTDzXe', NULL, NULL, 'Xv6giE2qE7', '2025-06-10 08:32:48', '2025-06-24 20:11:28', NULL),
(31, '031', 'Torphy Mabel', 'Torphy', 'Mabel', NULL, NULL, NULL, NULL, NULL, 1, 1, 'sanford.dayana@example.org', '2025-06-10 08:32:49', '$2y$12$CsSCbB0ra7BF3l8ySP2c9uHTeIsNdsvHrizUaMW3mY4kUUBOJhew.', NULL, NULL, 'mSvC3NEWeI', '2025-06-10 08:32:49', '2025-06-24 20:11:28', NULL),
(32, '032', 'Homenick Lloyd', 'Homenick', 'Lloyd', NULL, NULL, NULL, NULL, NULL, 1, 1, 'lrowe@example.net', '2025-06-10 08:32:49', '$2y$12$Cz/HHBwYF47nNrJV5tkps.Z9LovLRQt7MTkJ2oHFLoQmGs/PtgxRW', NULL, NULL, 'ZSvIBvlpWT', '2025-06-10 08:32:49', '2025-06-24 20:11:29', NULL),
(33, '033', 'Cruickshank Lelah', 'Cruickshank', 'Lelah', NULL, NULL, NULL, NULL, NULL, 1, 1, 'rsawayn@example.org', '2025-06-10 08:32:49', '$2y$12$z7c0Xok6muoIgFgH.6i5M.qFR.4ytVmed1ujGn56zOsdgpM2tQy7a', NULL, NULL, 'SdnI7gAfkY', '2025-06-10 08:32:49', '2025-06-24 20:11:29', NULL),
(34, '034', 'Wolff Albin', 'Wolff', 'Albin', NULL, NULL, NULL, NULL, NULL, 1, 1, 'cchamplin@example.com', '2025-06-10 08:32:50', '$2y$12$HQeTe2WnBQOVkzXxSvkOLO8ypYnPUPznmfIAC9D/V.yS0zW3qZluC', NULL, NULL, 'Y3tgud3ayJ', '2025-06-10 08:32:50', '2025-06-24 20:11:30', NULL),
(35, '035', 'Murphy Abdullah', 'Murphy', 'Abdullah', NULL, NULL, NULL, NULL, NULL, 1, 1, 'joseph19@example.net', '2025-06-10 08:32:50', '$2y$12$jlWZyq1m3XCjTEQFk5RgDeSA2dddEvHSpx9c3VWURwRJtpp9L0YhK', NULL, NULL, 'q9Q2iNKQzm', '2025-06-10 08:32:50', '2025-06-24 20:11:30', NULL),
(36, '036', 'Bayer Barton', 'Bayer', 'Barton', NULL, NULL, NULL, NULL, NULL, 1, 1, 'lynch.alize@example.com', '2025-06-10 08:32:50', '$2y$12$8e/iomkvluY921TCuhFkJ.KX3LRxbmQNgtMrsm6YGK8ZJ9IvFPJsm', NULL, NULL, 'p1Atqobvao', '2025-06-10 08:32:50', '2025-06-24 20:11:31', NULL),
(37, '037', 'Keeling Elsie', 'Keeling', 'Elsie', NULL, NULL, NULL, NULL, NULL, 1, 1, 'rmuller@example.org', '2025-06-10 08:32:51', '$2y$12$XSu.JcbvxxJ00ZyHGL79peRiounS6YltEwq1AEC37sM.70c0YE55u', NULL, NULL, 'fFv87Dfwt7', '2025-06-10 08:32:51', '2025-06-24 20:11:31', NULL),
(39, '039', 'Nom Archiviste Prénoms Archiviste', 'Nom Archiviste', 'Prénoms Archiviste', NULL, NULL, 'Adresse Archiviste', '0167667062', NULL, 1, 1, 'archiviste@gmail.com', NULL, '$2y$12$WcghP3gwgubjJanU6.sYGeLx2.Uz2TIecCAyU1.IdpQdvQoJbvltu', NULL, NULL, NULL, '2025-06-24 19:42:49', '2025-06-24 20:11:32', NULL),
(43, '078', 'Nom Admin Prénom Admin', 'Nom Admin', 'Prénom Admin', '1980-01-01', 'Cityville', '123 Admin Street, Cityville', '7883', NULL, 1, 1, 'superadmin@gmail.com', NULL, '$2y$12$PBae7I4FVRBTVdOoHfQcJuIFsds8fQ5/f5lN/W6VU4xT9J6xuk8Ay', NULL, NULL, NULL, '2025-06-10 08:32:36', '2025-06-24 20:11:32', NULL),
(44, '079', 'Nom Numérisation Prénom Numérisation', 'Nom Numérisation', 'Prénom Numérisation', NULL, NULL, 'Adresse Numérisation', '0167667062', NULL, 1, 1, 'numerisation@gmail.com', NULL, '$2y$12$o0UUYCUnRF8ooyVBUJ7i3.fIWrDPczaHXiyqfUatBzR8JYBZzP4ee', NULL, NULL, NULL, '2025-06-24 19:56:31', '2025-06-24 20:11:32', NULL),
(45, '080', 'Nom Visisteur Prénom Visisteur', 'Nom Visisteur', 'Prénom Visisteur', NULL, NULL, 'Adresse visisteur', '0167667062', NULL, 1, 1, 'visiteur@gmail.com', NULL, '$2y$12$AteCkc0hyQPuTLQZKiPU.enXAHxqfHL9jTHvTZtl77AFuonJ.FkSG', NULL, NULL, NULL, '2025-06-24 19:57:54', '2025-06-24 20:11:33', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `user_settings`
--

DROP TABLE IF EXISTS `user_settings`;
CREATE TABLE IF NOT EXISTS `user_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `use_2FA` tinyint(1) NOT NULL DEFAULT '0',
  `accept_notification` tinyint(1) NOT NULL DEFAULT '0',
  `notification_list` text COLLATE utf8mb4_unicode_ci,
  `mode_2FA` enum('SMS','WHATSAPP','EMAIL') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_settings_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `user_settings`
--

INSERT INTO `user_settings` (`id`, `user_id`, `use_2FA`, `accept_notification`, `notification_list`, `mode_2FA`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 0, 0, NULL, 'SMS', '2025-06-10 08:32:36', '2025-06-10 08:32:36', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `verifications`
--

DROP TABLE IF EXISTS `verifications`;
CREATE TABLE IF NOT EXISTS `verifications` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('phone','email') COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sms` tinyint(1) NOT NULL DEFAULT '0',
  `whatsapp` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_dossier_id_foreign` FOREIGN KEY (`dossier_id`) REFERENCES `dossiers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_utilisateur_id_foreign` FOREIGN KEY (`utilisateur_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `documents_valide_par_foreign` FOREIGN KEY (`valide_par`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `dossiers`
--
ALTER TABLE `dossiers`
  ADD CONSTRAINT `dossiers_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `dossiers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `dossiers_regle_conservation_id_foreign` FOREIGN KEY (`regle_conservation_id`) REFERENCES `regle_conservations` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `journal_audits`
--
ALTER TABLE `journal_audits`
  ADD CONSTRAINT `journal_audits_document_id_foreign` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `journal_audits_utilisateur_id_foreign` FOREIGN KEY (`utilisateur_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_done_by_foreign` FOREIGN KEY (`done_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `metadonnees`
--
ALTER TABLE `metadonnees`
  ADD CONSTRAINT `metadonnees_document_id_foreign` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `user_settings`
--
ALTER TABLE `user_settings`
  ADD CONSTRAINT `user_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
