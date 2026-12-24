USE OlistDW;
GO
IF OBJECT_ID('etl.PackageRunLog') IS NULL
CREATE TABLE etl.PackageRunLog (
    RunID INT IDENTITY(1,1) PRIMARY KEY, PackageName NVARCHAR(100),
    StartTime DATETIME2(0) DEFAULT SYSDATETIME(), EndTime DATETIME2(0),
    Status NVARCHAR(20), RowsRead INT, RowsInserted INT, RowsUpdated INT,
    RowsRejected INT, ErrorMessage NVARCHAR(MAX));

IF OBJECT_ID('etl.ErrorRows') IS NULL
CREATE TABLE etl.ErrorRows (
    ErrorID INT IDENTITY(1,1) PRIMARY KEY, RunID INT, SourceTable NVARCHAR(100),
    BusinessKey NVARCHAR(200), ErrorCode INT, ErrorColumn INT,
    RawRow NVARCHAR(MAX), LoggedAt DATETIME2(0) DEFAULT SYSDATETIME());

IF OBJECT_ID('etl.LoadWatermark') IS NULL
CREATE TABLE etl.LoadWatermark (
    TableName NVARCHAR(100) PRIMARY KEY, LastLoadedTimestamp DATETIME2(0));

IF OBJECT_ID('etl.DQResult') IS NULL
CREATE TABLE etl.DQResult (
    RunID INT, RuleName NVARCHAR(100), RowsChecked INT, RowsFailed INT,
    Severity NVARCHAR(20));
GO
-- Titik awal watermark
IF NOT EXISTS (SELECT 1 FROM etl.LoadWatermark WHERE TableName = 'FactSales')
    INSERT etl.LoadWatermark VALUES ('FactSales', '1900-01-01');
GO