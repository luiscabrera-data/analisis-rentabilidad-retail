USE Tienda

SELECT TOP 5 * FROM Clientes
SELECT TOP 5 * FROM Trabajadores
SELECT TOP 5 * FROM Zonas
SELECT TOP 5 * FROM Productos
SELECT TOP 5 * FROM Ventas_Clean
SELECT TOP 5 * FROM Devoluciones

-- ¿Qué producto me deja más ganancia real?
SELECT PR.Nombre,
SUM(VC.Cantidad) AS CANTIDAD_VENDIDA,
AVG(PR.Precio_Venta - PR.Precio_Costo) AS GANANCIA_POR_UNIDAD, 
SUM((PR.Precio_Venta - PR.Precio_Costo) * VC.Cantidad) AS GANANCIA_TOTAL, 
(SUM((PR.Precio_Venta - PR.Precio_Costo)* VC.Cantidad) / SUM(PR.Precio_Venta * VC.Cantidad))*100  AS MARGEN_GANANCIA
FROM Productos AS PR
JOIN Ventas_Clean AS VC ON PR.Producto_ID = VC.Producto_ID
WHERE VC.Flag_Cantidad_Valida = 1
GROUP BY PR.Nombre
ORDER BY GANANCIA_TOTAL DESC


-- ¿Qué zona genera más ingresos y margen?
SELECT ZO.Ciudad, SUM(PR.Precio_Venta * VC.Cantidad) AS INGRESO_TOTAL, 
(sum((pr.Precio_Venta - pr.Precio_Costo) * vc.Cantidad ) / SUM(PR.Precio_Venta * VC.Cantidad)) * 100 AS MARGEN
FROM Zonas AS ZO
JOIN Trabajadores AS T ON ZO.Zona_ID = T.ZonaID
JOIN Ventas_Clean AS VC ON T.Trabajador_ID = VC.Trabajador_ID
JOIN Productos AS PR ON VC.Producto_ID = PR.Producto_ID
GROUP BY ZO.Ciudad
ORDER BY INGRESO_TOTAL DESC



-- ¿Cuánto me están costando las devoluciones?
WITH total AS (
    SELECT COUNT(*) AS total_ventas FROM Ventas_Clean
    WHERE Flag_Cantidad_Valida = 1
)
SELECT 
    COUNT(D.Devolucion_ID) AS total_devoluciones,
    T.total_ventas,
    ROUND(COUNT(D.Devolucion_ID) * 100.0 / T.total_ventas, 2) AS porcentaje_devoluciones,
    SUM(V.Cantidad * P.Precio_Venta) AS ingreso_perdido
FROM Devoluciones D
JOIN Ventas_Clean V ON D.Venta_ID = V.Venta_ID
JOIN Productos P ON V.Producto_ID = P.Producto_ID
CROSS JOIN total T
GROUP BY T.total_ventas

SELECT Motivo, COUNT(*) AS cantidad
FROM Devoluciones
GROUP BY Motivo
ORDER BY cantidad DESC





SELECT TOP 5 * FROM Clientes
SELECT TOP 5 * FROM Trabajadores
SELECT TOP 5 * FROM Zonas
SELECT TOP 5 * FROM Productos
SELECT TOP 5 * FROM Ventas_Clean
SELECT TOP 5 * FROM Devoluciones;




-- ¿Cuál es el ticket promedio por tipo de cliente?
SELECT 
    C.TipoCliente, ROUND(SUM(V.Cantidad * P.Precio_Venta) / COUNT(DISTINCT V.Venta_ID), 2) AS TICKET_PROMEDIO
FROM Clientes AS C
JOIN Ventas_Clean AS V ON C.Cliente_ID = V.Cliente_ID
JOIN Productos AS P ON V.Producto_ID = P.Producto_ID
GROUP BY C.TipoCliente;


-- ¿Qué vendedor rinde mejor?
SELECT TB.Nombre, COUNT(V.Venta_ID) AS Total_Ventas_Atendidas, 
SUM(P.Precio_Venta * V.Cantidad) AS TOTAL_VENDIDO,
ROUND(SUM(P.Precio_Venta * V.Cantidad) / COUNT(V.Venta_ID), 2) AS Ticket_Promedio 
FROM Trabajadores AS TB
JOIN Ventas_Clean AS V ON TB.Trabajador_ID = V.Trabajador_ID
JOIN Productos AS P ON V.Producto_ID = P.Producto_ID
GROUP BY TB.Nombre
ORDER BY TOTAL_VENDIDO DESC
    

-- ¿Cómo evolucionaron las ventas mes a mes?
WITH ventas_mes AS (
    SELECT  MONTH(V.Fecha) AS mes,
            SUM(P.Precio_Venta * V.Cantidad) AS total_vendido,
            SUM((P.Precio_Venta - P.Precio_Costo) * V.Cantidad) AS ganancia_total
    FROM Productos AS P
    JOIN Ventas_Clean AS V ON P.Producto_ID = V.Producto_ID
    WHERE V.Flag_Cantidad_Valida = 1
    GROUP BY MONTH(V.Fecha)
),

mes_anterior AS (
    SELECT *,LAG(total_vendido) OVER(ORDER BY mes) AS vendido_mes_anterior
    FROM ventas_mes
),

variacion AS (
    SELECT *,total_vendido - vendido_mes_anterior AS variacion_ingreso
    FROM mes_anterior
)

SELECT *
FROM variacion


