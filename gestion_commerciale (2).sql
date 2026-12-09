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
-- Base de données : `gestion_commerciale`
--

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `n_art` int(11) NOT NULL,
  `nom_art` varchar(50) DEFAULT NULL,
  `prix_achat_art` decimal(10,2) DEFAULT NULL,
  `prix_vente_art` decimal(10,2) DEFAULT NULL,
  `poids_art` decimal(8,2) DEFAULT NULL,
  `coul_art` varchar(30) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`n_art`, `nom_art`, `prix_achat_art`, `prix_vente_art`, `poids_art`, `coul_art`, `description`) VALUES
(1, 'Riz', 2500.00, 3000.00, 1.00, 'Blanc', NULL),
(2, 'Sucre', 3000.00, 3500.00, 1.00, 'Blanc', NULL),
(3, 'Huile', 5000.00, 6000.00, 1.00, 'Jaune', NULL),
(4, 'Savon', 1500.00, 2000.00, 0.25, 'Blanc', NULL),
(5, 'Cahier', 2000.00, 2500.00, 0.30, 'Bleu', NULL),
(6, 'Stylo', 500.00, 800.00, 0.02, 'Noir', NULL),
(7, 'Crayon', 300.00, 500.00, 0.02, 'Jaune', NULL),
(8, 'Farine', 2500.00, 3000.00, 1.00, 'Blanc', NULL),
(9, 'Lait', 4000.00, 4500.00, 1.00, 'Blanc', NULL),
(10, 'Cafe', 6000.00, 7000.00, 0.50, 'Marron', NULL),
(11, 'The', 3500.00, 4000.00, 0.25, 'Vert', NULL),
(12, 'Sel', 1000.00, 1500.00, 1.00, 'Blanc', NULL),
(13, 'Pate', 2000.00, 2500.00, 0.50, 'Jaune', NULL),
(14, 'Biscuit', 1500.00, 2000.00, 0.20, 'Marron', NULL),
(15, 'Eau', 500.00, 800.00, 1.00, 'Transparent', NULL),
(16, 'Sucre vanille', 2500.00, 3000.00, 0.10, 'Blanc', NULL),
(17, 'Chocolat', 3000.00, 4000.00, 0.20, 'Marron', NULL),
(18, 'Jus', 2000.00, 2500.00, 1.00, 'Orange', NULL),
(19, 'Riz rouge', 3000.00, 3500.00, 1.00, 'Rouge', NULL),
(20, 'Haricot', 4000.00, 4500.00, 1.00, 'Rouge', NULL),
(21, 'Lentille', 3500.00, 4000.00, 1.00, 'Orange', NULL),
(22, 'Confiture', 5000.00, 6000.00, 0.50, 'Rouge', NULL),
(23, 'Miel', 7000.00, 8000.00, 0.50, 'Jaune', NULL),
(24, 'Vinaigre', 2500.00, 3000.00, 1.00, 'Transparent', NULL),
(25, 'Moutarde', 3000.00, 3500.00, 0.25, 'Jaune', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `n_cl` int(11) NOT NULL,
  `nom_cl` varchar(50) DEFAULT NULL,
  `adresse_cl` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`n_cl`, `nom_cl`, `adresse_cl`, `email`) VALUES
