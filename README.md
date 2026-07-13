# Análisis de Rentabilidad — Retail de Tecnología

Análisis de rentabilidad y rendimiento comercial para una tienda de tecnología, con foco en identificar qué productos generan mayor margen real, qué zonas y vendedores rinden mejor, y el impacto de las devoluciones sobre la rentabilidad.

## Contexto del Problema

El negocio reportaba buen volumen de ventas pero sentía que las ganancias no se reflejaban proporcionalmente. El objetivo fue identificar qué productos y zonas realmente generan margen (no solo ingreso), y cuantificar el impacto de las devoluciones.

## Stack Técnico

- **SQL Server** — Limpieza de datos y análisis de negocio
- **Power BI** — Dashboard ejecutivo con KPIs de rentabilidad

## Estructura del Repositorio

```
├── SQL Server/
│   ├── Ventas_Data_Cruda.sql       # Dataset original
│   ├── SQLQuery_Ventas_Clean.sql   # Auditoría y limpieza de datos
│   └── SQLQuery_Consultas_Negocio.sql  # 6 consultas de negocio
├── Power Bi/
│   └── Dashboard_Reporte.pbix
└── Reporte/
    └── Reporte_Proyecto_TecnoMarket_Peru.docx
```

## Proceso

1. **Auditoría (SQL Server)** — Verificación de tipos de dato, duplicados, valores en cero, texto corrupto
2. **Limpieza (SQL Server)** — Creación de tabla `Ventas_Clean` con `TRY_CAST` para conversión segura de tipos y flag de validación para ventas con cantidad cero
3. **Análisis (SQL Server)** — 6 consultas respondiendo preguntas clave de rentabilidad, usando window functions (`LAG`) para comparación mensual
4. **Visualización (Power BI)** — Dashboard con KPIs de ingreso, margen, ticket promedio y evolución temporal

## Hallazgos Principales

- Identificación del producto con mayor margen real vs. mayor volumen de ventas (no siempre coinciden)
- Comparación de ingreso y margen por zona geográfica
- Cuantificación del costo de las devoluciones sobre el ingreso total, con desglose por motivo
- Ranking de vendedores por ticket promedio y volumen total
- Evolución mes a mes del ingreso y margen, usando funciones de ventana para comparar contra el período anterior

## Nota

Este proyecto utiliza un dataset simulado con problemas de calidad de datos intencionales (registros con cantidad cero, texto sin normalizar) para replicar condiciones reales de trabajo con datos de producción.
