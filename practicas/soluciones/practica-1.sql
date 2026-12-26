SELECT c.captacion, sum(v.importe) AS "Ventas", count(DISTINCT v.cliente_id) AS "Clientes que compran",
       sum(v.importe) / count(DISTINCT v.cliente_id) AS "Ventas por cliente"
FROM ventas AS v JOIN cliente AS c USING (cliente_id) GROUP BY c.captacion ORDER BY 2 DESC;
