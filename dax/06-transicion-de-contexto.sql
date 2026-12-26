WITH p AS (SELECT producto_id, sum(importe) AS total FROM ventas GROUP BY producto_id)
SELECT sum(total) AS "Ventas totales", sum(total) AS "Suma por producto", avg(total) AS "Media por producto",
       count(*) FILTER (total > (SELECT avg(total) FROM p)) AS "Productos sobre la media"
FROM p;
