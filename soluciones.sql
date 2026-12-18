-- RetailChain - UNION y UNION ALL
-- Autor: Franco Hernandez
-- Fecha: completar con fecha de entrega


-- CONSULTA 1: UNION
-- Reporte de Catalogo Unificado
-- Mostrar los productos unicos de ambas sucursales.

SELECT
    id_producto,
    nombre_producto,
    categoria
FROM inventario_sucursal_norte

UNION

SELECT
    id_producto,
    nombre_producto,
    categoria
FROM inventario_sucursal_sur

ORDER BY id_producto;


-- CONSULTA 2: UNION ALL
-- Auditoria de Stock Total
-- Mostrar todos los registros de ambas sucursales.

SELECT
    'Norte' AS sucursal,
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_norte

UNION ALL

SELECT
    'Sur' AS sucursal,
    id_producto,
    nombre_producto,
    categoria,
    stock
FROM inventario_sucursal_sur

ORDER BY id_producto;


-- CONSULTA 3: COMPARACION DE RESULTADOS

-- Cantidad de filas con UNION

SELECT COUNT(*) AS filas_union
FROM (
    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_norte

    UNION

    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_sur
) AS resultado_union;


-- Cantidad de filas con UNION ALL

SELECT COUNT(*) AS filas_union_all
FROM (
    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_norte

    UNION ALL

    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_sur
) AS resultado_union_all;
