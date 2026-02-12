# Projet Bases de Données - Qualité de l'Air

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Contexte du projet](#contexte-du-projet)
- [Fonctionnalités](#fonctionnalités)
- [Architecture de la base de données](#architecture-de-la-base-de-données)
- [Technologies utilisées](#technologies-utilisées)
- [Installation et configuration](#installation-et-configuration)
- [Utilisation](#utilisation)
- [Requêtes principales](#requêtes-principales)
- [Sécurité et droits d'accès](#sécurité-et-droits-daccès)
- [Structure du projet](#structure-du-projet)
- [Auteurs](#auteurs)

## 🎯 Vue d'ensemble

Ce projet consiste en la conception et la réalisation d'une **base de données relationnelle** pour le Ministère de la Transition Écologique dans le cadre d'un programme national de surveillance de la qualité de l'air. L'objectif est de créer un système centralisé permettant de stocker, interroger et analyser les données de concentration de gaz à effet de serre mesurées par un réseau de capteurs déployés sur l'ensemble du territoire métropolitain français.

## 🌱 Contexte du projet

Suite à la parution du dernier rapport du GIEC, le Ministère de la Transition Écologique a lancé un grand projet national sur la qualité de l'air. L'entreprise **ClearData** a été chargée de développer un outil permettant de :

- **Centraliser** les données actuellement dispersées dans des tableurs locaux
- **Fiabiliser** la collecte et le stockage des mesures de qualité de l'air
- **Faciliter** l'exploitation et l'analyse des données par les différentes agences régionales

### Périmètre du projet

Le système couvre trois domaines principaux :

1. **Gestion des agences et du personnel**
   - Agences situées dans chaque chef-lieu de région
   - Chefs d'agence, agents techniques et agents administratifs
   - Gestion des informations RH (conforme RGPD)

2. **Gestion des données de qualité de l'air**
   - Réseau de capteurs déployés dans toutes les préfectures
   - Mesure de 7 gaz à effet de serre (CO₂, CH₄, N₂O, O₃, HFC, SF₆, PFC)
   - Relevés mensuels automatiques avec concentrations en ppm

3. **Gestion des rapports d'analyse**
   - Rapports rédigés par les agents administratifs
   - Analyses sur mesure (par région, période, type de gaz)
   - Historisation et traçabilité

## ✨ Fonctionnalités

### Gestion des données

- ✅ Ajout, suppression et modification des agences et du personnel
- ✅ Ajout et suppression de capteurs (activation/désactivation)
- ✅ Ajout et suppression de données de mesure (pas de modification)
- ✅ Création de rapports (immuables après publication)

### Exploitation et requêtes

Le système permet de répondre à 12 types de requêtes prédéfinies, notamment :

1. Liste des agences
2. Personnel technique par agence
3. Nombre total de capteurs
4. Rapports publiés sur une période
5. Concentrations par gaz et région
6. Personnel par type de gaz
7. Rapports par gaz avec tri chronologique
8. Minimums de concentration par région
9. Moyennes par gaz et région
10. Productivité des agents administratifs
11. Rapports concernant un gaz donné (requête paramétrée)
12. Comparaison capteurs/personnel par région

## 🏗️ Architecture de la base de données

### Modèle Conceptuel de Données (MCD)

Le MCD respecte la **3ème forme normale** et comprend les entités principales suivantes :

- **Agence** : Agences régionales avec leur localisation
- **Employé** : Personnel avec spécialisation (chef, technique, administratif)
- **Capteur** : Dispositifs de mesure avec gaz associé
- **Gaz** : Types de gaz mesurés avec classification
- **Mesure** : Relevés de concentration
- **Rapport** : Documents d'analyse produits par les agents
- **Ville** : Villes concernées par les mesures
- **Région** : Régions administratives françaises

### Modèle Logique de Données (MLD)

Le MLD est optimisé pour MySQL avec :

- Définition de clés primaires et étrangères
- Contraintes d'intégrité référentielle
- Index sur les colonnes fréquemment interrogées
- Types de données adaptés (VARCHAR, DATE, DECIMAL, ENUM)

### Modèle Physique de Données (MPD)

Implémentation en MySQL avec :

- **Moteur de stockage** : InnoDB (support des transactions et intégrité référentielle)
- **Encodage** : UTF-8 pour les caractères accentués
- **Contraintes** : CHECK, NOT NULL, UNIQUE selon les besoins
- **Triggers** : Pour garantir l'immuabilité des rapports

## 🛠️ Technologies utilisées

| Outil | Utilisation |
|-------|-------------|
| **Looping MCD** | Conception du MCD et conversion en MLD |
| **MySQL Workbench** | Implémentation graphique du MLD |
| **MySQL 8.0** | Système de gestion de base de données |
| **MySQL Command Line** | Peuplement de la base et exécution des requêtes |
| **SQL** | Langage d'interrogation (requêtes, procédures, fonctions) |

### Concepts SQL utilisés

- Jointures (INNER JOIN, LEFT JOIN)
- Requêtes imbriquées (sous-requêtes)
- Fonctions d'agrégation (COUNT, AVG, MIN, MAX, SUM)
- Groupements (GROUP BY, HAVING)
- Procédures et fonctions stockées
- Vues pour simplifier les requêtes complexes

## 📥 Installation et configuration

### Prérequis

- MySQL 8.0 ou supérieur
- MySQL Workbench (optionnel, pour l'interface graphique)
- Accès en ligne de commande MySQL

### Étapes d'installation

1. **Cloner le dépôt**

```bash
git clone https://github.com/MishaD06/Projet-bases-de-donn-es.git
cd Projet-bases-de-donn-es
```

2. **Créer la base de données**

```bash
mysql -u root -p < Démonstration/creation_base.sql
```

3. **Peupler la base de données**

```bash
mysql -u root -p qualite_air < Démonstration/peuplement.sql
```

4. **Créer les comptes utilisateurs**

```bash
mysql -u root -p qualite_air < Démonstration/creation_utilisateurs.sql
```

### Configuration des utilisateurs

Deux comptes sont créés avec des droits différenciés :

- **admin** : Tous les droits (CREATE, DROP, INSERT, UPDATE, DELETE, SELECT)
- **user** : Droits en lecture seule (SELECT) + INSERT sur certaines tables

```sql
-- Se connecter avec le compte admin
mysql -u admin -p qualite_air

-- Se connecter avec le compte user
mysql -u user -p qualite_air
```

## 🚀 Utilisation

### Consulter les données

```sql
-- Liste de toutes les agences
SELECT * FROM Agence;

-- Mesures de CH4 en Île-de-France
SELECT * FROM Mesure 
WHERE id_gaz = 'CH4' 
AND id_region = 'IDF';
```

### Ajouter des données

```sql
-- Ajouter une nouvelle agence
INSERT INTO Agence (nom, adresse, ville, code_postal, id_region)
VALUES ('Agence Limoges', '12 rue de la République', 'Limoges', '87000', 'NAQ');

-- Ajouter un nouveau capteur
INSERT INTO Capteur (id_capteur, date_installation, etat, id_gaz, id_ville, id_employe)
VALUES ('CAPT_001', '2024-01-15', 'actif', 'CO2', 'PAR', 'EMP_001');
```

### Exécuter les requêtes métier

Toutes les requêtes demandées sont disponibles dans le dossier `Livrable 2/` :

```bash
mysql -u user -p qualite_air < "Livrable 2/requetes.sql"
```

## 🔍 Requêtes principales

### Exemple : Concentration moyenne par gaz en Île-de-France (2020)

```sql
SELECT 
    g.nom_gaz,
    ROUND(AVG(m.concentration), 2) AS concentration_moyenne_ppm
FROM Mesure m
JOIN Gaz g ON m.id_gaz = g.id_gaz
JOIN Ville v ON m.id_ville = v.id_ville
WHERE v.id_region = 'IDF' 
AND YEAR(m.date_mesure) = 2020
GROUP BY g.nom_gaz
ORDER BY concentration_moyenne_ppm DESC;
```

### Exemple : Productivité des agents administratifs de Toulouse

```sql
SELECT 
    e.nom,
    e.prenom,
    COUNT(DISTINCT r.id_rapport) AS nb_rapports,
    DATEDIFF(CURDATE(), e.date_prise_poste) / 30 AS mois_travailles,
    ROUND(COUNT(DISTINCT r.id_rapport) / (DATEDIFF(CURDATE(), e.date_prise_poste) / 30), 2) AS taux_productivite
FROM Employe e
LEFT JOIN Rapport_Redige rr ON e.id_employe = rr.id_employe
LEFT JOIN Rapport r ON rr.id_rapport = r.id_rapport
WHERE e.type_employe = 'administratif' 
AND e.id_agence = (SELECT id_agence FROM Agence WHERE ville = 'Toulouse')
GROUP BY e.id_employe
ORDER BY taux_productivite DESC;
```

## 🔒 Sécurité et droits d'accès

### Conformité RGPD

- ❌ Pas de stockage de numéro de sécurité sociale
- ✅ Données personnelles limitées au strict nécessaire
- ✅ Possibilité de suppression des données d'un employé

### Contrôle d'accès

| Compte | Droits | Usage |
|--------|--------|-------|
| **admin** | SELECT, INSERT, UPDATE, DELETE, CREATE, DROP | Administration complète |
| **user** | SELECT (toutes tables), INSERT (Mesure, Rapport) | Consultation et saisie de données |

### Intégrité des données

- **Rapports immuables** : Trigger empêchant la modification/suppression
- **Contraintes référentielles** : CASCADE sur suppressions d'agences/employés
- **Validation des données** : CHECK sur les concentrations (0.01 - 500 ppm)

## 📁 Structure du projet

```
Projet-bases-de-donn-es/
│
├── Livrable 0/               # Organisation et planification
│   └── livrable0.pdf
│
├── Livrable 1/               # Modélisation
│   ├── dictionnaire_donnees.pdf
│   ├── MCD.png
│   ├── MLD.png
│   ├── MPD.sql
│   └── arbres_algebriques.pdf
│
├── Livrable 2/               # Implémentation finale
│   ├── creation_base.sql
│   ├── peuplement.sql
│   ├── requetes.sql
│   ├── procedures_fonctions.sql
│   └── livrable2.pdf
│
├── Démonstration/            # Fichiers de démonstration
│   ├── demo.sql
│   ├── jeu_donnees_complet.sql
│   └── presentation.pdf
│
└── README.md                 # Ce fichier
```

## 📊 Données de test

La base contient :

- **13 régions** métropolitaines
- **13 agences** (une par région)
- **20+ employés** (chefs, techniques, administratifs)
- **50+ capteurs** répartis sur le territoire
- **200+ mesures** entre janvier 2017 et décembre 2024
- **10+ rapports** d'analyse
- **7 types de gaz** surveillés

### Gaz mesurés

| Nom | Formule | Type |
|-----|---------|------|
| Dioxyde de carbone | CO₂ | GES |
| Méthane | CH₄ | GES |
| Protoxyde d'azote | N₂O | GES |
| Ozone troposphérique | O₃ | GES |
| Hydrofluorocarbures | HFC | GESI |
| Hexafluorure de soufre | SF₆ | GESI |
| Perfluorocarbures | PFC | GESI |

*GES : Gaz à Effet de Serre / GESI : GES d'origine Industrielle*

## 🎓 Contexte académique

Ce projet a été réalisé dans le cadre d'un cours sur les bases de données relationnelles. Il couvre :

- La conception de bases de données (MCD, MLD, MPD)
- La normalisation (3NF)
- L'optimisation des requêtes
- La gestion des droits d'accès
- Les bonnes pratiques SQL
- La conformité juridique (RGPD)
