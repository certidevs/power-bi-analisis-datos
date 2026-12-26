WITH p AS (SELECT p.producto_id, p.producto, sum(v.importe) AS total
           FROM ventas AS v JOIN producto AS p USING (producto_id) GROUP BY ALL)
SELECT producto_id, producto, total AS "Ventas", rank() OVER (ORDER BY total DESC) AS "Puesto",
       sum(total) OVER (ORDER BY total DESC) / sum(total) OVER () AS "Acumulado"
FROM p ORDER BY total DESC LIMIT 5;
