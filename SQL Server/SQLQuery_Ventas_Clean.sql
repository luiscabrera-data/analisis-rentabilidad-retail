USE Tienda

-- VER TIPO DE DATO DE CADA COLUMNA
exec sp_help 'Ventas'
 
 -- VER LA CANTIDAD IGUAL A 0
SELECT SUM(CASE WHEN Cantidad < 1 THEN 1 ELSE 0 END) AS NEGATIVOS_CANTIDAD
FROM Ventas

-- VER QUE FILA TIENE CANTIDAD 0
SELECT * FROM Ventas WHERE Cantidad = 0

-- VER SI LAS COLUMNA TEXTO TIENE BASURA ???

SELECT SUM(CASE WHEN MetodoPago = '???' THEN 1 ELSE 0 END) AS CANTIDAD_TEXTO_BASURA
FROM Ventas

-- VER LA Ventas_ID REPETIDAS
SELECT Venta_ID, COUNT(Venta_ID) AS CANTIDAD_VENTA_ID_REPETIDA
FROM Ventas
GROUP BY Venta_ID
ORDER BY CANTIDAD_VENTA_ID_REPETIDA DESC


-- VER LA CANTIDAD DE VENTAS_ID REPETIDAS
SELECT COUNT(*) - COUNT(distinct Venta_ID) AS CANTIDAD_REPETIDAS
FROM Ventas
ORDER BY CANTIDAD_REPETIDAS DESC;


---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------CREACION TABLA VENTAS_CLEAN-------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Ventas_Clean (
	Venta_ID   INT,
	Fecha   DATE,
	Cliente_ID   INT,
	Producto_ID   INT,
	Trabajador_ID   INT,
	Cantidad   INT,
	MetodoPago   NVARCHAR(50),
	Flag_Cantidad_Valida   BIT
)

INSERT INTO Ventas_Clean
SELECT
	TRY_CAST(Venta_ID AS INT),
	TRY_CAST(Fecha AS DATE),
	TRY_CAST(Cliente_ID AS INT),
	TRY_CAST(Producto_ID AS INT),
	TRY_CAST(Trabajador_ID AS INT),
	TRY_CAST(Cantidad AS INT),
	TRY_CAST(TRIM(MetodoPago) AS NVARCHAR(50)),
	
	CASE WHEN Cantidad > 0 THEN 1 ELSE 0 END AS Flag_Cantidad_Valida
FROM Ventas

SELECT * FROM Ventas_Clean
SELECT * FROM Ventas