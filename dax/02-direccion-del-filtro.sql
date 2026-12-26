SELECT p.categoria, (SELECT count(*) FROM cliente) AS "Clientes",
       count(DISTINCT v.cliente_id) AS "Clientes con compra"
FROM ventas AS v JOIN producto AS p USING (producto_id)
GROUP BY p.categoria ORDER BY p.categoria;
