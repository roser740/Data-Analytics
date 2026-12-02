
USE qualitat_aire;

-- Creació de la taules
CREATE TABLE IF NOT EXISTS municipis (
    CODI_INE VARCHAR(5) PRIMARY KEY, 
    MUNICIPI text, 
    CODI_COMARCA VARCHAR(2), 
    NOM_COMARCA text);

LOAD DATA INFILE 'C:\\dades\\municipis.csv' 
    INTO TABLE municipis FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;
    
CREATE TABLE IF NOT EXISTS estacions_qualitat (
    CODI_EOI VARCHAR(8) PRIMARY KEY,  
    NOM_ESTACIO text, 
    TIPUS_ESTACIO text, 
    CODI_INE VARCHAR(5), 
    MUNICIPI text, 
    CODI_COMARCA VARCHAR(2), 
    NOM_COMARCA text, 
    ALTITUD int);

LOAD DATA INFILE 'C:\\dades\\estacions_qualitat.csv' 
    INTO TABLE estacions_qualitat FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;


CREATE TABLE IF NOT EXISTS variables_qualitat (
    MAGNITUD int PRIMARY KEY, 
    CONTAMINANT VARCHAR(8), 
    UNITATS VARCHAR(8));

LOAD DATA INFILE 'C:\\dades\\variables_qualitat.csv' 
    INTO TABLE variables_qualitat FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;


CREATE TABLE IF NOT EXISTS finestres_ozo (
    DATA DATETIME NOT NULL,
    MAX_OZO_8h DOUBLE,
    CODI_INE VARCHAR(5) NOT NULL,
    SUPERA_LIMIT_UE TINYINT NULL,
    PRIMARY KEY (DATA, CODI_INE),
    CONSTRAINT fk_finestres_municipi
        FOREIGN KEY (CODI_INE) REFERENCES municipis (CODI_INE)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

LOAD DATA INFILE 'C:\\dades\\finestres_ozo.csv' 
    INTO TABLE finestres_ozo FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;

CREATE TABLE IF NOT EXISTS registre_qualitat (
        CODI_EOI VARCHAR(8) NOT NULL,
        CODI_ESTACIO VARCHAR(2) NULL,
        MAGNITUD int NOT NULL, 
        DATA datetime NOT NULL,
        HORA int NOT NULL, 
        value double,
        PRIMARY KEY (CODI_EOI, MAGNITUD, DATA, HORA),
        CONSTRAINT fk_registre_estacio
            FOREIGN KEY (CODI_EOI) REFERENCES estacions_qualitat (CODI_EOI)
            ON UPDATE CASCADE
            ON DELETE RESTRICT,
        CONSTRAINT fk_registre_variable
            FOREIGN KEY (MAGNITUD) REFERENCES variables_qualitat (MAGNITUD)
            ON UPDATE CASCADE
            ON DELETE RESTRICT
);

CREATE INDEX idx_meteo_estacio_data_hora
ON meteo (CODI_ESTACIO, DATA, HORA);

CREATE INDEX idx_registre_estacio_data_hora
ON registre_qualitat (CODI_ESTACIO, DATA, HORA);

LOAD DATA INFILE 'C:\\dades\\registres_qualitat.csv' 
    INTO TABLE registre_qualitat FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;
