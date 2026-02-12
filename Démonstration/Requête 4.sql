USE ClearData;

-- 4. Liste des rapports publiés entre 2018 et 2022

SELECT * 
FROM Rapport 
WHERE date_creation BETWEEN '2018-01-01' AND '2022-12-31';