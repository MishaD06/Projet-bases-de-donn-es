USE ClearData;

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