IF OBJECT_ID('HistoricoAire', 'U') IS NOT NULL DROP TABLE HistoricoAire;

CREATE TABLE HistoricoAire (
    FECHA DATE NOT NULL,         
    ESTACION INT NOT NULL,       
    MAGNITUD INT NOT NULL,      
    VALOR FLOAT,                 
    
    Fecha_Carga DATETIME DEFAULT GETDATE() 
);