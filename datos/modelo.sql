-- Las mismas tablas que el proyecto de Power BI, leídas de los CSV con DuckDB.
CREATE VIEW ventas AS
SELECT l.*, p.cliente_id, CAST(p.fecha AS DATE) AS fecha, p.canal, p.estado,
       l.unidades * l.precio * (1 - l.descuento) AS importe
FROM read_csv('datos/lineas_pedido.csv') AS l
LEFT JOIN read_csv('datos/pedidos.csv') AS p USING (pedido_id);

CREATE VIEW producto AS SELECT * FROM read_csv('datos/productos.csv');

CREATE VIEW cliente AS SELECT * FROM read_csv('datos/clientes.csv');

CREATE VIEW fecha AS
SELECT CAST(dia AS DATE) AS dia,
       year(dia) AS anio,
       month(dia) AS mes,
       'T' || quarter(dia) AS trimestre,
       CASE WHEN isodow(dia) < 6 THEN 'Sí' ELSE 'No' END AS laborable
FROM generate_series(DATE '2024-01-01', DATE '2025-12-31', INTERVAL 1 DAY) AS t(dia);
