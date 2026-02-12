USE ClearData;

-- 6. Liste des noms des agents techniques maintenant des capteurs concernant les gaz à effet de serre provenant de l’industrie (GESI)

SELECT DISTINCT p.nom_personnel 
FROM Personnel p 
JOIN Responsable res ON p.id_personnel = res.id_personnel 
JOIN Capteur c ON res.id_capteur = c.id_capteur 
JOIN Gaz g ON c.id_gaz = g.id_gaz 
WHERE g.type = 'GESI';
