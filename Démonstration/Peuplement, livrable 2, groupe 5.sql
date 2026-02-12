INSERT INTO Region (id_region, nom_region, chef_lieu) VALUES
(1, 'Auvergne-Rhône-Alpes', 'Lyon'),
(2, 'Bourgogne-Franche-Comté', 'Dijon'),
(3, 'Bretagne', 'Rennes'),
(4, 'Centre-Val de Loire', 'Orléans'),
(5, 'Corse', 'Ajaccio'),
(6, 'Grand Est', 'Strasbourg'),
(7, 'Hauts-de-France', 'Lille'),
(8, 'Île-de-France', 'Paris'),
(9, 'Normandie', 'Rouen'),
(10, 'Nouvelle-Aquitaine', 'Bordeaux'),
(11, 'Occitanie', 'Toulouse'),
(12, 'Pays de la Loire', 'Nantes'),
(13, 'Provence-Alpes-Côte d\'Azur', 'Marseille');

INSERT INTO Adresse (id_adresse, adresse, code_postal, ville) VALUES
(1, '12 rue de la République', '69001', 'Lyon'),
(2, '34 avenue de la Grande Armée', '75016', 'Paris'),
(3, '56 rue de la Paix', '33000', 'Bordeaux'),
(4, '78 boulevard de la Croisette', '13008', 'Marseille'),
(5, '90 rue de la Gare', '44000', 'Nantes'),
(6, '25 cours Gambetta', '33000', 'Bordeaux'),
(7, '14 rue Sainte-Catherine', '33000', 'Bordeaux'),
(8, '5 place du Capitole', '31000', 'Toulouse'),
(9, '22 allée Jean Jaurès', '31000', 'Toulouse'),
(10, '8 rue de Rivoli', '75004', 'Paris'),
(11, '3 place de la Mairie', '35000', 'Rennes');

INSERT INTO Agence (id_agence, nom_agence, id_adresse, id_region) VALUES
(1, 'Agence de Lyon', 1, 1),
(2, 'Agence de Paris', 2, 8),
(3, 'Agence de Bordeaux', 3, 10),
(4, 'Agence de Marseille', 4, 13),
(5, 'Agence de Nantes', 5, 12),
(6, 'Agence de Toulouse', 8, 11),
(7, 'Agence de Rennes', 11, 3);

INSERT INTO Personnel (id_personnel, nom_personnel, prenom_personnel, date_naissance, id_adresse, id_agence) VALUES
(1, 'Dupont', 'Jean', '1985-03-15', 1, 1),
(2, 'Martin', 'Sophie', '1990-07-22', 2, 2),
(3, 'Bernard', 'Pierre', '1982-11-30', 3, 3),
(4, 'Petit', 'Marie', '1993-05-18', 4, 4),
(5, 'Leroy', 'Thomas', '1988-09-10', 5, 5),
(6, 'Moreau', 'Julie', '1991-12-05', 6, 3),
(7, 'Fournier', 'Nicolas', '1987-04-25', 7, 3),
(8, 'Girard', 'Isabelle', '1995-02-14', 8, 6),
(9, 'Bonnet', 'François', '1980-08-20', 9, 6),
(10, 'Dumont', 'Valérie', '1994-06-08', 10, 2),
(11, 'Robert', 'Claire', '1996-03-12', 9, 6);

INSERT INTO Chef_d_agence (id_personnel, diplome, date_debut_poste, date_fin_poste) VALUES
(1, 'Master en environnement', '2020-01-01', NULL),
(2, 'Doctorat en chimie', '2019-06-01', NULL),
(8, 'Ingénieur en génie civil', '2018-03-01', NULL);

INSERT INTO Agent_administratif (id_personnel, date_debut_poste, date_fin_poste) VALUES
(4, '2021-09-01', NULL),
(5, '2020-02-01', NULL),
(10, '2022-01-15', NULL),
(11, '2022-01-01', NULL);

INSERT INTO Agent_technique (id_personnel, date_debut_poste, date_fin_poste) VALUES
(3, '2019-01-01', NULL),
(6, '2020-06-01', NULL),
(7, '2018-03-01', NULL),
(9, '2021-11-01', NULL);

