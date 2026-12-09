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
-- Base de données : `gestion_transport`
--

-- --------------------------------------------------------

--
-- Structure de la table `ligne`
--

CREATE TABLE `ligne` (
  `n_ligne` int(11) NOT NULL,
  `rang` int(11) NOT NULL,
  `gare` varchar(50) DEFAULT NULL,
  `longueur` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ligne`
--

INSERT INTO `ligne` (`n_ligne`, `rang`, `gare`, `longueur`) VALUES
(1, 1, 'Antananarivo', NULL),
(2, 1, 'Antsirabe', NULL),
(3, 1, 'Fianarantsoa', NULL),
(4, 1, 'Toamasina', NULL),
(5, 1, 'Moramanga', NULL),
(6, 1, 'Ambositra', NULL),
(7, 1, 'Ambatolampy', NULL),
(8, 1, 'Anjiro', NULL),
(9, 1, 'Brickaville', NULL),
(10, 1, 'Manakara', NULL),
(11, 1, 'Antananarivo', NULL),
(12, 1, 'Antsirabe', NULL),
(13, 1, 'Fianarantsoa', NULL),
(14, 1, 'Toamasina', NULL),
(15, 1, 'Moramanga', NULL),
(16, 1, 'Ambositra', NULL),
(17, 1, 'Ambatolampy', NULL),
(18, 1, 'Anjiro', NULL),
(19, 1, 'Brickaville', NULL),
(20, 1, 'Manakara', NULL),
(21, 1, 'Antananarivo', NULL),
(22, 1, 'Antsirabe', NULL),
(23, 1, 'Fianarantsoa', NULL),
(24, 1, 'Toamasina', NULL),
(25, 1, 'Moramanga', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `reseau`
--

CREATE TABLE `reseau` (
  `gare_origine` varchar(50) DEFAULT NULL,
  `gare_destination` varchar(50) DEFAULT NULL,
  `gare_suivante` varchar(50) DEFAULT NULL,
  `n_ligne` int(11) DEFAULT NULL,
  `distance` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `reseau`
--

INSERT INTO `reseau` (`gare_origine`, `gare_destination`, `gare_suivante`, `n_ligne`, `distance`) VALUES
('Antananarivo', 'Toamasina', 'Moramanga', 1, NULL),
('Antananarivo', 'Antsirabe', 'Ambatolampy', 2, NULL),
('Antsirabe', 'Fianarantsoa', 'Ambositra', 3, NULL),
('Toamasina', 'Antananarivo', 'Moramanga', 4, NULL),
('Moramanga', 'Toamasina', 'Brickaville', 5, NULL),
('Fianarantsoa', 'Antsirabe', 'Ambositra', 6, NULL),
('Ambositra', 'Fianarantsoa', 'Ambohimahasoa', 7, NULL),
('Antananarivo', 'Moramanga', 'Anjiro', 8, NULL),
('Moramanga', 'Antananarivo', 'Anjiro', 9, NULL),
('Toamasina', 'Moramanga', 'Brickaville', 10, NULL),
('Antsirabe', 'Antananarivo', 'Ambatolampy', 11, NULL),
('Fianarantsoa', 'Toamasina', 'Manakara', 12, NULL),
('Ambatolampy', 'Antsirabe', 'Antananarivo', 13, NULL),
('Brickaville', 'Toamasina', 'Moramanga', 14, NULL),
('Moramanga', 'Antsirabe', 'Anjiro', 15, NULL),
('Antananarivo', 'Fianarantsoa', 'Antsirabe', 16, NULL),
('Ambositra', 'Antsirabe', 'Fianarantsoa', 17, NULL),
('Toamasina', 'Fianarantsoa', 'Antananarivo', 18, NULL),
('Manakara', 'Fianarantsoa', 'Mananjary', 19, NULL),
('Antsirabe', 'Moramanga', 'Ambatolampy', 20, NULL),
('Anjiro', 'Moramanga', 'Antananarivo', 21, NULL),
('Ambohimahasoa', 'Fianarantsoa', 'Ambositra', 22, NULL),
('Mananjary', 'Manakara', 'Fianarantsoa', 23, NULL),
('Ambatolampy', 'Antananarivo', 'Antsirabe', 24, NULL),
('Brickaville', 'Moramanga', 'Toamasina', 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `trafic`
--

CREATE TABLE `trafic` (
  `n_train` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `jour` varchar(20) NOT NULL,
  `heure` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `trafic`
--

INSERT INTO `trafic` (`n_train`, `n_ligne`, `jour`, `heure`) VALUES
(1, 1, 'Lundi', NULL),
(2, 2, 'Mardi', NULL),
(3, 3, 'Mercredi', NULL),
(4, 4, 'Jeudi', NULL),
(5, 5, 'Vendredi', NULL),
(6, 6, 'Samedi', NULL),
(7, 7, 'Dimanche', NULL),
(8, 8, 'Lundi', NULL),
(9, 9, 'Mardi', NULL),
(10, 10, 'Mercredi', NULL),
(11, 11, 'Jeudi', NULL),
(12, 12, 'Vendredi', NULL),
(13, 13, 'Samedi', NULL),
(14, 14, 'Dimanche', NULL),
(15, 15, 'Lundi', NULL),
(16, 16, 'Mardi', NULL),
(17, 17, 'Mercredi', NULL),
(18, 18, 'Jeudi', NULL),
(19, 19, 'Vendredi', NULL),
(20, 20, 'Samedi', NULL),
(21, 21, 'Dimanche', NULL),
(22, 22, 'Lundi', NULL),
(23, 23, 'Mardi', NULL),
(24, 24, 'Mercredi', NULL),
(25, 25, 'Jeudi', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `train`
--

CREATE TABLE `train` (
  `n_train` int(11) NOT NULL,
  `n_wagon` int(11) DEFAULT NULL,
  `date_mise_service` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `train`
--

INSERT INTO `train` (`n_train`, `n_wagon`, `date_mise_service`) VALUES
(1, 1, NULL),
(2, 2, NULL),
(3, 3, NULL),
(4, 4, NULL),
(5, 5, NULL),
(6, 6, NULL),
(7, 7, NULL),
(8, 8, NULL),
(9, 9, NULL),
(10, 10, NULL),
(11, 11, NULL),
(12, 12, NULL),
(13, 13, NULL),
(14, 14, NULL),
(15, 15, NULL),
(16, 16, NULL),
(17, 17, NULL),
(18, 18, NULL),
(19, 19, NULL),
(20, 20, NULL),
(21, 21, NULL),
(22, 22, NULL),
(23, 23, NULL),
(24, 24, NULL),
(25, 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `transport`
--

CREATE TABLE `transport` (
  `client` varchar(50) DEFAULT NULL,
  `gare_origine` varchar(50) DEFAULT NULL,
  `gare_destination` varchar(50) DEFAULT NULL,
  `n_wagon` int(11) DEFAULT NULL,
  `type_marchandise` varchar(50) DEFAULT NULL,
  `poids_marchandise` decimal(10,2) DEFAULT NULL,
  `date_chargement` date DEFAULT NULL,
  `observation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `transport`
--

INSERT INTO `transport` (`client`, `gare_origine`, `gare_destination`, `n_wagon`, `type_marchandise`, `poids_marchandise`, `date_chargement`, `observation`) VALUES
('Client 1', 'Antananarivo', 'Toamasina', 1, 'Riz', 500.00, '2026-01-01', NULL),
('Client 2', 'Antsirabe', 'Fianarantsoa', 2, 'Ciment', 800.00, '2026-01-02', NULL),
('Client 3', 'Toamasina', 'Antananarivo', 3, 'Bois', 650.00, '2026-01-03', NULL),
('Client 4', 'Moramanga', 'Toamasina', 4, 'Riz', 700.00, '2026-01-04', NULL),
('Client 5', 'Antananarivo', 'Antsirabe', 5, 'Sucre', 450.00, '2026-01-05', NULL),
('Client 6', 'Fianarantsoa', 'Antsirabe', 6, 'Ciment', 900.00, '2026-01-06', NULL),
('Client 7', 'Toamasina', 'Moramanga', 7, 'Bois', 550.00, '2026-01-07', NULL),
('Client 8', 'Antsirabe', 'Antananarivo', 8, 'Riz', 600.00, '2026-01-08', NULL),
('Client 9', 'Moramanga', 'Antsirabe', 9, 'Sucre', 400.00, '2026-01-09', NULL),
('Client 10', 'Antananarivo', 'Toamasina', 10, 'Ciment', 750.00, '2026-01-10', NULL),
('Client 11', 'Toamasina', 'Fianarantsoa', 11, 'Bois', 620.00, '2026-01-11', NULL),
('Client 12', 'Antsirabe', 'Moramanga', 12, 'Riz', 580.00, '2026-01-12', NULL),
('Client 13', 'Fianarantsoa', 'Toamasina', 13, 'Sucre', 430.00, '2026-01-13', NULL),
('Client 14', 'Moramanga', 'Antananarivo', 14, 'Ciment', 850.00, '2026-01-14', NULL),
('Client 15', 'Antananarivo', 'Fianarantsoa', 15, 'Bois', 670.00, '2026-01-15', NULL),
('Client 16', 'Toamasina', 'Antsirabe', 16, 'Riz', 520.00, '2026-01-16', NULL),
('Client 17', 'Antsirabe', 'Toamasina', 17, 'Sucre', 460.00, '2026-01-17', NULL),
('Client 18', 'Fianarantsoa', 'Moramanga', 18, 'Ciment', 780.00, '2026-01-18', NULL),
('Client 19', 'Moramanga', 'Fianarantsoa', 19, 'Bois', 690.00, '2026-01-19', NULL),
('Client 20', 'Antananarivo', 'Moramanga', 20, 'Riz', 540.00, '2026-01-20', NULL),
('Client 21', 'Toamasina', 'Antananarivo', 21, 'Sucre', 410.00, '2026-01-21', NULL),
('Client 22', 'Antsirabe', 'Fianarantsoa', 22, 'Bois', 630.00, '2026-01-22', NULL),
('Client 23', 'Fianarantsoa', 'Antananarivo', 23, 'Ciment', 820.00, '2026-01-23', NULL),
('Client 24', 'Moramanga', 'Toamasina', 24, 'Riz', 570.00, '2026-01-24', NULL),
('Client 25', 'Antananarivo', 'Antsirabe', 25, 'Sucre', 440.00, '2026-01-25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `wagon`
--

CREATE TABLE `wagon` (
  `n_wagon` int(11) NOT NULL,
  `type_wagon` varchar(50) DEFAULT NULL,
  `poids_vide` decimal(10,2) DEFAULT NULL,
  `capacite` decimal(10,2) DEFAULT NULL,
  `etat` varchar(30) DEFAULT NULL,
  `gare` varchar(50) DEFAULT NULL,
  `remarque` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `wagon`
--

INSERT INTO `wagon` (`n_wagon`, `type_wagon`, `poids_vide`, `capacite`, `etat`, `gare`, `remarque`) VALUES
(1, 'Marchandise', 500.00, 1000.00, 'Bon', 'Antananarivo', NULL),
(2, 'Voyageur', 600.00, 1200.00, 'Bon', 'Toamasina', NULL),
(3, 'Marchandise', 550.00, 1100.00, 'Bon', 'Antsirabe', NULL),
(4, 'Voyageur', 650.00, 1300.00, 'Moyen', 'Fianarantsoa', NULL),
(5, 'Marchandise', 520.00, 1050.00, 'Bon', 'Moramanga', NULL),
(6, 'Voyageur', 610.00, 1250.00, 'Bon', 'Ambositra', NULL),
(7, 'Marchandise', 570.00, 1150.00, 'Moyen', 'Antananarivo', NULL),
(8, 'Voyageur', 630.00, 1280.00, 'Bon', 'Toamasina', NULL),
(9, 'Marchandise', 540.00, 1080.00, 'Bon', 'Antsirabe', NULL),
(10, 'Voyageur', 660.00, 1350.00, 'Bon', 'Fianarantsoa', NULL),
(11, 'Marchandise', 580.00, 1180.00, 'Moyen', 'Moramanga', NULL),
(12, 'Voyageur', 620.00, 1260.00, 'Bon', 'Ambositra', NULL),
(13, 'Marchandise', 530.00, 1070.00, 'Bon', 'Antananarivo', NULL),
(14, 'Voyageur', 640.00, 1320.00, 'Bon', 'Toamasina', NULL),
(15, 'Marchandise', 560.00, 1120.00, 'Moyen', 'Antsirabe', NULL),
(16, 'Voyageur', 670.00, 1380.00, 'Bon', 'Fianarantsoa', NULL),
(17, 'Marchandise', 590.00, 1190.00, 'Bon', 'Moramanga', NULL),
(18, 'Voyageur', 615.00, 1240.00, 'Bon', 'Ambositra', NULL),
(19, 'Marchandise', 545.00, 1090.00, 'Moyen', 'Antananarivo', NULL),
(20, 'Voyageur', 655.00, 1340.00, 'Bon', 'Toamasina', NULL),
(21, 'Marchandise', 575.00, 1160.00, 'Bon', 'Antsirabe', NULL),
(22, 'Voyageur', 625.00, 1270.00, 'Bon', 'Fianarantsoa', NULL),
(23, 'Marchandise', 535.00, 1060.00, 'Moyen', 'Moramanga', NULL),
(24, 'Voyageur', 645.00, 1330.00, 'Bon', 'Ambositra', NULL),
(25, 'Marchandise', 565.00, 1130.00, 'Bon', 'Antananarivo', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `ligne`
--
ALTER TABLE `ligne`
  ADD PRIMARY KEY (`n_ligne`,`rang`);

--
-- Index pour la table `trafic`
--
ALTER TABLE `trafic`
  ADD PRIMARY KEY (`n_train`,`n_ligne`,`jour`);

--
-- Index pour la table `train`
--
ALTER TABLE `train`
  ADD PRIMARY KEY (`n_train`);

--
-- Index pour la table `wagon`
--
ALTER TABLE `wagon`
  ADD PRIMARY KEY (`n_wagon`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
