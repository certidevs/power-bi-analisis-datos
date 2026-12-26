SELECT p.categoria, sum(v.importe) FILTER (v.descuento > 0) / sum(v.importe) AS "Parte con descuento"
FROM ventas AS v JOIN producto AS p USING (producto_id) GROUP BY p.categoria ORDER BY 2 DESC;
