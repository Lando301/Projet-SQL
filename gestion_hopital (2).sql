-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 13:28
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
-- Base de données : `gestion_hopital`
--

-- --------------------------------------------------------

--
-- Structure de la table `chirurg`
--

CREATE TABLE `chirurg` (
  `code_ch` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `specialite` varchar(100) DEFAULT NULL,
  `experence_annees` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `chirurg`
--

INSERT INTO `chirurg` (`code_ch`, `nom`, `specialite`, `experence_annees`) VALUES
(101, 'Rakoto', 'Chirurgie generale', NULL),
(102, 'Rabe', 'Cardiologie', NULL),
(103, 'Rasoa', 'Neurologie', NULL),
(104, 'Andria', 'Chirurgie digestive', NULL),
(105, 'Randria', 'Pediatrie', NULL),
(106, 'Rajaon', 'Orthopedie', NULL),
(107, 'Razanaka', 'Ophtalmologie', NULL),
(108, 'Raharisoa', 'Cardiologie', NULL),
(109, 'Raveloson', 'Chirurgie generale', NULL),
(110, 'Rajaobelina', 'Dermatologie', NULL),
(111, 'Rakotomalala', 'Neurologie', NULL),
(112, 'Rasoanaivo', 'Pediatrie', NULL),
(113, 'Ranaivo', 'Orthopedie', NULL),
(114, 'Rabeharisoa', 'Chirurgie digestive', NULL),
(115, 'Randrianasolo', 'Cardiologie', NULL),
(116, 'Rajaonarivelo', 'Ophtalmologie', NULL),
(117, 'Rakotobe', 'Chirurgie generale', NULL),
(118, 'Rasoazanany', 'Dermatologie', NULL),
(119, 'Raharimanana', 'Neurologie', NULL),
(120, 'Ravelomanana', 'Pediatrie', NULL),
(121, 'Andriamihaja', 'Orthopedie', NULL),
(122, 'Razanadrakoto', 'Cardiologie', NULL),
(123, 'Rakotonirina', 'Chirurgie digestive', NULL),
(124, 'Rajaonarison', 'Ophtalmologie', NULL),
(125, 'Randriamampionona', 'Chirurgie generale', NULL);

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
(2, 'Rabe', 'Marie', 'Antananarivo', '0340000002', NULL),
(3, 'Rasoa', 'Paul', 'Toamasina', '0340000003', NULL),
(4, 'Andria', 'Luc', 'Mahajanga', '0340000004', NULL),
(5, 'Randria', 'Julie', 'Toliara', '0340000005', NULL),
(6, 'Rajaon', 'Marc', 'Fianarantsoa', '0340000006', NULL),
(7, 'Razanaka', 'Anna', 'Antsirabe', '0340000007', NULL),
(8, 'Raharisoa', 'Pauline', 'Antananarivo', '0340000008', NULL),
(9, 'Raveloson', 'David', 'Toamasina', '0340000009', NULL),
(10, 'Rajaobelina', 'Nina', 'Fianarantsoa', '0340000010', NULL),
(11, 'Rakotomalala', 'Eric', 'Antsirabe', '0340000011', NULL),
(12, 'Rasoanaivo', 'Lina', 'Toliara', '0340000012', NULL),
(13, 'Ranaivo', 'Mickael', 'Mahajanga', '0340000013', NULL),
(14, 'Rabeharisoa', 'Elise', 'Fianarantsoa', '0340000014', NULL),
(15, 'Randrianasolo', 'Kevin', 'Antananarivo', '0340000015', NULL),
(16, 'Rajaonarivelo', 'Sarah', 'Toamasina', '0340000016', NULL),
(17, 'Rakotobe', 'Daniel', 'Fianarantsoa', '0340000017', NULL),
(18, 'Rasoazanany', 'Mia', 'Antsirabe', '0340000018', NULL),
(19, 'Raharimanana', 'Lucas', 'Toliara', '0340000019', NULL),
(20, 'Ravelomanana', 'Eva', 'Mahajanga', '0340000020', NULL),
(21, 'Andriamihaja', 'Noah', 'Antananarivo', '0340000021', NULL),
(22, 'Razanadrakoto', 'Lova', 'Fianarantsoa', '0340000022', NULL),
(23, 'Rakotonirina', 'Mamy', 'Toamasina', '0340000023', NULL),
(24, 'Rajaonarison', 'Fara', 'Antsirabe', '0340000024', NULL),
(25, 'Randriamampionona', 'Tiana', 'Toliara', '0340000025', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `occupe`
--

CREATE TABLE `occupe` (
  `code_mal` int(11) NOT NULL,
  `date_deb` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `num_lit` varchar(10) DEFAULT NULL,
  `statut` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `occupe`
--

INSERT INTO `occupe` (`code_mal`, `date_deb`, `date_fin`, `num_lit`, `statut`) VALUES
(1, '2026-01-01', '2026-01-05', 'L01', NULL),
(2, '2026-01-02', '2026-01-06', 'L02', NULL),
(3, '2026-01-03', '2026-01-07', 'L03', NULL),
(4, '2026-01-04', '2026-01-08', 'L04', NULL),
(5, '2026-01-05', '2026-01-09', 'L05', NULL),
(6, '2026-01-06', '2026-01-10', 'L06', NULL),
(7, '2026-01-07', '2026-01-11', 'L07', NULL),
(8, '2026-01-08', '2026-01-12', 'L08', NULL),
(9, '2026-01-09', '2026-01-13', 'L09', NULL),
(10, '2026-01-10', '2026-01-14', 'L10', NULL),
(11, '2026-01-11', '2026-01-15', 'L11', NULL),
(12, '2026-01-12', '2026-01-16', 'L12', NULL),
(13, '2026-01-13', '2026-01-17', 'L13', NULL),
(14, '2026-01-14', '2026-01-18', 'L14', NULL),
(15, '2026-01-15', '2026-01-19', 'L15', NULL),
(16, '2026-01-16', '2026-01-20', 'L16', NULL),
(17, '2026-01-17', '2026-01-21', 'L17', NULL),
(18, '2026-01-18', '2026-01-22', 'L18', NULL),
(19, '2026-01-19', '2026-01-23', 'L19', NULL),
(20, '2026-01-20', '2026-01-24', 'L20', NULL),
(21, '2026-01-21', '2026-01-25', 'L21', NULL),
(22, '2026-01-22', '2026-01-26', 'L22', NULL),
(23, '2026-01-23', '2026-01-27', 'L23', NULL),
(24, '2026-01-24', '2026-01-28', 'L24', NULL),
(25, '2026-01-25', '2026-01-29', 'L25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `opere`
--

CREATE TABLE `opere` (
  `code_ch` int(11) NOT NULL,
  `code_mal` int(11) NOT NULL,
  `date_op` date NOT NULL,
  `nature` varchar(100) DEFAULT NULL,
  `heure` time NOT NULL,
  `observation` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `opere`
--

INSERT INTO `opere` (`code_ch`, `code_mal`, `date_op`, `nature`, `heure`, `observation`) VALUES
(101, 1, '2026-02-01', 'Appendicectomie', '08:00:00', NULL),
(102, 2, '2026-02-02', 'Operation cardiaque', '09:00:00', NULL),
(103, 3, '2026-02-03', 'Operation neurologique', '10:00:00', NULL),
(104, 4, '2026-02-04', 'Chirurgie digestive', '11:00:00', NULL),
(105, 5, '2026-02-05', 'Operation pediatrique', '08:30:00', NULL),
(106, 6, '2026-02-06', 'Chirurgie orthopedique', '09:30:00', NULL),
(107, 7, '2026-02-07', 'Operation des yeux', '10:30:00', NULL),
(108, 8, '2026-02-08', 'Operation cardiaque', '11:30:00', NULL),
(109, 9, '2026-02-09', 'Appendicectomie', '08:00:00', NULL),
(110, 10, '2026-02-10', 'Chirurgie dermatologique', '09:00:00', NULL),
(111, 11, '2026-02-11', 'Operation neurologique', '10:00:00', NULL),
(112, 12, '2026-02-12', 'Operation pediatrique', '11:00:00', NULL),
(113, 13, '2026-02-13', 'Chirurgie orthopedique', '08:30:00', NULL),
(114, 14, '2026-02-14', 'Chirurgie digestive', '09:30:00', NULL),
(115, 15, '2026-02-15', 'Operation cardiaque', '10:30:00', NULL),
(116, 16, '2026-02-16', 'Operation des yeux', '11:30:00', NULL),
(117, 17, '2026-02-17', 'Appendicectomie', '08:00:00', NULL),
(118, 18, '2026-02-18', 'Chirurgie dermatologique', '09:00:00', NULL),
(119, 19, '2026-02-19', 'Operation neurologique', '10:00:00', NULL),
(120, 20, '2026-02-20', 'Operation pediatrique', '11:00:00', NULL),
(121, 21, '2026-02-21', 'Chirurgie orthopedique', '08:30:00', NULL),
(122, 22, '2026-02-22', 'Operation cardiaque', '09:30:00', NULL),
(123, 23, '2026-02-23', 'Chirurgie digestive', '10:30:00', NULL),
(124, 24, '2026-02-24', 'Operation des yeux', '11:30:00', NULL),
(125, 25, '2026-02-25', 'Appendicectomie', '08:00:00', NULL);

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
  ADD PRIMARY KEY (`code_ch`,`code_mal`,`date_op`,`heure`),
  ADD KEY `code_mal` (`code_mal`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD CONSTRAINT `occupe_ibfk_1` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);

--
-- Contraintes pour la table `opere`
--
ALTER TABLE `opere`
  ADD CONSTRAINT `opere_ibfk_1` FOREIGN KEY (`code_ch`) REFERENCES `chirurg` (`code_ch`),
  ADD CONSTRAINT `opere_ibfk_2` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