INSERT INTO Gaz (id_gaz, type, sigle, nom_complet) VALUES
(1, 'GES', 'CO2', 'Dioxyde de carbone'),
(2, 'GESI', 'CH4', 'Méthane'),
(3, 'GES', 'N2O', 'Protoxyde d\'azote'),
(4, 'GESI', 'SF6', 'Hexafluorure de soufre'),
(5, 'GES', 'O3', 'Ozone troposphérique'),
(6, 'GESI', 'NH3', 'Ammoniac'),
(7, 'GES', 'PFC', 'Perfluorocarbures'),
(8, 'GESI', 'HFC', 'Hydrofluorocarbures');

INSERT INTO Capteur (id_capteur, id_gaz, emplacement, actif) VALUES
(1, 1, 'Agence de Lyon', 1),
(2, 2, 'Agence de Paris', 1),
(3, 3, 'Agence de Bordeaux', 1),
(4, 4, 'Agence de Marseille', 1),
(5, 5, 'Agence de Nantes', 1),
(6, 6, 'Agence de Toulouse', 1),
(7, 7, 'Agence de Lyon', 1),
(8, 8, 'Agence de Paris', 1),
(9, 1, 'Agence de Bordeaux', 1),
(10, 2, 'Agence de Marseille', 1),
(11, 3, 'Agence de Toulouse', 1),
(12, 4, 'Agence de Nantes', 1),
(13, 2, 'Agence de Rennes', 1),
(14, 2, 'Agence de Toulouse', 1),
(15, 7, 'Agence de Paris', 1),
(16, 7, 'Agence de Nantes', 1),
(17, 5, 'Agence de Rennes', 1),
(18, 3, 'Agence de Rennes', 1);

INSERT INTO Responsable (id_capteur, id_personnel) VALUES
(1, 3), (2, 6), (3, 3), (4, 7), (5, 9), (6, 9), (7, 3), (8, 6),
(9, 7), (10, 7), (11, 9), (12, 9), (13, 6), (14, 9), (15, 6), (16, 9), (17, 3), (18, 3);

INSERT INTO Releve (id_releve, date_mesure) VALUES
(1, '2022-01-15'), (2, '2022-02-20'), (3, '2022-03-10'), (4, '2022-04-05'), (5, '2022-05-12'),
(6, '2022-06-18'), (7, '2022-07-22'), (8, '2022-08-30'), (9, '2022-09-14'), (10, '2022-10-25'),
(11, '2022-11-08'), (12, '2022-12-15'), (13, '2023-01-20'), (14, '2023-02-10'), (15, '2023-03-05'),
(16, '2023-04-18'), (17, '2023-05-22'), (18, '2023-06-30'), (19, '2023-07-12'), (20, '2023-08-25'),
(21, '2020-05-01'), (22, '2020-06-01'),
(23, '2023-05-01'), (24, '2023-05-15'), (25, '2023-06-01'), (26, '2023-06-15'),
(27, '2020-01-01'), (28, '2020-02-01'), (29, '2020-03-01'), (30, '2020-04-01'),
(31, '2020-01-01'), (32, '2020-02-01'), (33, '2020-03-01'), (34, '2020-04-01'),
(35, '2020-05-01'), (36, '2020-06-01'), (37, '2020-07-01'), (38, '2020-08-01'),
(39, '2020-09-01'), (40, '2020-10-01'), (41, '2020-11-01'), (42, '2020-12-01');

