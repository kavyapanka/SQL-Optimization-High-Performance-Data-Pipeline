
-- BEFORE OPTIMIZATION
-- Slow due to unnecessary subqueries, redundant filtering, and no indexing usage

SELECT *
FROM Orders
WHERE OrderID IN (
    SELECT OrderID
    FROM OrderDetails
    WHERE Quantity > 10
)
AND CustomerID IN (
    SELECT CustomerID
    FROM Customers
    WHERE Region = 'North'
)
AND OrderDate >= '2023-01-01'
ORDER BY OrderDate;
