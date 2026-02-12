SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- Création du schéma
CREATE SCHEMA IF NOT EXISTS `AirQualityDB` DEFAULT CHARACTER SET utf8;
USE `AirQualityDB`;

-- Table Localisation
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Localisation` (
  `LocalisationID` INT NOT NULL AUTO_INCREMENT,
  `Rue` VARCHAR(100) NOT NULL,
  `CodePostal` VARCHAR(5) NOT NULL,
  `Ville` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`LocalisationID`))
ENGINE = InnoDB;

-- Table Zone
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Zone` (
  `ZoneID` INT NOT NULL AUTO_INCREMENT,
  `NomZone` VARCHAR(100) NOT NULL,
  `VillePrincipale` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ZoneID`),
  UNIQUE INDEX `NomZone_UNIQUE` (`NomZone` ASC))
ENGINE = InnoDB;

-- Table Centre
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Centre` (
  `CentreID` INT NOT NULL AUTO_INCREMENT,
  `NomCentre` VARCHAR(100) NOT NULL,
  `LocalisationID` INT NOT NULL,
  `ZoneID` INT NOT NULL,
  PRIMARY KEY (`CentreID`),
  INDEX `fk_Centre_Localisation_idx` (`LocalisationID` ASC),
  INDEX `fk_Centre_Zone_idx` (`ZoneID` ASC),
  CONSTRAINT `fk_Centre_Localisation`
    FOREIGN KEY (`LocalisationID`)
    REFERENCES `AirQualityDB`.`Localisation` (`LocalisationID`),
  CONSTRAINT `fk_Centre_Zone`
    FOREIGN KEY (`ZoneID`)
    REFERENCES `AirQualityDB`.`Zone` (`ZoneID`))
ENGINE = InnoDB;

-- Table Employe
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Employe` (
  `EmployeID` INT NOT NULL AUTO_INCREMENT,
  `Nom` VARCHAR(100) NOT NULL,
  `Prenom` VARCHAR(100) NOT NULL,
  `DateNaissance` DATE NOT NULL,
  `LocalisationID` INT NOT NULL,
  `CentreID` INT NOT NULL,
  PRIMARY KEY (`EmployeID`),
  INDEX `fk_Employe_Localisation_idx` (`LocalisationID` ASC),
  INDEX `fk_Employe_Centre_idx` (`CentreID` ASC),
  CONSTRAINT `fk_Employe_Localisation`
    FOREIGN KEY (`LocalisationID`)
    REFERENCES `AirQualityDB`.`Localisation` (`LocalisationID`),
  CONSTRAINT `fk_Employe_Centre`
    FOREIGN KEY (`CentreID`)
    REFERENCES `AirQualityDB`.`Centre` (`CentreID`))
ENGINE = InnoDB;

-- Tables spécialisées pour les types d'employés
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Directeur` (
  `EmployeID` INT NOT NULL,
  `Diplome` VARCHAR(100) NULL,
  `DateDebut` DATE NOT NULL,
  PRIMARY KEY (`EmployeID`),
  CONSTRAINT `fk_Directeur_Employe`
    FOREIGN KEY (`EmployeID`)
    REFERENCES `AirQualityDB`.`Employe` (`EmployeID`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Technicien` (
  `EmployeID` INT NOT NULL,
  `DateDebut` DATE NOT NULL,
  PRIMARY KEY (`EmployeID`),
  CONSTRAINT `fk_Technicien_Employe`
    FOREIGN KEY (`EmployeID`)
    REFERENCES `AirQualityDB`.`Employe` (`EmployeID`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Administratif` (
  `EmployeID` INT NOT NULL,
  `DateDebut` DATE NOT NULL,
  PRIMARY KEY (`EmployeID`),
  CONSTRAINT `fk_Administratif_Employe`
    FOREIGN KEY (`EmployeID`)
    REFERENCES `AirQualityDB`.`Employe` (`EmployeID`))
ENGINE = InnoDB;

-- Table Polluant
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Polluant` (
  `PolluantID` INT NOT NULL AUTO_INCREMENT,
  `Categorie` VARCHAR(4) NOT NULL,
  `Symbole` VARCHAR(10) NOT NULL,
  `Nom` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`PolluantID`),
  UNIQUE INDEX `Symbole_UNIQUE` (`Symbole` ASC))
ENGINE = InnoDB;

-- Table Detecteur
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Detecteur` (
  `DetecteurID` INT NOT NULL AUTO_INCREMENT,
  `PolluantID` INT NOT NULL,
  `Emplacement` VARCHAR(100) NOT NULL,
  `Actif` TINYINT NOT NULL,
  PRIMARY KEY (`DetecteurID`),
  INDEX `fk_Detecteur_Polluant_idx` (`PolluantID` ASC),
  CONSTRAINT `fk_Detecteur_Polluant`
    FOREIGN KEY (`PolluantID`)
    REFERENCES `AirQualityDB`.`Polluant` (`PolluantID`))
ENGINE = InnoDB;

-- Table Mesure
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Mesure` (
  `MesureID` INT NOT NULL AUTO_INCREMENT,
  `DateMesure` DATE NOT NULL,
  PRIMARY KEY (`MesureID`))
ENGINE = InnoDB;

-- Table Resultat
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Resultat` (
  `DetecteurID` INT NOT NULL,
  `MesureID` INT NOT NULL,
  `Valeur` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`DetecteurID`, `MesureID`),
  INDEX `fk_Resultat_Mesure_idx` (`MesureID` ASC),
  CONSTRAINT `fk_Resultat_Detecteur`
    FOREIGN KEY (`DetecteurID`)
    REFERENCES `AirQualityDB`.`Detecteur` (`DetecteurID`),
  CONSTRAINT `fk_Resultat_Mesure`
    FOREIGN KEY (`MesureID`)
    REFERENCES `AirQualityDB`.`Mesure` (`MesureID`))
ENGINE = InnoDB;

-- Table Rapport
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Rapport` (
  `RapportID` INT NOT NULL AUTO_INCREMENT,
  `DateCreation` DATE NOT NULL,
  `Titre` VARCHAR(100) NOT NULL,
  `Contenu` TEXT NULL,
  PRIMARY KEY (`RapportID`))
ENGINE = InnoDB;

-- Tables de liaison
CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Contribution` (
  `RapportID` INT NOT NULL,
  `EmployeID` INT NOT NULL,
  PRIMARY KEY (`RapportID`, `EmployeID`),
  INDEX `fk_Contribution_Administratif_idx` (`EmployeID` ASC),
  CONSTRAINT `fk_Contribution_Rapport`
    FOREIGN KEY (`RapportID`)
    REFERENCES `AirQualityDB`.`Rapport` (`RapportID`),
  CONSTRAINT `fk_Contribution_Administratif`
    FOREIGN KEY (`EmployeID`)
    REFERENCES `AirQualityDB`.`Administratif` (`EmployeID`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `AirQualityDB`.`Supervision` (
  `DetecteurID` INT NOT NULL,
  `EmployeID` INT NOT NULL,
  PRIMARY KEY (`DetecteurID`, `EmployeID`),
  INDEX `fk_Supervision_Technicien_idx` (`EmployeID` ASC),
  CONSTRAINT `fk_Supervision_Detecteur`
    FOREIGN KEY (`DetecteurID`)
    REFERENCES `AirQualityDB`.`Detecteur` (`DetecteurID`),
  CONSTRAINT `fk_Supervision_Technicien`
    FOREIGN KEY (`EmployeID`)
    REFERENCES `AirQualityDB`.`Technicien` (`EmployeID`))
ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `AirQualityDB`.`DonneesRapport` (
  `RapportID` INT NOT NULL,
  `MesureID` INT NOT NULL,
  PRIMARY KEY (`RapportID`, `MesureID`),
  INDEX `fk_DonneesRapport_Mesure_idx` (`MesureID` ASC),
  CONSTRAINT `fk_DonneesRapport_Rapport`
    FOREIGN KEY (`RapportID`)
    REFERENCES `AirQualityDB`.`Rapport` (`RapportID`),
  CONSTRAINT `fk_DonneesRapport_Mesure`
    FOREIGN KEY (`MesureID`)
    REFERENCES `AirQualityDB`.`Mesure` (`MesureID`))
ENGINE = InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;