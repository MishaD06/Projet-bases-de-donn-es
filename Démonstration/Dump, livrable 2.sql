USE ClearData;

-- 1. Liste de l'ensemble des agences

SELECT * FROM Agence;

-- 2. Liste de l'ensemble du personnel technique de l'agence de Bordeaux

SELECT p.* 
FROM Personnel p 
JOIN Agence a ON p.id_agence = a.id_agence 
WHERE a.nom_agence = 'Agence de Bordeaux' 
AND p.id_personnel IN (SELECT id_personnel FROM Agent_technique);

-- 3. Nombre total de capteurs déployés

SELECT COUNT(*) AS nombre_capteurs 
FROM Capteur;

-- 4. Liste des rapports publiés entre 2018 et 2022

SELECT * 
FROM Rapport 
WHERE date_creation BETWEEN '2018-01-01' AND '2022-12-31';

-- 5. Afficher les concentrations de CH4 (en ppm) dans les régions « Ile-de-France », « Bretagne » et « Occitanie » en mai et juin 2023

SELECT r.nom_region, t.Concentration_ppm 
FROM Transmet t 
JOIN Capteur c ON t.id_capteur = c.id_capteur 
JOIN Gaz g ON c.id_gaz = g.id_gaz 
JOIN Agence a ON c.emplacement = a.nom_agence 
JOIN Region r ON r.id_region = a.id_region 
JOIN Releve rel ON t.id_releve = rel.id_releve 
WHERE g.sigle = 'CH4' 
AND rel.date_mesure BETWEEN '2023-05-01' AND '2023-06-30' 
AND r.nom_region IN ('Île-de-France', 'Bretagne', 'Occitanie');

-- 6. Liste des noms des agents techniques maintenant des capteurs concernant les gaz à effet de serre provenant de l’industrie (GESI)

SELECT DISTINCT p.nom_personnel 
FROM Personnel p 
JOIN Responsable res ON p.id_personnel = res.id_personnel 
JOIN Capteur c ON res.id_capteur = c.id_capteur 
JOIN Gaz g ON c.id_gaz = g.id_gaz 
WHERE g.type = 'GESI';

-- 7. Titres et dates des rapports concernant des concentrations de NH3, classés par ordre anti-chronologique

SELECT titre, date_creation 
FROM Rapport 
WHERE id_gaz = (SELECT id_gaz FROM Gaz WHERE sigle = 'NH3') 
ORDER BY date_creation DESC;

-- 8. Afficher le mois où la concentration de PFC a été la moins importante pour chaque région

SELECT r.nom_region, MONTH(rel.date_mesure) AS mois 
FROM Transmet t 
JOIN Capteur c ON t.id_capteur = c.id_capteur 
JOIN Gaz g ON c.id_gaz = g.id_gaz 
JOIN Agence a ON c.emplacement = a.nom_agence 
JOIN Region r ON a.id_region = r.id_region 
JOIN Releve rel ON t.id_releve = rel.id_releve 
WHERE g.sigle = 'PFC' 
AND t.Concentration_ppm = (SELECT MIN(Concentration_ppm) 
                           FROM Transmet 
                           JOIN Capteur ON Transmet.id_capteur = Capteur.id_capteur 
                           JOIN Gaz ON Capteur.id_gaz = Gaz.id_gaz 
                           WHERE Gaz.sigle = 'PFC');

-- 9. Moyenne des concentrations (en ppm) dans la région « Ile-de-France » en 2020, pour chaque gaz étudié

SELECT g.sigle, AVG(t.Concentration_ppm) AS moyenne 
FROM Transmet t 
JOIN Capteur c ON t.id_capteur = c.id_capteur 
JOIN Gaz g ON c.id_gaz = g.id_gaz 
JOIN Agence a ON c.emplacement = a.nom_agence 
JOIN Region r ON a.id_region = r.id_region 
JOIN Releve rel ON t.id_releve = rel.id_releve 
WHERE r.nom_region = 'Île-de-France' 
AND YEAR(rel.date_mesure) = 2020 
GROUP BY g.sigle;

-- 10. Taux de productivité des agents administratifs de l'agence de Toulouse

SELECT p.id_personnel, COUNT(r.id_rapport) / TIMESTAMPDIFF(MONTH, aa.date_debut_poste, IFNULL(aa.date_fin_poste, CURDATE())) AS taux_productivite 
FROM Personnel p 
JOIN Agent_administratif aa ON p.id_personnel = aa.id_personnel 
JOIN Redige re ON aa.id_personnel = re.id_personnel 
JOIN Rapport r ON re.id_rapport = r.id_rapport 
JOIN Agence a ON p.id_agence = a.id_agence 
WHERE a.nom_agence = 'Agence de Toulouse' 
GROUP BY p.id_personnel, aa.date_debut_poste, aa.date_fin_poste;

-- 11. Liste des rapports contenant des données qui concernent un gaz donné (paramètre : nom du gaz)

SELECT r.titre 
FROM Rapport r 
JOIN Gaz g ON r.id_gaz = g.id_gaz 
WHERE g.nom_complet = 'Dioxyde de carbone';

-- 12. Liste des régions dans lesquelles il y a plus de capteurs que de personnel d'agence

SELECT r.nom_region 
FROM Region r 
JOIN Agence a ON r.id_region = a.id_region 
WHERE (SELECT COUNT(DISTINCT c.id_capteur) 
       FROM Capteur c 
       JOIN Responsable res ON c.id_capteur = res.id_capteur 
       JOIN Personnel p ON res.id_personnel = p.id_personnel 
       WHERE p.id_agence = a.id_agence) > 
      (SELECT COUNT(*) 
       FROM Personnel p 
       WHERE p.id_agence = a.id_agence);



