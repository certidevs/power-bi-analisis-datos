WITH m AS (
    SELECT month(fecha) AS mes, sum(importe) FILTER (year(fecha) = 2025) AS a25,
           sum(importe) FILTER (year(fecha) = 2024) AS a24
    FROM ventas GROUP BY 1
)
SELECT mes AS "Mes", a25 AS "Ventas", a24 AS "Año anterior", a25 / a24 - 1 AS "Crecimiento",
       sum(a25) OVER (ORDER BY mes) AS "Acumulado del año"
FROM m ORDER BY mes;
