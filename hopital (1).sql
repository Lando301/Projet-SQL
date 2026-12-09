-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 13:29
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `hopital`
--

-- --------------------------------------------------------

--
-- Structure de la table `chirurg`
--

CREATE TABLE `chirurg` (
  `code_ch` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `specialite` varchar(50) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chirurg`
--

INSERT INTO `chirurg` (`code_ch`, `nom`, `specialite`, `telephone`) VALUES
(1, 'Rakoto', 'Cardiologie', NULL),
(2, 'Rabe', 'Chirurgie generale', NULL),
(3, 'Rasoa', 'Pediatrie', NULL),
(4, 'Andry', 'Neurologie', NULL),
(5, 'Randria', 'Orthopedie', NULL),
(6, 'Rajaona', 'Cardiologie', NULL),
(7, 'Ranaivo', 'Ophtalmologie', NULL),
(8, 'Rakotoarisoa', 'Dermatologie', NULL),
(9, 'Ravelo', 'Pediatrie', NULL),
(10, 'Rasolofoniaina', 'Chirurgie generale', NULL),
(11, 'Rabeharisoa', 'Neurologie', NULL),
(12, 'Ramanana', 'Orthopedie', NULL),
(13, 'Rakotomalala', 'Cardiologie', NULL),
(14, 'Razanakoto', 'Ophtalmologie', NULL),
(15, 'Rajaonarison', 'Dermatologie', NULL),
(16, 'Ravelomanana', 'Pediatrie', NULL),
(17, 'Rasoanaivo', 'Neurologie', NULL),
(18, 'Rakotobe', 'Orthopedie', NULL),
(19, 'Randrianarisoa', 'Cardiologie', NULL),
(20, 'Razanadrakoto', 'Chirurgie generale', NULL),
(21, 'Rasolonjatovo', 'Ophtalmologie', NULL),
(22, 'Ratsimbazafy', 'Dermatologie', NULL),
(23, 'Rajaobelina', 'Pediatrie', NULL),
(24, 'Rakotondrabe', 'Neurologie', NULL),
(25, 'Randriamampionona', 'Orthopedie', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `malade`
--

CREATE TABLE `malade` (
  `code_mal` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `prenom` varchar(50) DEFAULT NULL,
  `adresse` varchar(100) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `malade`
--

INSERT INTO `malade` (`code_mal`, `nom`, `prenom`, `adresse`, `tel`, `email`) VALUES
(1, 'Rakoto', 'Jean', 'Fianarantsoa', '0340000001', NULL),
(2, 'Rabe', 'Paul', 'Antananarivo', '0340000002', NULL),
(3, 'Rasoa', 'Marie', 'Toliara', '0340000003', NULL),
(4, 'Andry', 'Hery', 'Toamasina', '0340000004', NULL),
(5, 'Randria', 'Lova', 'Mahajanga', '0340000005', NULL),
(6, 'Rajaona', 'Mamy', 'Fianarantsoa', '0340000006', NULL),
(7, 'Ranaivo', 'Solo', 'Antsirabe', '0340000007', NULL),
(8, 'Rakotoarisoa', 'Fara', 'Antananarivo', '0340000008', NULL),
(9, 'Ravelo', 'Nina', 'Toliara', '0340000009', NULL),
(10, 'Rasolofoniaina', 'Tiana', 'Fianarantsoa', '0340000010', NULL),
(11, 'Rabeharisoa', 'Mickael', 'Toamasina', '0340000011', NULL),
(12, 'Ramanana', 'Hanta', 'Antsirabe', '0340000012', NULL),
(13, 'Rakotomalala', 'Faly', 'Mahajanga', '0340000013', NULL),
(14, 'Razanakoto', 'Miora', 'Fianarantsoa', '0340000014', NULL),
(15, 'Rajaonarison', 'Solofo', 'Antananarivo', '0340000015', NULL),
(16, 'Ravelomanana', 'Aina', 'Toliara', '0340000016', NULL),
(17, 'Rasoanaivo', 'Lanto', 'Toamasina', '0340000017', NULL),
(18, 'Rakotobe', 'Feno', 'Antsirabe', '0340000018', NULL),
(19, 'Randrianarisoa', 'Mialy', 'Mahajanga', '0340000019', NULL),
(20, 'Razanadrakoto', 'Hery', 'Fianarantsoa', '0340000020', NULL),
(21, 'Rasolonjatovo', 'Mamy', 'Antananarivo', '0340000021', NULL),
(22, 'Ratsimbazafy', 'Lina', 'Toliara', '0340000022', NULL),
(23, 'Rajaobelina', 'Tovo', 'Toamasina', '0340000023', NULL),
(24, 'Rakotondrabe', 'Noro', 'Antsirabe', '0340000024', NULL),
(25, 'Randriamampionona', 'Koto', 'Mahajanga', '0340000025', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `occupe`
--

CREATE TABLE `occupe` (
  `code_mal` int(11) NOT NULL,
  `date_deb` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `num_lit` int(11) DEFAULT NULL,
  `observation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `occupe`
--

INSERT INTO `occupe` (`code_mal`, `date_deb`, `date_fin`, `num_lit`, `observation`) VALUES
(1, '2026-01-01', '2026-01-05', 101, NULL),
(2, '2026-01-02', '2026-01-06', 102, NULL),
(3, '2026-01-03', '2026-01-07', 103, NULL),
(4, '2026-01-04', '2026-01-08', 104, NULL),
(5, '2026-01-05', '2026-01-09', 105, NULL),
(6, '2026-01-06', '2026-01-10', 106, NULL),
(7, '2026-01-07', '2026-01-11', 107, NULL),
(8, '2026-01-08', '2026-01-12', 108, NULL),
(9, '2026-01-09', '2026-01-13', 109, NULL),
(10, '2026-01-10', '2026-01-14', 110, NULL),
(11, '2026-01-11', '2026-01-15', 111, NULL),
(12, '2026-01-12', '2026-01-16', 112, NULL),
(13, '2026-01-13', '2026-01-17', 113, NULL),
(14, '2026-01-14', '2026-01-18', 114, NULL),
(15, '2026-01-15', '2026-01-19', 115, NULL),
(16, '2026-01-16', '2026-01-20', 116, NULL),
(17, '2026-01-17', '2026-01-21', 117, NULL),
(18, '2026-01-18', '2026-01-22', 118, NULL),
(19, '2026-01-19', '2026-01-23', 119, NULL),
(20, '2026-01-20', '2026-01-24', 120, NULL),
(21, '2026-01-21', '2026-01-25', 121, NULL),
(22, '2026-01-22', '2026-01-26', 122, NULL),
(23, '2026-01-23', '2026-01-27', 123, NULL),
(24, '2026-01-24', '2026-01-28', 124, NULL),
(25, '2026-01-25', '2026-01-29', 125, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `opere`
--

CREATE TABLE `opere` (
  `code_ch` int(11) NOT NULL,
  `code_mal` int(11) NOT NULL,
  `date_op` date NOT NULL,
  `nature` varchar(100) DEFAULT NULL,
  `heure` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `opere`
--

INSERT INTO `opere` (`code_ch`, `code_mal`, `date_op`, `nature`, `heure`) VALUES
(1, 1, '2026-01-01', 'Appendicectomie', '08:00:00'),
(2, 2, '2026-01-02', 'Chirurgie generale', '09:00:00'),
(3, 3, '2026-01-03', 'Operation pediatrique', '10:00:00'),
(4, 4, '2026-01-04', 'Neurochirurgie', '11:00:00'),
(5, 5, '2026-01-05', 'Orthopedie', '08:30:00'),
(6, 6, '2026-01-06', 'Chirurgie cardiaque', '09:30:00'),
(7, 7, '2026-01-07', 'Operation oculaire', '10:30:00'),
(8, 8, '2026-01-08', 'Dermatologie', '11:30:00'),
(9, 9, '2026-01-09', 'Chirurgie generale', '08:00:00'),
(10, 10, '2026-01-10', 'Appendicectomie', '09:00:00'),
(11, 11, '2026-01-11', 'Neurochirurgie', '10:00:00'),
(12, 12, '2026-01-12', 'Orthopedie', '11:00:00'),
(13, 13, '2026-01-13', 'Chirurgie cardiaque', '08:30:00'),
(14, 14, '2026-01-14', 'Operation oculaire', '09:30:00'),
(15, 15, '2026-01-15', 'Dermatologie', '10:30:00'),
(16, 16, '2026-01-16', 'Operation pediatrique', '11:30:00'),
(17, 17, '2026-01-17', 'Neurochirurgie', '08:00:00'),
(18, 18, '2026-01-18', 'Orthopedie', '09:00:00'),
(19, 19, '2026-01-19', 'Chirurgie cardiaque', '10:00:00'),
(20, 20, '2026-01-20', 'Chirurgie generale', '11:00:00'),
(21, 21, '2026-01-21', 'Operation oculaire', '08:30:00'),
(22, 22, '2026-01-22', 'Dermatologie', '09:30:00'),
(23, 23, '2026-01-23', 'Operation pediatrique', '10:30:00'),
(24, 24, '2026-01-24', 'Neurochirurgie', '11:30:00'),
(25, 25, '2026-01-25', 'Orthopedie', '08:00:00');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `chirurg`
--
ALTER TABLE `chirurg`
  ADD PRIMARY KEY (`code_ch`);

--
-- Index pour la table `malade`
--
ALTER TABLE `malade`
  ADD PRIMARY KEY (`code_mal`);

--
-- Index pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD PRIMARY KEY (`code_mal`,`date_deb`);

--
-- Index pour la table `opere`
--
ALTER TABLE `opere`
  ADD PRIMARY KEY (`code_ch`,`code_mal`,`date_op`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
