USE AdventureWorks2025


SELECT * FROM Sales.SalesOrderHeader

SELECT
    DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS OrderMonth,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)
HAVING COUNT(*) > 0
ORDER BY OrderMonth ASC;