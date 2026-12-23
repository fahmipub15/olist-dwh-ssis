-- 1. Dua database: data mentah dan warehouse
IF DB_ID('OlistStaging') IS NULL CREATE DATABASE OlistStaging;
IF DB_ID('OlistDW') IS NULL CREATE DATABASE OlistDW;
GO
-- 2. Log tidak membengkak saat load berulang
ALTER DATABASE OlistStaging SET RECOVERY SIMPLE;
ALTER DATABASE OlistDW SET RECOVERY SIMPLE;
GO
-- 3. Schema staging
USE OlistStaging;
GO
IF SCHEMA_ID('stg') IS NULL EXEC('CREATE SCHEMA stg');
GO
-- 4. Schema warehouse dan kontrol ETL
USE OlistDW;
GO
IF SCHEMA_ID('dw') IS NULL EXEC('CREATE SCHEMA dw');
IF SCHEMA_ID('etl') IS NULL EXEC('CREATE SCHEMA etl');
GO