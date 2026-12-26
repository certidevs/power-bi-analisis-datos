SELECT f.laborable AS "Laborable", count(DISTINCT f.dia) AS "Días",
       sum(v.importe) / count(DISTINCT f.dia) AS "Ventas por día"
FROM fecha AS f LEFT JOIN ventas AS v ON v.fecha = f.dia GROUP BY 1 ORDER BY 1 DESC;
