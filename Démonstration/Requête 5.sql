USE ClearData;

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