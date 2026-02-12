USE ClearData;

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