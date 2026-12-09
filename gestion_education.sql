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
-- Base de données : `gestion_education`
--

-- --------------------------------------------------------

--
-- Structure de la table `affectation`
--

CREATE TABLE `affectation` (
  `nom_et` varchar(50) NOT NULL,
  `groupe` varchar(30) NOT NULL,
  `date_affectation` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `affectation`
--

INSERT INTO `affectation` (`nom_et`, `groupe`, `date_affectation`) VALUES
('Aina', 'G5', NULL),
('Ando', 'G5', NULL),
('Fanja', 'G2', NULL),
('Fetra', 'G4', NULL),
('Hanta', 'G4', NULL),
('Hasina', 'G2', NULL),
('Hery', 'G3', NULL),
('Lova', 'G5', NULL),
('Mamy', 'G3', NULL),
('Miora', 'G4', NULL),
('Nantenaina', 'G4', NULL),
('Njaka', 'G1', NULL),
('Ony', 'G3', NULL),
('Rabe', 'G2', NULL),
('Rakoto', 'G1', NULL),
('Ranaivo', 'G2', NULL),
('Rasoa', 'G1', NULL),
('Ravaka', 'G3', NULL),
('Rija', 'G1', NULL),
('Sitraka', 'G2', NULL),
('Solo', 'G3', NULL),
('Tahina', 'G5', NULL),
('Tiana', 'G5', NULL),
('Toky', 'G1', NULL),
('Voahirana', 'G4', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `emploi_temps`
--

CREATE TABLE `emploi_temps` (
  `nom_ens` varchar(50) DEFAULT NULL,
  `groupe` varchar(30) DEFAULT NULL,
  `matiere` varchar(50) DEFAULT NULL,
  `salle` varchar(30) DEFAULT NULL,
  `jour` varchar(20) DEFAULT NULL,
  `heure` time DEFAULT NULL,
  `activite_pedag` varchar(50) DEFAULT NULL,
  `observation` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `emploi_temps`
--

INSERT INTO `emploi_temps` (`nom_ens`, `groupe`, `matiere`, `salle`, `jour`, `heure`, `activite_pedag`, `observation`) VALUES
('Rabe1', 'G1', 'Informatique', 'S1', 'Lundi', '08:00:00', 'Cours', NULL),
('Rakoto1', 'G2', 'Gestion', 'S2', 'Lundi', '10:00:00', 'Cours', NULL),
('Rasoa1', 'G3', 'Droit', 'S3', 'Mardi', '08:00:00', 'Cours', NULL),
('Andry1', 'G4', 'Informatique', 'S4', 'Mardi', '10:00:00', 'TP', NULL),
('Miora1', 'G5', 'Gestion', 'S5', 'Mercredi', '08:00:00', 'Cours', NULL),
('Hery1', 'G1', 'Droit', 'S1', 'Mercredi', '10:00:00', 'Cours', NULL),
('Lova1', 'G2', 'Informatique', 'S2', 'Jeudi', '08:00:00', 'TP', NULL),
('Tiana1', 'G3', 'Gestion', 'S3', 'Jeudi', '10:00:00', 'Cours', NULL),
('Fetra1', 'G4', 'Droit', 'S4', 'Vendredi', '08:00:00', 'Cours', NULL),
('Hasina1', 'G5', 'Informatique', 'S5', 'Vendredi', '10:00:00', 'TP', NULL),
('Njaka1', 'G1', 'Gestion', 'S1', 'Lundi', '14:00:00', 'Cours', NULL),
('Voahirana1', 'G2', 'Droit', 'S2', 'Mardi', '14:00:00', 'Cours', NULL),
('Toky1', 'G3', 'Informatique', 'S3', 'Mercredi', '14:00:00', 'TP', NULL),
('Fanja1', 'G4', 'Gestion', 'S4', 'Jeudi', '14:00:00', 'Cours', NULL),
('Solo1', 'G5', 'Droit', 'S5', 'Vendredi', '14:00:00', 'Cours', NULL),
('Aina1', 'G1', 'Informatique', 'S1', 'Lundi', '16:00:00', 'TP', NULL),
('Rija1', 'G2', 'Gestion', 'S2', 'Mardi', '16:00:00', 'Cours', NULL),
('Sitraka1', 'G3', 'Droit', 'S3', 'Mercredi', '16:00:00', 'Cours', NULL),
('Ony1', 'G4', 'Informatique', 'S4', 'Jeudi', '16:00:00', 'TP', NULL),
('Hanta1', 'G5', 'Gestion', 'S5', 'Vendredi', '16:00:00', 'Cours', NULL),
('Tahina1', 'G1', 'Droit', 'S1', 'Lundi', '08:00:00', 'Cours', NULL),
('Mamy1', 'G2', 'Informatique', 'S2', 'Mardi', '08:00:00', 'TP', NULL),
('Ando1', 'G3', 'Gestion', 'S3', 'Mercredi', '08:00:00', 'Cours', NULL),
('Nantenaina1', 'G4', 'Droit', 'S4', 'Jeudi', '08:00:00', 'Cours', NULL),
('Ravaka1', 'G5', 'Informatique', 'S5', 'Vendredi', '08:00:00', 'TP', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `enseignant`
--

CREATE TABLE `enseignant` (
  `nom_ens` varchar(50) NOT NULL,
  `age_ens` int(11) DEFAULT NULL,
  `nom_fac` varchar(50) DEFAULT NULL,
  `grade` varchar(50) DEFAULT NULL,
  `salaire` decimal(10,2) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `enseignant`
--

INSERT INTO `enseignant` (`nom_ens`, `age_ens`, `nom_fac`, `grade`, `salaire`, `telephone`) VALUES
('Aina1', 31, 'Informatique', 'Assistant', 810000.00, NULL),
('Ando1', 37, 'Gestion', 'Maître de conférences', 1120000.00, NULL),
('Andry1', 32, 'Informatique', 'Assistant', 800000.00, NULL),
('Fanja1', 36, 'Gestion', 'Maître de conférences', 1050000.00, NULL),
('Fetra1', 42, 'Droit', 'Professeur', 1280000.00, NULL),
('Hanta1', 40, 'Gestion', 'Assistant', 890000.00, NULL),
('Hasina1', 37, 'Informatique', 'Assistant', 870000.00, NULL),
('Hery1', 45, 'Droit', 'Professeur', 1300000.00, NULL),
('Lova1', 39, 'Informatique', 'Maître de conférences', 1150000.00, NULL),
('Mamy1', 46, 'Informatique', 'Professeur', 1400000.00, NULL),
('Miora1', 36, 'Gestion', 'Assistant', 850000.00, NULL),
('Nantenaina1', 42, 'Droit', 'Professeur', 1320000.00, NULL),
('Njaka1', 41, 'Gestion', 'Professeur', 1220000.00, NULL),
('Ony1', 38, 'Informatique', 'Professeur', 1230000.00, NULL),
('Rabe1', 35, 'Informatique', 'Professeur', 1200000.00, NULL),
('Rakoto1', 40, 'Gestion', 'Maître de conférences', 1100000.00, NULL),
('Rasoa1', 38, 'Droit', 'Professeur', 1250000.00, NULL),
('Ravaka1', 33, 'Informatique', 'Assistant', 860000.00, NULL),
('Rija1', 43, 'Gestion', 'Professeur', 1270000.00, NULL),
('Sitraka1', 35, 'Droit', 'Maître de conférences', 1080000.00, NULL),
('Solo1', 39, 'Droit', 'Assistant', 880000.00, NULL),
('Tahina1', 34, 'Droit', 'Assistant', 840000.00, NULL),
('Tiana1', 34, 'Gestion', 'Assistant', 820000.00, NULL),
('Toky1', 44, 'Informatique', 'Professeur', 1350000.00, NULL),
('Voahirana1', 33, 'Droit', 'Assistant', 830000.00, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `etudiant`
--

CREATE TABLE `etudiant` (
  `nom_etud` varchar(50) NOT NULL,
  `age_etud` int(11) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `etudiant`
--

INSERT INTO `etudiant` (`nom_etud`, `age_etud`, `ville`, `email`) VALUES
('Aina', 18, 'Mahajanga', NULL),
('Ando', 18, 'Fianarantsoa', NULL),
('Fanja', 19, 'Antananarivo', NULL),
('Fetra', 20, 'Toamasina', NULL),
('Hanta', 21, 'Antsirabe', NULL),
('Hasina', 19, 'Mahajanga', NULL),
('Hery', 22, 'Antananarivo', NULL),
('Lova', 21, 'Moramanga', NULL),
('Mamy', 20, 'Antsirabe', NULL),
('Miora', 19, 'Antsirabe', NULL),
('Nantenaina', 21, 'Toamasina', NULL),
('Njaka', 22, 'Antananarivo', NULL),
('Ony', 20, 'Antananarivo', NULL),
('Rabe', 20, 'Toamasina', NULL),
('Rakoto', 18, 'Antananarivo', NULL),
('Ranaivo', 21, 'Fianarantsoa', NULL),
('Rasoa', 19, 'Antsirabe', NULL),
('Ravaka', 18, 'Mahajanga', NULL),
('Rija', 22, 'Fianarantsoa', NULL),
('Sitraka', 19, 'Moramanga', NULL),
('Solo', 20, 'Antsirabe', NULL),
('Tahina', 18, 'Toamasina', NULL),
('Tiana', 18, 'Fianarantsoa', NULL),
('Toky', 22, 'Moramanga', NULL),
('Voahirana', 21, 'Toamasina', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `faculte`
--

CREATE TABLE `faculte` (
  `nom_fac` varchar(50) NOT NULL,
  `localite` varchar(50) DEFAULT NULL,
  `recteur` varchar(50) DEFAULT NULL,
  `adresse` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `faculte`
--

INSERT INTO `faculte` (`nom_fac`, `localite`, `recteur`, `adresse`) VALUES
('Agriculture', 'Mahajanga', 'Hanta', NULL),
('Agronomie', 'Antsirabe', 'Tiana', NULL),
('Biologie', 'Toamasina', 'Aina', NULL),
('Chimie', 'Toamasina', 'Njaka', NULL),
('Communication', 'Antananarivo', 'Sitraka', NULL),
('Comptabilite', 'Antananarivo', 'Mamy', NULL),
('Droit', 'Antananarivo', 'Rasoa', NULL),
('Economie', 'Antsirabe', 'Andry', NULL),
('Electronique', 'Mahajanga', 'Ravaka', NULL),
('Environnement', 'Antsirabe', 'Nantenaina', NULL),
('Geographie', 'Antsirabe', 'Fanja', NULL),
('Gestion', 'Antananarivo', 'Rakoto', NULL),
('Histoire', 'Antananarivo', 'Toky', NULL),
('Informatique', 'Antananarivo', 'Rabe', NULL),
('Lettres', 'Fianarantsoa', 'Lova', NULL),
('Marketing', 'Fianarantsoa', 'Ando', NULL),
('Mathematiques', 'Fianarantsoa', 'Voahirana', NULL),
('Medecine', 'Antananarivo', 'Miora', NULL),
('Philosophie', 'Mahajanga', 'Solo', NULL),
('Physique', 'Antananarivo', 'Hasina', NULL),
('Psychologie', 'Antsirabe', 'Ony', NULL),
('Sciences', 'Toamasina', 'Hery', NULL),
('Sociologie', 'Mahajanga', 'Fetra', NULL),
('Statistique', 'Toamasina', 'Tahina', NULL),
('Tourisme', 'Fianarantsoa', 'Rija', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `affectation`
--
ALTER TABLE `affectation`
  ADD PRIMARY KEY (`nom_et`,`groupe`);

--
-- Index pour la table `enseignant`
--
ALTER TABLE `enseignant`
  ADD PRIMARY KEY (`nom_ens`);

--
-- Index pour la table `etudiant`
--
ALTER TABLE `etudiant`
  ADD PRIMARY KEY (`nom_etud`);

--
-- Index pour la table `faculte`
--
ALTER TABLE `faculte`
  ADD PRIMARY KEY (`nom_fac`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
