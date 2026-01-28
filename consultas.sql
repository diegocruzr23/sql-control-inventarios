-- 1. Productos con stock por debajo del mínimo
SELECT 
    nombre,
    stock,
    stock_minimo
FROM productos
WHERE stock < stock_minimo;


-- 2. Movimientos por producto
SELECT 
    p.nombre,
    COUNT(m.id) AS total_movimientos
FROM productos p
LEFT JOIN movimientos m ON p.id = m.producto_id
GROUP BY p.nombre
ORDER BY total_movimientos DESC;


-- 3. Total de entradas y salidas por producto
SELECT 
    p.nombre,
    SUM(CASE WHEN m.tipo = 'Entrada' THEN m.cantidad ELSE 0 END) AS total_entradas,
    SUM(CASE WHEN m.tipo = 'Salida' THEN m.cantidad ELSE 0 END) AS total_salidas
FROM productos p
LEFT JOIN movimientos m ON p.id = m.producto_id
GROUP BY p.nombre;


-- 4. Productos sin movimientos registrados
SELECT 
    p.nombre
FROM productos p
LEFT JOIN movimientos m ON p.id = m.producto_id
WHERE m.id IS NULL;
