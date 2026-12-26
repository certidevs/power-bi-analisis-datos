WITH p AS (SELECT p.categoria, p.producto_id, sum(v.importe) AS total
           FROM ventas AS v JOIN producto AS p USING (producto_id) GROUP BY ALL),
     m AS (SELECT categoria, avg(total) AS media FROM p GROUP BY categoria)
SELECT p.categoria, count(*) AS "Productos", count(*) FILTER (p.total > m.media) AS "Sobre la media"
FROM p JOIN m USING (categoria) GROUP BY p.categoria ORDER BY p.categoria;
