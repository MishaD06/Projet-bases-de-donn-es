USE ClearData;

-- 7. Titres et dates des rapports concernant des concentrations de NH3, classés par ordre anti-chronologique

SELECT titre, date_creation 
FROM Rapport 
WHERE id_gaz = (SELECT id_gaz FROM Gaz WHERE sigle = 'NH3') 
ORDER BY date_creation DESC;