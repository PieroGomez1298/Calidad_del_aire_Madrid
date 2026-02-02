-- TABLA DE MAGNITUDES (CONTAMINANTES)
CREATE TABLE DIM_Magnitudes (
    ID_Magnitud INT PRIMARY KEY, 
    Nombre VARCHAR(100),         
    Abreviatura VARCHAR(20),    
    Unidad VARCHAR(20)       
);

INSERT INTO DIM_Magnitudes (ID_Magnitud, Nombre, Abreviatura, Unidad) VALUES
(1, 'Dióxido de Azufre', 'SO2', 'µg/m³'),
(6, 'Monóxido de Carbono', 'CO', 'mg/m³'),
(7, 'Monóxido de Nitrógeno', 'NO', 'µg/m³'),
(8, 'Dióxido de Nitrógeno', 'NO2', 'µg/m³'),
(9, 'Partículas < 2.5 µm', 'PM2.5', 'µg/m³'),
(10, 'Partículas < 10 µm', 'PM10', 'µg/m³'),
(12, 'Óxidos de Nitrógeno', 'NOx', 'µg/m³'),
(14, 'Ozono', 'O3', 'µg/m³'),
(20, 'Tolueno', 'TOL', 'µg/m³'),
(30, 'Benceno', 'BEN', 'µg/m³'),
(35, 'Etilbenceno', 'EBE', 'µg/m³'),
(37, 'Metaxileno', 'MXY', 'µg/m³'),
(38, 'Paraxileno', 'PXY', 'µg/m³'),
(39, 'Ortoxileno', 'OXY', 'µg/m³'),
(42, 'Hidrocarburos totales', 'TCH', 'mg/m³'),
(43, 'Metano', 'CH4', 'mg/m³'),
(44, 'Hidrocarburos no metánicos', 'NMHC', 'mg/m³');



-- TABLA DE ESTACIONES
IF OBJECT_ID('DIM_Estaciones', 'U') IS NOT NULL DROP TABLE DIM_Estaciones;

CREATE TABLE DIM_Estaciones (
    ID_Estacion INT PRIMARY KEY,
    Codigo_Completo VARCHAR(20),
    Nombre VARCHAR(100),
    Latitud FLOAT,           
    Longitud FLOAT
);


INSERT INTO DIM_Estaciones (ID_Estacion, Codigo_Completo, Nombre, Latitud, Longitud) VALUES
(4, '28079004', 'Pza. de España', 40.423853, -3.712247),
(8, '28079008', 'Escuelas Aguirre', 40.42156, -3.68231),
(16, '28079016', 'Arturo Soria', 40.44005, -3.63924),
(17, '28079017', 'Villaverde Alto', 40.34715, -3.71331),
(18, '28079018', 'C/Farolillo', 40.39478, -3.73184),
(24, '28079024', 'Casa de Campo', 40.41935, -3.74734),
(27, '28079027', 'Barajas', 40.46510, -3.58002),
(35, '28079035', 'Pza. del Carmen', 40.41920, -3.70317),
(36, '28079036', 'Moratalaz', 40.40795, -3.64531),
(38, '28079038', 'Cuatro Caminos', 40.44554, -3.70713),
(39, '28079039', 'Barrio del Pilar', 40.47823, -3.71153),
(40, '28079040', 'Vallecas', 40.38814, -3.65152),
(47, '28079047', 'Méndez Álvaro', 40.39809, -3.68681),
(48, '28079048', 'P. Castellana', 40.43989, -3.69037),
(49, '28079049', 'Retiro', 40.41117, -3.68250),
(50, '28079050', 'Pza. Castilla', 40.46557, -3.68876),
(54, '28079054', 'Ensanche Vallecas', 40.37301, -3.61214),
(55, '28079055', 'Urb. Embajada', 40.46236, -3.58056),
(56, '28079056', 'Plaza Elíptica', 40.38503, -3.71876),
(57, '28079057', 'Sanchinarro', 40.49109, -3.66913),
(58, '28079058', 'El Pardo', 40.51807, -3.77461),
(59, '28079059', 'Parque Juan Carlos I', 40.46073, -3.61634),
(60, '28079060', 'Tres Olivos', 40.50055, -3.68973);

INSERT INTO DIM_Estaciones (ID_Estacion, Codigo_Completo, Nombre, Latitud, Longitud) 
VALUES
(11, '28079011', 'Av. Ramón y Cajal', 40.45147, -3.67735);