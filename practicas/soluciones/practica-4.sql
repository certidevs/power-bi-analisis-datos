WITH t AS (SELECT 'T' || quarter(fecha) AS t, sum(importe) FILTER (year(fecha) = 2025) AS a25,
                  sum(importe) FILTER (year(fecha) = 2024) AS a24 FROM ventas GROUP BY 1)
SELECT t AS "Trimestre", a25 AS "Ventas", a24 AS "Año anterior", a25 / a24 - 1 AS "Crecimiento" FROM t ORDER BY t;
