USE revenue_project;
DROP TABLE online_retail;

CREATE TABLE online_retail (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate VARCHAR(30),
    Price DECIMAL(10,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(50)
);online_retailonline_retail
DROP TABLE online_retail;

CREATE TABLE online_retail (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    Price DECIMAL(10,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(50)
);
LOAD DATA LOCAL INFILE 'C:/Users/91989/Desktop/MBA ANALYTICS PORTFOLIO/Revenue Leakage & Profitability Diagnostic/archive/online_retail_II.csv'
INTO TABLE online_retail
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country);

LOAD DATA LOCAL INFILE 'C:/Users/91989/Desktop/MBA ANALYTICS PORTFOLIO/Revenue Leakage & Profitability Diagnostic/archive/online_retail_II.csv'
INTO TABLE online_retail
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country);

SELECT * FROM online_retail 
WHERE Price > 99999999.99 OR Price < -99999999.99;
ALTER TABLE online_retail ADD COLUMN Revenue DECIMAL(12,2);
ALTER TABLE online_retail ADD COLUMN OrderType VARCHAR(20);
ALTER TABLE online_retail ADD COLUMN ProductCategory VARCHAR(20);
ALTER TABLE online_retail ADD COLUMN CustomerType VARCHAR(20);
UPDATE online_retail SET Revenue = Quantity * Price;

UPDATE online_retail SET OrderType = IF(LEFT(Invoice,1) = 'C', 'Cancelled', 'Normal');

UPDATE online_retail SET ProductCategory = IF(Description LIKE '%POSTAGE%' OR Description = 'Manual', 'Exclude', 'Product');

UPDATE online_retail SET CustomerType = IF(CustomerID IS NULL OR CustomerID = '', 'Guest', 'Registered');
SET SQL_SAFE_UPDATES = 0;
USE revenue_project;
SET SQL_SAFE_UPDATES = 0;
SELECT Invoice, Quantity, Price, Revenue, OrderType, ProductCategory, CustomerType 
FROM online_retail 
LIMIT 10;
SELECT Invoice, Quantity, Revenue, OrderType 
FROM online_retail 
WHERE Invoice LIKE 'C%' 
LIMIT 5;