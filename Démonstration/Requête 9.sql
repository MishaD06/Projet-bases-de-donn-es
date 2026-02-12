USE ClearData;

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