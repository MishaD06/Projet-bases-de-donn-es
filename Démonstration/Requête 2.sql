USE ClearData;

-- 2. Liste de l'ensemble du personnel technique de l'agence de Bordeaux

SELECT p.* 
FROM Personnel p 
JOIN Agence a ON p.id_agence = a.id_agence 
WHERE a.nom_agence = 'Agence de Bordeaux' 
AND p.id_personnel IN (SELECT id_personnel FROM Agent_technique);