(1, 'Rakoto', 'Antananarivo', NULL),
(2, 'Rabe', 'Fianarantsoa', NULL),
(3, 'Rasoa', 'Toamasina', NULL),
(4, 'Ranaivo', 'Mahajanga', NULL),
(5, 'Rajaona', 'Antsirabe', NULL),
(6, 'Rasoanaivo', 'Toliara', NULL),
(7, 'Randria', 'Ambositra', NULL),
(8, 'Razanakoto', 'Moramanga', NULL),
(9, 'Rakotomalala', 'Manakara', NULL),
(10, 'Ravelo', 'Sambava', NULL),
(11, 'Raharisoa', 'Antananarivo', NULL),
(12, 'Rafiringa', 'Fianarantsoa', NULL),
(13, 'Raveloson', 'Toamasina', NULL),
(14, 'Rajaobelina', 'Mahajanga', NULL),
(15, 'Rasendry', 'Antsirabe', NULL),
(16, 'Rasolofoniaina', 'Toliara', NULL),
(17, 'Ramiandrasoa', 'Ambositra', NULL),
(18, 'Rakotobe', 'Moramanga', NULL),
(19, 'Rasoazanany', 'Manakara', NULL),
(20, 'Ratsimba', 'Sambava', NULL),
(21, 'Ramanantsoa', 'Antananarivo', NULL),
(22, 'Ravaka', 'Fianarantsoa', NULL),
(23, 'Rafalimanana', 'Toamasina', NULL),
(24, 'Rasolo', 'Mahajanga', NULL),
(25, 'Razanadrakoto', 'Antsirabe', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `n_cde` int(11) NOT NULL,
  `n_cl` int(11) DEFAULT NULL,
  `date_cde` date DEFAULT NULL,
  `n_four` int(11) DEFAULT NULL,
  `observation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`n_cde`, `n_cl`, `date_cde`, `n_four`, `observation`) VALUES
(1, 1, '2026-01-01', 1, NULL),
(2, 2, '2026-01-02', 2, NULL),
(3, 3, '2026-01-03', 3, NULL),
(4, 4, '2026-01-04', 4, NULL),
(5, 5, '2026-01-05', 5, NULL),
(6, 6, '2026-01-06', 6, NULL),
(7, 7, '2026-01-07', 7, NULL),
(8, 8, '2026-01-08', 8, NULL),
(9, 9, '2026-01-09', 9, NULL),
(10, 10, '2026-01-10', 10, NULL),
(11, 11, '2026-01-11', 11, NULL),
(12, 12, '2026-01-12', 12, NULL),
(13, 13, '2026-01-13', 13, NULL),
(14, 14, '2026-01-14', 14, NULL),
(15, 15, '2026-01-15', 15, NULL),
(16, 16, '2026-01-16', 16, NULL),
(17, 17, '2026-01-17', 17, NULL),
(18, 18, '2026-01-18', 18, NULL),
(19, 19, '2026-01-19', 19, NULL),
(20, 20, '2026-01-20', 20, NULL),
(21, 21, '2026-01-21', 21, NULL),
(22, 22, '2026-01-22', 22, NULL),
(23, 23, '2026-01-23', 23, NULL),
(24, 24, '2026-01-24', 24, NULL),
(25, 25, '2026-01-25', 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

CREATE TABLE `fournisseur` (
  `n_four` int(11) NOT NULL,
  `nom_four` varchar(50) DEFAULT NULL,
  `adresse_four` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`n_four`, `nom_four`, `adresse_four`, `telephone`) VALUES
(1, 'Fournisseur A', 'Antananarivo', NULL),
(2, 'Fournisseur B', 'Fianarantsoa', NULL),
(3, 'Fournisseur C', 'Toamasina', NULL),
(4, 'Fournisseur D', 'Mahajanga', NULL),
(5, 'Fournisseur E', 'Antsirabe', NULL),
(6, 'Fournisseur F', 'Toliara', NULL),
(7, 'Fournisseur G', 'Ambositra', NULL),
(8, 'Fournisseur H', 'Moramanga', NULL),
(9, 'Fournisseur I', 'Manakara', NULL),
(10, 'Fournisseur J', 'Sambava', NULL),
(11, 'Fournisseur K', 'Antananarivo', NULL),
(12, 'Fournisseur L', 'Fianarantsoa', NULL),
(13, 'Fournisseur M', 'Toamasina', NULL),
(14, 'Fournisseur N', 'Mahajanga', NULL),
(15, 'Fournisseur O', 'Antsirabe', NULL),
(16, 'Fournisseur P', 'Toliara', NULL),
(17, 'Fournisseur Q', 'Ambositra', NULL),
(18, 'Fournisseur R', 'Moramanga', NULL),
(19, 'Fournisseur S', 'Manakara', NULL),
(20, 'Fournisseur T', 'Sambava', NULL),
(21, 'Fournisseur U', 'Antananarivo', NULL),
(22, 'Fournisseur V', 'Fianarantsoa', NULL),
(23, 'Fournisseur W', 'Toamasina', NULL),
(24, 'Fournisseur X', 'Mahajanga', NULL),
(25, 'Fournisseur Y', 'Antsirabe', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ligne_cde`
--

CREATE TABLE `ligne_cde` (
  `n_cde` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `n_art` int(11) DEFAULT NULL,
  `qte_cde` int(11) DEFAULT NULL,
  `remise` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ligne_cde`
--

INSERT INTO `ligne_cde` (`n_cde`, `n_ligne`, `n_art`, `qte_cde`, `remise`) VALUES
(1, 1, 1, 5, NULL),
(2, 1, 2, 10, NULL),
(3, 1, 3, 4, NULL),
(4, 1, 4, 8, NULL),
(5, 1, 5, 12, NULL),
(6, 1, 6, 15, NULL),
(7, 1, 7, 20, NULL),
(8, 1, 8, 6, NULL),
(9, 1, 9, 9, NULL),
(10, 1, 10, 3, NULL),
(11, 1, 11, 7, NULL),
(12, 1, 12, 11, NULL),
(13, 1, 13, 13, NULL),
(14, 1, 14, 5, NULL),
(15, 1, 15, 10, NULL),
(16, 1, 16, 4, NULL),
(17, 1, 17, 8, NULL),
(18, 1, 18, 12, NULL),
(19, 1, 19, 15, NULL),
(20, 1, 20, 20, NULL),
(21, 1, 21, 6, NULL),
(22, 1, 22, 9, NULL),
(23, 1, 23, 3, NULL),
(24, 1, 24, 7, NULL),
(25, 1, 25, 11, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`n_art`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`n_cl`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`n_cde`),
  ADD KEY `n_cl` (`n_cl`),
  ADD KEY `n_four` (`n_four`);

--
-- Index pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  ADD PRIMARY KEY (`n_four`);

--
-- Index pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD PRIMARY KEY (`n_cde`,`n_ligne`),
  ADD KEY `n_art` (`n_art`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`n_cl`) REFERENCES `client` (`n_cl`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`n_four`) REFERENCES `fournisseur` (`n_four`);

--
-- Contraintes pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD CONSTRAINT `ligne_cde_ibfk_1` FOREIGN KEY (`n_cde`) REFERENCES `commande` (`n_cde`),
  ADD CONSTRAINT `ligne_cde_ibfk_2` FOREIGN KEY (`n_art`) REFERENCES `article` (`n_art`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
