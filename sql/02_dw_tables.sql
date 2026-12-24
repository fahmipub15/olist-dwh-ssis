USE OlistDW;
GO
-- Fakta di-drop dulu karena bergantung pada dimensi
DROP TABLE IF EXISTS dw.FactSales;
DROP TABLE IF EXISTS dw.DimDate, dw.DimCustomer, dw.DimProduct, dw.DimSeller;
GO
CREATE TABLE dw.DimDate (
    DateKey INT PRIMARY KEY, FullDate DATE, [Year] SMALLINT, [Quarter] TINYINT,
    [Month] TINYINT, [MonthName] NVARCHAR(20), DayOfMonth TINYINT,
    [DayName] NVARCHAR(20), IsWeekend BIT);

CREATE TABLE dw.DimCustomer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    customer_unique_id NVARCHAR(50) NOT NULL,
    customer_city NVARCHAR(100), customer_state NVARCHAR(10),
    customer_zip_prefix NVARCHAR(10),
    EffectiveFrom DATETIME2(0) NOT NULL, EffectiveTo DATETIME2(0) NOT NULL,
    IsCurrent BIT NOT NULL, RowHash VARBINARY(32));

CREATE TABLE dw.DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    product_id NVARCHAR(50) NOT NULL UNIQUE,
    category_name_pt NVARCHAR(100), category_name_en NVARCHAR(100),
    product_weight_g INT, product_photos_qty INT);

CREATE TABLE dw.DimSeller (
    SellerKey INT IDENTITY(1,1) PRIMARY KEY,
    seller_id NVARCHAR(50) NOT NULL UNIQUE,
    seller_city NVARCHAR(100), seller_state NVARCHAR(10),
    seller_zip_prefix NVARCHAR(10));

CREATE TABLE dw.FactSales (
    SalesKey INT IDENTITY(1,1) PRIMARY KEY,
    OrderID NVARCHAR(50) NOT NULL, OrderItemNo INT NOT NULL,
    CustomerKey INT NOT NULL REFERENCES dw.DimCustomer,
    ProductKey INT NOT NULL REFERENCES dw.DimProduct,
    SellerKey INT NOT NULL REFERENCES dw.DimSeller,
    PurchaseDateKey INT NOT NULL REFERENCES dw.DimDate,
    DeliveredDateKey INT NOT NULL REFERENCES dw.DimDate,
    EstimatedDeliveryDateKey INT NOT NULL REFERENCES dw.DimDate,
    OrderStatus NVARCHAR(30), Price DECIMAL(10,2), FreightValue DECIMAL(10,2),
    DeliveryDays INT, DeliveryDelayDays INT, IsLateDelivery BIT,
    ReviewScore DECIMAL(3,2), BatchID INT,
    LoadDate DATETIME2(0) DEFAULT SYSDATETIME(),
    UNIQUE (OrderID, OrderItemNo));
GO
-- Baris "unknown" dengan key -1
INSERT dw.DimDate (DateKey) VALUES (-1);

SET IDENTITY_INSERT dw.DimCustomer ON;
INSERT dw.DimCustomer (CustomerKey, customer_unique_id, EffectiveFrom, EffectiveTo, IsCurrent)
VALUES (-1, 'UNKNOWN', '1900-01-01', '9999-12-31', 1);
SET IDENTITY_INSERT dw.DimCustomer OFF;

SET IDENTITY_INSERT dw.DimProduct ON;
INSERT dw.DimProduct (ProductKey, product_id) VALUES (-1, 'UNKNOWN');
SET IDENTITY_INSERT dw.DimProduct OFF;

SET IDENTITY_INSERT dw.DimSeller ON;
INSERT dw.DimSeller (SellerKey, seller_id) VALUES (-1, 'UNKNOWN');
SET IDENTITY_INSERT dw.DimSeller OFF;
GO