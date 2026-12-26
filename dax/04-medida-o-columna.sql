SELECT p.categoria, 1 - sum(v.unidades * p.coste) / sum(v.importe) AS "Margen %",
       avg((v.importe - v.unidades * p.coste) / v.importe) AS "Promedio de las líneas"
FROM ventas AS v JOIN producto AS p USING (producto_id)
GROUP BY p.categoria ORDER BY p.categoria;
