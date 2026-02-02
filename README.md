# 🌍 Madrid Air Quality: End-to-End Data Engineering & BI Pipeline

> **Arquitectura de Big Data escalable para el análisis histórico (2001-2025) y monitorización de la calidad del aire en Madrid.**

![Python](https://img.shields.io/badge/Python-3.12-blue?logo=python&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-2022-red?logo=microsoft-sql-server&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-yellow?logo=power-bi&logoColor=black)
![Status](https://img.shields.io/badge/Status-Production%20Ready-success)

## 📋 Resumen del Proyecto

Este proyecto implementa una solución completa de **Ingeniería de Datos** para procesar, almacenar y analizar más de **20 años de datos sobre la calidad de aire en Madrid** del Ayuntamiento de Madrid. 

El objetivo principal es transformar millones de registros de datos crudos (Raw Data) en un **Modelo de Estrella (Star Schema)** optimizado para consultas analíticas de alta velocidad, habilitando una estrategia de **Business Intelligence (Drill-Down)** para saber la evolución de la calidad de aire, la detección de "Zonas Cero Contaminación" y "Zonas de mayor contaminación".

## 🏗️ Arquitectura de la Solución

El flujo de datos (Pipeline) sigue las mejores prácticas de la industria ETL (Extract, Transform, Load):

1.  **Ingesta & Procesamiento (Python + Pandas):**
    * Carga de datasets heterogéneos (formatos variables 2001-2025).
    * **Limpieza Vectorizada:** Optimización de tiempos de ejecución mediante operaciones vectoriales en Pandas (evitando bucles `for`).
    * Normalización de fechas y tratamiento de valores nulos (NaT/NaN).
    * Generación de un *Dataset Maestro* unificado y limpio, listo para ser ingestado por el Data Warehouse en SQL Server.

2.  **Almacenamiento & Modelado (SQL Server):**
    **Modelo en Estrella (Star Schema):** Diseño dimensional para maximizar el rendimiento en Power BI.
    * **Fact Table:** `FACT_HistoricoAire` (+18M registros transaccionales).
    * **Dimensions:** `DIM_Estaciones` (Geoespacial) y `DIM_Magnitudes` (Metadatos químicos).

3.  **Lógica de Negocio (T-SQL):**
    * Creación de Vistas Materializadas para encapsular la lógica. Vista Analítica Maestra (`VW_CalidadAire_Analisis`)
    * Implementación del algoritmo **ICA (Índice de Calidad del Aire)** clasificando dinámicamente el riesgo (Buena, Regular, Muy Mala) según umbrales europeos para NO2, PM10, PM2.5, O3 y SO2.

4. **Visualización (Power BI):**
    * Modelado de datos y medidas **DAX Avanzadas**.
    * Diseño de interfaz UX/UI moderna (Modo Oscuro/Claro, Navegación tipo App).
    * Implementación de **Azure Maps** como radar de vigilancia.

## Características Clave del Dashboard
### 1. Nivel Estratégico: KPIs Dinámicos
Uso de la **"New Card Visual"** para mostrar el estado actual de la ciudad de un vistazo.
* **Innovación:** Implementación de comparativas temporales inteligentes (*"Time Intelligence"*). El sistema detecta automáticamente si el usuario compara un año contra el anterior o un periodo personalizado (ej. 2024 vs 2010).

### 2. Nivel Táctico: "La Batalla de los Contaminantes" (Ribbon Chart)
Un gráfico de cintas que narra la historia de la contaminación.
* **Insight:** Permite visualizar cómo el **NO2** (Tráfico) ha cedido el puesto de "Contaminante Dominante" al **Ozono (O3)** en los últimos años, revelando un cambio estructural en el problema ambiental.

### 3. Nivel Operativo: Radar Geográfico (Azure Maps)
Un mapa interactivo diseñado como centro de control.
* **Normalización del Dato:** Se sustituyó el conteo bruto de días (que sesgaba el análisis a favor de estaciones antiguas) por una métrica de **`% Probabilidad de Riesgo`**.
* Esto permitió identificar que zonas modernas como **Cuatro Caminos** tienen una intensidad de riesgo mayor que estaciones históricas, pese a tener menos datos acumulados.


## 🛠️ Stack Tecnológico

* **Lenguaje:** Python 3.x
* **Librerías Core:** `pandas` (Data Manipulation), `sqlalchemy` & `pyodbc` (Database Connectivity), `pyarrow` (Parquet Engine).
* **Base de Datos:** Microsoft SQL Server (Enterprise/Developer Edition).
* **Visualización:** Power BI (Conexión DirectQuery/Import).
* **IDE:** Visual Studio Code & SSMS.

## 🚀 Características Clave

* **Rendimiento:** Reducción del tiempo de procesamiento ETL a **segundos** mediante vectorización.
* **Escalabilidad:** Arquitectura preparada para ingerir nuevos años sin modificar el código base (Modo `Append`).
* **Calidad del Dato:** Auditoría automática de duplicados y validación de integridad referencial entre tablas de Hechos y Dimensiones.
* **Geospatial Ready:** Enriquecimiento de dimensiones con coordenadas (Lat/Lon) exactas para visualización en mapas interactivos.

## 💡 Key Technical Highlights

Este proyecto supera los desafíos de un reporte estándar mediante soluciones de ingeniería avanzada:

### 1. Ingeniería de Datos (Python & SQL)
* **Homogeneización de 25 Años de Historia:** Pipeline en Python diseñado para ingerir y normalizar archivos con estructuras cambiantes (2001-2025), gestionando inconsistencias de codificación y formatos.
* **Push-Down de Lógica de Negocio:** Traslado de la lógica de cálculo compleja (Índice de Peligrosidad según normativa UE) al Data Warehouse (SQL) mediante Vistas, liberando carga de procesamiento al motor de visualización.

### 2. Modelado Analítico (DAX Avanzado)
* **Normalización Estadística:** Desarrollo de algoritmos DAX para eliminar el "Sesgo de Volumen", permitiendo comparar la peligrosidad de estaciones nuevas vs. antiguas mediante probabilidad porcentual en lugar de totales absolutos.
* **Contexto Dinámico:** Medidas inteligentes que adaptan la comparativa temporal (YoY vs Gaps personalizados) según la selección del usuario en tiempo real.

### 3. Visualización Geoespacial
* **Configuración Radar (Azure Maps):** Implementación de mapas de alto contraste con bloqueo de zoom para monitorización de "Zonas Cero", donde el tamaño de la burbuja responde a la intensidad del riesgo y no a la ubicación física.

# 🏛️ Conclusión General del Proyecto

Este proyecto ha logrado transformar **25 años de "ruido digital"** (millones de registros dispersos y heterogéneos) en una **herramienta de inteligencia estratégica** clara y accionable.

Más allá de la implementación técnica de un pipeline moderno (Python → SQL → Power BI), el verdadero éxito reside en el cambio de paradigma analítico que propone:

1.  **De la Observación a la Precisión:**
    Hemos abandonado los conteos absolutos que sesgaban el análisis histórico. Gracias a la normalización estadística, hemos demostrado que el riesgo real no reside en la antigüedad de la estación, sino en la intensidad actual, que antes quedaban diluidos en el volumen de datos históricos.

2.  **Del Tráfico al Clima:**
    La gestión ya no puede centrarse únicamente en el tráfico (**NO2**), pues los datos evidencian que el **Ozono (O3)** se ha convertido en el nuevo desafío dominante asociado al cambio climático.

3.  **Valor para la Ciudad:**
    Hemos entregado un sistema que no solo reporta el pasado, sino que monitorea el presente. La capacidad de detectar "Zonas Cero" en tiempo real y visualizar tendencias dinámicas empodera a la administración para pasar de políticas genéricas a **intervenciones quirúrgicas** basadas en evidencia.

---

### 🎯 Impacto Final

En definitiva, este trabajo demuestra que la Ingeniería de Datos, cuando se combina con una visión de negocio clara, tiene el poder de convertir tablas ilegibles en **soluciones de salud pública**.

> *"No hemos construido simplemente un dashboard; hemos construido un **sistema de vigilancia epidemiológica ambiental** que permite a Madrid entender no solo **cuánto** se contamina, sino **quién, dónde y por qué**, sentando las bases para una gestión urbana más inteligente y saludable."*

## 📂 Estructura del Repositorio

```text
├── sql/
│   ├── 01_Dimensions_Setup.sql  
│   ├── 02_Fact_Table_Index.sql   
│   └── 03_View_ICA_Logic.sql    
├── Power_Bi/
│   └── ETL_Process_OptimizedDashboard_Calidad_Aire_Madrid.pbip
│── .gitignore
│── analisis_aire.ipynb
│── calidad_aire_madrid.parquet
│── README.md
└── requirements.txt