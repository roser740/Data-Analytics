  -- Creció de la base de dades
    CREATE DATABASE IF NOT EXISTS qualitat_aire;
    USE qualitat_aire;

    -- Creació de la taules
    CREATE TABLE IF NOT EXISTS estacions_meteo (
        CODI_ESTACIO VARCHAR(2) PRIMARY KEY, 
        NOM_ESTACIO text, 
        CODI_TIPUS text, 
        LATITUD double, 
        LONGITUD double, 
        Georeferencia text, 
        EMPLACAMENT text, 
        CODI_MUNICIPI text, 
        ALTITUD double, 
        NOM_MUNICIPI text, 
        CODI_COMARCA text, 
        NOM_COMARCA text, 
        CODI_PROVINCIA text, 
        NOM_PROVINCIA text, 
        CODI_XARXA int, 
        NOM_XARXA text, 
        CODI_ESTAT int, 
        NOM_ESTAT text, 
        DATA_ALTA datetime);


  -- Càrrega dades

  LOAD DATA INFILE 'C:\\DADES\\estacions_meteo.csv' 
    INTO TABLE estacions_meteo FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;


    CREATE TABLE IF NOT EXISTS variables_meteo (
        CODI_VARIABLE int PRIMARY KEY, 
        NOM_VARIABLE text, 
        UNITAT text, 
        ACRONIM text, 
        CODI_TIPUS_VAR text, 
        DECIMALS int);

  LOAD DATA INFILE 'C:\\DADES\\variables_meteo.csv' 
    INTO TABLE variables_meteo FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;

    CREATE TABLE IF NOT EXISTS meteo (
        ID VARCHAR(14) PRIMARY KEY, 
        CODI_ESTACIO VARCHAR(2), 
        CODI_VARIABLE int, 
        DATA_LECTURA datetime, 
        DATA_EXTREM datetime, 
        VALOR_LECTURA double, 
        CODI_ESTAT text, 
        CODI_BASE text, 
        DATA datetime, 
        HORA int,
        CONSTRAINT fk_meteo_estacio
            FOREIGN KEY (CODI_ESTACIO) REFERENCES estacions_meteo (CODI_ESTACIO)
            ON UPDATE CASCADE
            ON DELETE RESTRICT,
        CONSTRAINT fk_meteo_variable
            FOREIGN KEY (CODI_VARIABLE) REFERENCES variables_meteo (CODI_VARIABLE)
            ON UPDATE CASCADE
            ON DELETE RESTRICT);

    LOAD DATA INFILE 'C:\\DADES\\meteo.csv' 
    INTO TABLE meteo FIELDS TERMINATED BY ',' ENCLOSED BY '"'  LINES TERMINATED BY '\n'  
    IGNORE 1 ROWS;
    
