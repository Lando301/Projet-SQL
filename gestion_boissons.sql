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
-- Base de données : `gestion_boissons`
--

-- --------------------------------------------------------

--
-- Structure de la table `boisson`
--

CREATE TABLE `boisson` (
  `n_bois` int(11) NOT NULL,
  `origine` varchar(50) DEFAULT NULL,
  `date_fab` date DEFAULT NULL,
  `concentration` decimal(5,2) DEFAULT NULL,
  `marque` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `boisson`
--

INSERT INTO `boisson` (`n_bois`, `origine`, `date_fab`, `concentration`, `marque`) VALUES
(1, 'Madagascar', '2026-01-01', 5.00, NULL),
(2, 'France', '2026-01-02', 2.50, NULL),
(3, 'Italie', '2026-01-03', 4.00, NULL),
(4, 'Allemagne', '2026-01-04', 3.50, NULL),
(5, 'Madagascar', '2026-01-05', 6.00, NULL),
(6, 'Espagne', '2026-01-06', 2.00, NULL),
(7, 'Bresil', '2026-01-07', 5.50, NULL),
(8, 'Chine', '2026-01-08', 1.50, NULL),
(9, 'Japon', '2026-01-09', 3.00, NULL),
(10, 'Inde', '2026-01-10', 4.50, NULL),
(11, 'Madagascar', '2026-01-11', 7.00, NULL),
(12, 'France', '2026-01-12', 2.00, NULL),
(13, 'Italie', '2026-01-13', 3.50, NULL),
(14, 'Espagne', '2026-01-14', 5.00, NULL),
(15, 'Bresil', '2026-01-15', 4.00, NULL),
(16, 'Chine', '2026-01-16', 1.00, NULL),
(17, 'Japon', '2026-01-17', 2.50, NULL),
(18, 'Inde', '2026-01-18', 6.50, NULL),
(19, 'Madagascar', '2026-01-19', 5.00, NULL),
(20, 'France', '2026-01-20', 3.00, NULL),
(21, 'Allemagne', '2026-01-21', 4.50, NULL),
(22, 'Italie', '2026-01-22', 2.00, NULL),
(23, 'Espagne', '2026-01-23', 5.50, NULL),
(24, 'Bresil', '2026-01-24', 3.50, NULL),
(25, 'Madagascar', '2026-01-25', 6.00, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `bus`
--

CREATE TABLE `bus` (
  `n_buv` int(11) NOT NULL,
  `n_bois` int(11) NOT NULL,
  `quantite` int(11) DEFAULT NULL,
  `observation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `bus`
--

INSERT INTO `bus` (`n_buv`, `n_bois`, `quantite`, `observation`) VALUES
(1, 1, 5, NULL),
(2, 2, 3, NULL),
(3, 3, 4, NULL),
(4, 4, 2, NULL),
(5, 5, 6, NULL),
(6, 6, 3, NULL),
(7, 7, 5, NULL),
(8, 8, 4, NULL),
(9, 9, 2, NULL),
(10, 10, 7, NULL),
(11, 11, 3, NULL),
(12, 12, 5, NULL),
(13, 13, 4, NULL),
(14, 14, 6, NULL),
(15, 15, 2, NULL),
(16, 16, 3, NULL),
(17, 17, 5, NULL),
(18, 18, 4, NULL),
(19, 19, 6, NULL),
(20, 20, 3, NULL),
(21, 21, 2, NULL),
(22, 22, 5, NULL),
(23, 23, 4, NULL),
(24, 24, 3, NULL),
(25, 25, 6, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `buveur`
--

CREATE TABLE `buveur` (
  `n_buv` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `adresse` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `buveur`
--

INSERT INTO `buveur` (`n_buv`, `nom`, `adresse`, `telephone`) VALUES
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

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `boisson`
--
ALTER TABLE `boisson`
  ADD PRIMARY KEY (`n_bois`);

--
-- Index pour la table `bus`
--
ALTER TABLE `bus`
  ADD PRIMARY KEY (`n_buv`,`n_bois`),
  ADD KEY `n_bois` (`n_bois`);

--
-- Index pour la table `buveur`
--
ALTER TABLE `buveur`
  ADD PRIMARY KEY (`n_buv`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `bus`
--
ALTER TABLE `bus`
  ADD CONSTRAINT `bus_ibfk_1` FOREIGN KEY (`n_buv`) REFERENCES `buveur` (`n_buv`),
  ADD CONSTRAINT `bus_ibfk_2` FOREIGN KEY (`n_bois`) REFERENCES `boisson` (`n_bois`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
