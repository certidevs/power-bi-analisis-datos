WITH c AS (SELECT canal, sum(importe) AS total FROM ventas GROUP BY canal)
SELECT canal, total AS "Ventas", (SELECT total FROM c WHERE canal = 'Web') AS "Web, sustituye",
       CASE WHEN canal = 'Web' THEN total END AS "Web, conserva",
       total / (SELECT sum(total) FROM c) AS "Parte del total"
FROM c ORDER BY total DESC;
