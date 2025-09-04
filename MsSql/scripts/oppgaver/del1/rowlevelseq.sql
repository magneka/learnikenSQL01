CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    SalesPerson NVARCHAR(50),
    Customer NVARCHAR(50),
    SalesAmount DECIMAL(10, 2)
)

INSERT INTO Sales (SalesPerson, Customer, SalesAmount) VALUES
('HansMartin', 'ADECCO', 100000.00),
('OlavKindt', 'Sparebanken Norge', 150000.00),
('EndreLidal', 'Vegdirektoratet', 200000.00),
('HansMartin', 'Rederiet Oddfjell', 250000.00),
('OlavKindt', 'Helse Vest', 300000.00)
GO

SELECT * FROM sales

--- ....

EXECUTE AS USER = 'HansMartin'
SELECT * FROM Sales
REVERT;

DROP SECURITY POLICY SalesSecurityPolicy;
DROP FUNCTION dbo.fn_SalesSecurityPredicate;
DROP USER HansMartin;
DROP TABLE Sales;