CREATE OR ALTER VIEW VW_CalidadAire_Analisis AS
SELECT 
    h.FECHA,
    YEAR(h.FECHA) AS Ano,
    MONTH(h.FECHA) AS Mes,
    DATENAME(MONTH, h.FECHA) AS Nombre_Mes,
    
    e.Nombre AS Nombre_Estacion,
    e.ID_Estacion,
    e.Latitud,
    e.Longitud,
    
    m.Nombre AS Contaminante,
    m.Abreviatura AS Formula,
    m.Unidad,
    h.VALOR,

    
    CASE 
        -- NO2
        WHEN m.ID_Magnitud = 8 AND h.VALOR <= 40 THEN 'Buena'
        WHEN m.ID_Magnitud = 8 AND h.VALOR <= 90 THEN 'Razonablemente Buena'
        WHEN m.ID_Magnitud = 8 AND h.VALOR <= 120 THEN 'Regular'
        WHEN m.ID_Magnitud = 8 AND h.VALOR <= 230 THEN 'Desfavorable'
        WHEN m.ID_Magnitud = 8 AND h.VALOR > 230 THEN 'Muy Mala'
        -- PM10
        WHEN m.ID_Magnitud = 10 AND h.VALOR <= 20 THEN 'Buena'
        WHEN m.ID_Magnitud = 10 AND h.VALOR <= 40 THEN 'Razonablemente Buena'
        WHEN m.ID_Magnitud = 10 AND h.VALOR <= 50 THEN 'Regular'
        WHEN m.ID_Magnitud = 10 AND h.VALOR <= 100 THEN 'Desfavorable'
        WHEN m.ID_Magnitud = 10 AND h.VALOR > 100 THEN 'Muy Mala'
        -- PM2.5
        WHEN m.ID_Magnitud = 9 AND h.VALOR <= 10 THEN 'Buena'
        WHEN m.ID_Magnitud = 9 AND h.VALOR <= 20 THEN 'Razonablemente Buena'
        WHEN m.ID_Magnitud = 9 AND h.VALOR <= 25 THEN 'Regular'
        WHEN m.ID_Magnitud = 9 AND h.VALOR <= 50 THEN 'Desfavorable'
        WHEN m.ID_Magnitud = 9 AND h.VALOR > 50 THEN 'Muy Mala'
        -- O3
        WHEN m.ID_Magnitud = 14 AND h.VALOR <= 50 THEN 'Buena'
        WHEN m.ID_Magnitud = 14 AND h.VALOR <= 100 THEN 'Razonablemente Buena'
        WHEN m.ID_Magnitud = 14 AND h.VALOR <= 130 THEN 'Regular'
        WHEN m.ID_Magnitud = 14 AND h.VALOR <= 240 THEN 'Desfavorable'
        WHEN m.ID_Magnitud = 14 AND h.VALOR > 240 THEN 'Muy Mala'
        -- SO2
        WHEN m.ID_Magnitud = 1 AND h.VALOR <= 100 THEN 'Buena'
        WHEN m.ID_Magnitud = 1 AND h.VALOR > 100 THEN 'Mala'
        
        ELSE 'Sin Clasificación ICA'
    END AS Calidad_Aire,

   
    CASE 
        -- NO2 (ID 8)
        WHEN m.ID_Magnitud = 8 AND h.VALOR > 230 THEN 5 -- Muy Mala
        WHEN m.ID_Magnitud = 8 AND h.VALOR > 120 THEN 4 -- Desfavorable
        WHEN m.ID_Magnitud = 8 AND h.VALOR > 90 THEN 3  -- Regular
        WHEN m.ID_Magnitud = 8 AND h.VALOR > 40 THEN 2  -- Razonable
        WHEN m.ID_Magnitud = 8 THEN 1                   -- Buena

        -- PM10 (ID 10)
        WHEN m.ID_Magnitud = 10 AND h.VALOR > 100 THEN 5
        WHEN m.ID_Magnitud = 10 AND h.VALOR > 50 THEN 4
        WHEN m.ID_Magnitud = 10 AND h.VALOR > 40 THEN 3
        WHEN m.ID_Magnitud = 10 AND h.VALOR > 20 THEN 2
        WHEN m.ID_Magnitud = 10 THEN 1

        -- PM2.5 (ID 9)
        WHEN m.ID_Magnitud = 9 AND h.VALOR > 50 THEN 5
        WHEN m.ID_Magnitud = 9 AND h.VALOR > 25 THEN 4
        WHEN m.ID_Magnitud = 9 AND h.VALOR > 20 THEN 3
        WHEN m.ID_Magnitud = 9 AND h.VALOR > 10 THEN 2
        WHEN m.ID_Magnitud = 9 THEN 1

        -- O3 (ID 14)
        WHEN m.ID_Magnitud = 14 AND h.VALOR > 240 THEN 5
        WHEN m.ID_Magnitud = 14 AND h.VALOR > 130 THEN 4
        WHEN m.ID_Magnitud = 14 AND h.VALOR > 100 THEN 3
        WHEN m.ID_Magnitud = 14 AND h.VALOR > 50 THEN 2
        WHEN m.ID_Magnitud = 14 THEN 1

        -- SO2 (ID 1)
        WHEN m.ID_Magnitud = 1 AND h.VALOR > 100 THEN 5 
        WHEN m.ID_Magnitud = 1 THEN 1                   

        ELSE 0 -- Solo quedará en 0 lo que NO tenga clasificación (Hidrocarburos, etc.)
    END AS Indice_Peligrosidad

FROM HistoricoAire h
LEFT JOIN DIM_Estaciones e ON h.ESTACION = e.ID_Estacion
LEFT JOIN DIM_Magnitudes m ON h.MAGNITUD = m.ID_Magnitud;



CREATE VIEW VW_Auditoria_Datos AS
SELECT 
    YEAR(FECHA) as Ano,
    COUNT(*) as Total_Registros,
    COUNT(CASE WHEN VALOR IS NULL THEN 1 END) as Nulos
FROM HistoricoAire
GROUP BY YEAR(FECHA);