INSERT INTO Transmet (id_capteur, id_releve, Concentration_ppm) VALUES
(1, 1, 12.5), (1, 6, 11.8), (1, 11, 13.2), (1, 16, 12.9),
(9, 3, 10.7), (9, 8, 11.5), (9, 13, 10.9), (9, 18, 12.1),
(2, 2, 25.3), (2, 7, 24.8), (2, 12, 26.1), (2, 17, 25.7),
(10, 4, 18.9), (10, 9, 19.5), (10, 14, 18.2), (10, 19, 19.8),
(3, 3, 8.2), (3, 8, 7.9), (3, 13, 8.5), (3, 18, 8.1),
(11, 5, 6.3), (11, 10, 6.8), (11, 15, 6.1), (11, 20, 6.9),
(4, 4, 3.1), (4, 9, 3.4), (4, 14, 3.0), (4, 19, 3.2),
(12, 6, 2.8), (12, 11, 2.9), (12, 16, 2.7), (12, 20, 3.0),
(5, 5, 15.2), (5, 10, 16.0), (5, 15, 14.8), (5, 20, 15.7),
(6, 1, 9.5), (6, 6, 10.2), (6, 11, 9.8), (6, 16, 10.5),
(7, 2, 1.8), (7, 7, 1.9), (7, 12, 1.7), (7, 17, 1.8),
(8, 3, 4.2), (8, 8, 4.5), (8, 13, 4.0), (8, 18, 4.3),
(13, 17, 22.5), (13, 18, 22.7), (14, 17, 24.0), (14, 18, 23.8),
(15, 21, 1.7), (15, 22, 1.6), (16, 21, 1.7), (16, 22, 1.4),
(2, 21, 23.0), (2, 22, 23.2), (8, 21, 3.9), (8, 22, 4.1),
(2, 23, 22.1), (2, 24, 21.8), (2, 25, 23.5), (2, 26, 22.9),
(13, 23, 20.5), (13, 24, 21.2), (13, 25, 20.8), (13, 26, 21.5),
(14, 23, 19.8), (14, 24, 20.3), (14, 25, 19.5), (14, 26, 20.1),
(15, 27, 0.8), (15, 28, 0.9), (15, 29, 0.7), (15, 30, 0.6),
(16, 27, 0.9), (16, 28, 0.8), (16, 29, 0.7), (16, 30, 0.5),
(2, 31, 24.5), (2, 32, 25.1), (2, 33, 24.8), (2, 34, 25.3),
(2, 35, 24.7), (2, 36, 25.0), (2, 37, 24.9), (2, 38, 25.2),
(2, 39, 24.6), (2, 40, 25.1),
(8, 31, 4.2), (8, 32, 4.5), (8, 33, 4.3), (8, 34, 4.6),
(8, 35, 4.4), (8, 36, 4.7), (8, 37, 4.5), (8, 38, 4.8),
(8, 39, 4.3), (8, 40, 4.6);

INSERT INTO Rapport (id_rapport, date_creation, titre, contenu, id_gaz) VALUES
(1, '2022-06-01', 'Rapport sur la qualité de l\'air en Île-de-France', 'Analyse des concentrations de CO2.', 1),
(2, '2022-07-15', 'Étude des GESI en Occitanie', 'Évaluation des émissions industrielles à Toulouse.', 2),
(3, '2022-09-10', 'Bilan ozone PACA', 'Suivi des pics d\'ozone dans le sud-est.', 5),
(4, '2023-01-20', 'Surveillance NH3 Nouvelle-Aquitaine', 'Impact agricole sur la qualité de l\'air.', 6),
(5, '2023-03-05', 'Analyse PFC Auvergne-Rhône-Alpes', 'Niveaux de perfluorocarbures dans la région lyonnaise.', 7),
(6, '2023-06-30', 'Rapport annuel HFC', 'Synthèse nationale sur les hydrofluorocarbures.', 8),
(7, '2021-11-15', 'Analyse NH3 Bretagne', 'Concentration d\'ammoniac à Rennes.', 6),
(8, '2023-01-01', 'Rapport qualité air Toulouse', 'Analyse générale.', 1);

INSERT INTO Redige (id_rapport, id_personnel) VALUES
(1, 4), (2, 5), (3, 4), (4, 10), (5, 5), (6, 10), (7, 5), (8, 11);

INSERT INTO Analyse (id_rapport, id_releve) VALUES
(1, 1), (1, 2), (1, 3),
(2, 4), (2, 5), (2, 6),
(3, 7), (3, 8), (3, 9),
(4, 10), (4, 11), (4, 12),
(5, 13), (5, 14), (5, 15),
(6, 16), (6, 17), (6, 18),
(7, 1), (7, 6),
(8, 1), (8, 2);