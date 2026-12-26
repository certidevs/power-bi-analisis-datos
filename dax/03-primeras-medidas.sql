SELECT canal, sum(importe) AS "Ventas", count(DISTINCT pedido_id) AS "Pedidos",
       sum(importe) / count(DISTINCT pedido_id) AS "Gasto medio"
FROM ventas GROUP BY canal ORDER BY 2 DESC;
