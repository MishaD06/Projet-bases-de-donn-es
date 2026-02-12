USE ClearData;

-- 10. Taux de productivité des agents administratifs de l'agence de Toulouse

SELECT p.id_personnel, COUNT(r.id_rapport) / TIMESTAMPDIFF(MONTH, aa.date_debut_poste, IFNULL(aa.date_fin_poste, CURDATE())) AS taux_productivite 
FROM Personnel p 
JOIN Agent_administratif aa ON p.id_personnel = aa.id_personnel 
JOIN Redige re ON aa.id_personnel = re.id_personnel 
JOIN Rapport r ON re.id_rapport = r.id_rapport 
JOIN Agence a ON p.id_agence = a.id_agence 
WHERE a.nom_agence = 'Agence de Toulouse' 
GROUP BY p.id_personnel, aa.date_debut_poste, aa.date_fin_poste;