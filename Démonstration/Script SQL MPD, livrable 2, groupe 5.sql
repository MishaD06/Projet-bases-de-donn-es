-- -----------------------------------------------------
-- Projet : ClearData
-- -----------------------------------------------------
create database if not exists ClearData;

-- Désactivation des contraintes pour la création
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES';

-- Création des utilisateurs
CREATE USER IF NOT EXISTS 'admin'@'%' IDENTIFIED BY 'admin_password';
CREATE USER IF NOT EXISTS 'user'@'%' IDENTIFIED BY 'user_password';

-- Création du schéma
DROP SCHEMA IF EXISTS `ClearData`;
CREATE SCHEMA IF NOT EXISTS `ClearData` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ClearData`;

-- -----------------------------------------------------
-- Table Utilisateur 
-- -----------------------------------------------------
CREATE TABLE Utilisateur (
  IdUtilisateur INT AUTO_INCREMENT PRIMARY KEY,
  Nom_Utilisateur VARCHAR(50) NOT NULL UNIQUE,
  Mot_De_Passe VARCHAR(255) NOT NULL,
  Role ENUM('admin', 'user') NOT NULL,
  Date_Creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Adresse
-- -----------------------------------------------------
CREATE TABLE Adresse (
  id_adresse INT AUTO_INCREMENT PRIMARY KEY,
  adresse VARCHAR(100) NOT NULL,
  code_postal VARCHAR(5) NOT NULL,
  ville VARCHAR(100) NOT NULL,
  Date_Creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (adresse) -- Contrainte gardée
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Region
-- -----------------------------------------------------
CREATE TABLE Region (
  id_region INT NOT NULL PRIMARY KEY,
  nom_region VARCHAR(100) NOT NULL UNIQUE,
  chef_lieu VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Agence
-- -----------------------------------------------------
CREATE TABLE Agence (
  id_agence INT AUTO_INCREMENT PRIMARY KEY,
  nom_agence VARCHAR(100) NOT NULL UNIQUE,
  id_adresse INT NOT NULL,
  id_region INT NOT NULL,
  FOREIGN KEY (id_adresse) REFERENCES Adresse(id_adresse),
  FOREIGN KEY (id_region) REFERENCES Region(id_region)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Personnel
-- -----------------------------------------------------
CREATE TABLE Personnel (
  id_personnel INT AUTO_INCREMENT PRIMARY KEY,
  nom_personnel VARCHAR(100) NOT NULL,
  prenom_personnel VARCHAR(100) NOT NULL,
  date_naissance DATE NOT NULL,
  id_adresse INT NOT NULL,
  id_agence INT NOT NULL, 
  Date_Creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  Date_MAJ TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (id_adresse) REFERENCES Adresse(id_adresse),
  FOREIGN KEY (id_agence) REFERENCES Agence(id_agence)
) ENGINE=InnoDB;

-- Tables Chef, Administratif, Technique
CREATE TABLE Chef_d_agence (
  id_personnel INT PRIMARY KEY,
  diplome VARCHAR(100),
  date_debut_poste DATE NOT NULL,
  date_fin_poste DATE DEFAULT NULL,
  FOREIGN KEY (id_personnel) REFERENCES Personnel(id_personnel)
) ENGINE=InnoDB;

CREATE TABLE Agent_administratif (
  id_personnel INT PRIMARY KEY,
  date_debut_poste DATE NOT NULL,
  date_fin_poste DATE DEFAULT NULL,
  FOREIGN KEY (id_personnel) REFERENCES Personnel(id_personnel)
) ENGINE=InnoDB;

CREATE TABLE Agent_technique (
  id_personnel INT PRIMARY KEY,
  date_debut_poste DATE NOT NULL,
  date_fin_poste DATE DEFAULT NULL,
  FOREIGN KEY (id_personnel) REFERENCES Personnel(id_personnel)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Gaz
-- -----------------------------------------------------
CREATE TABLE Gaz (
  id_gaz INT AUTO_INCREMENT PRIMARY KEY,
  type VARCHAR(4) NOT NULL,
  sigle VARCHAR(10) NOT NULL UNIQUE,
  nom_complet VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Capteur
-- -----------------------------------------------------
CREATE TABLE Capteur (
  id_capteur INT AUTO_INCREMENT PRIMARY KEY,
  id_gaz INT NOT NULL,
  emplacement VARCHAR(100) NOT NULL,
  actif TINYINT NOT NULL DEFAULT 1,
  FOREIGN KEY (id_gaz) REFERENCES Gaz(id_gaz)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Responsable 
-- -----------------------------------------------------
CREATE TABLE Responsable (
  id_capteur INT NOT NULL,
  id_personnel INT NOT NULL,
  PRIMARY KEY (id_capteur, id_personnel),
  FOREIGN KEY (id_capteur) REFERENCES Capteur(id_capteur),
  FOREIGN KEY (id_personnel) REFERENCES Agent_technique(id_personnel)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Releve
-- -----------------------------------------------------
CREATE TABLE Releve (
  id_releve INT AUTO_INCREMENT PRIMARY KEY,
  date_mesure DATE NOT NULL,
  Date_Creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Historique de Releve 
CREATE TABLE Historique_Releve (
  IdHistorique INT AUTO_INCREMENT PRIMARY KEY, 
  id_releve INT NOT NULL,
  Date_Modification TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
  Ancienne_Concentration DECIMAL(10,2), 
  FOREIGN KEY (id_releve) REFERENCES Releve(id_releve)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Transmet 
-- -----------------------------------------------------
CREATE TABLE Transmet (
  id_capteur INT NOT NULL,
  id_releve INT NOT NULL,
  Concentration_ppm DECIMAL(10,2) NOT NULL, 
  PRIMARY KEY (id_capteur, id_releve),
  FOREIGN KEY (id_capteur) REFERENCES Capteur(id_capteur),
  FOREIGN KEY (id_releve) REFERENCES Releve(id_releve)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table Rapport
-- -----------------------------------------------------
CREATE TABLE Rapport (
  id_rapport INT AUTO_INCREMENT PRIMARY KEY,
  date_creation DATE NOT NULL, 
  titre VARCHAR(100) NOT NULL, 
  contenu TEXT, 
  id_gaz INT NOT NULL,
  FOREIGN KEY (id_gaz) REFERENCES Gaz(id_gaz)
) ENGINE=InnoDB;

-- Table Redige 
CREATE TABLE Redige (
  id_rapport INT NOT NULL,
  id_personnel INT NOT NULL,
  PRIMARY KEY (id_rapport, id_personnel),
  FOREIGN KEY (id_rapport) REFERENCES Rapport(id_rapport),
  FOREIGN KEY (id_personnel) REFERENCES Agent_administratif(id_personnel)
) ENGINE=InnoDB;

-- Table Analyse 
CREATE TABLE Analyse (
  id_rapport INT NOT NULL,
  id_releve INT NOT NULL,
  PRIMARY KEY (id_rapport, id_releve),
  FOREIGN KEY (id_rapport) REFERENCES Rapport(id_rapport),
  FOREIGN KEY (id_releve) REFERENCES Releve(id_releve)
) ENGINE=InnoDB;


CREATE VIEW Vue_Rapports_Par_Gaz AS
SELECT g.nom_complet, r.id_rapport, r.titre, r.date_creation
FROM Rapport r
JOIN Gaz g ON r.id_gaz = g.id_gaz;

-- -----------------------------------------------------
-- Triggers
-- -----------------------------------------------------
DELIMITER //
CREATE TRIGGER trg_update_transmet
BEFORE UPDATE ON Transmet
FOR EACH ROW
BEGIN
  INSERT INTO Historique_Releve (id_releve, Ancienne_Concentration)
  VALUES (OLD.id_releve, OLD.Concentration_ppm);
END;
//
DELIMITER ;

-- -----------------------------------------------------
-- Droits utilisateurs 
-- -----------------------------------------------------
GRANT ALL PRIVILEGES ON `ClearData`.* TO 'admin'@'%';

GRANT SELECT, INSERT ON ClearData.Region TO 'user'@'%';
GRANT SELECT, INSERT ON ClearData.Adresse TO 'user'@'%';
GRANT SELECT, INSERT ON ClearData.Transmet TO 'user'@'%';
GRANT SELECT, INSERT ON ClearData.Releve TO 'user'@'%';
GRANT SELECT, INSERT ON ClearData.Redige TO 'user'@'%';
GRANT SELECT, INSERT ON ClearData.Gaz TO 'user'@'%';

GRANT SELECT, INSERT, UPDATE ON ClearData.Agence TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Personnel TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Chef_d_agence TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Agent_administratif TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Agent_technique TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Rapport TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Capteur TO 'user'@'%';
GRANT SELECT, INSERT, DELETE ON ClearData.Responsable TO 'user'@'%';
GRANT SELECT, INSERT, UPDATE ON ClearData.Analyse TO 'user'@'%';

-- Réactivation des contraintes
SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;