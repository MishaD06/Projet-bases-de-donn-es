USE ClearData;

-- 11. Liste des rapports contenant des données qui concernent un gaz donné (paramètre : nom du gaz)

SELECT r.titre 
FROM Rapport r 
JOIN Gaz g ON r.id_gaz = g.id_gaz 
WHERE g.nom_complet = 'Dioxyde de carbone';