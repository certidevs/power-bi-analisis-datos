SELECT anio AS "Año", count(*) AS "Días", count(*) FILTER (laborable = 'Sí') AS "Laborables"
FROM fecha GROUP BY anio ORDER BY anio;
