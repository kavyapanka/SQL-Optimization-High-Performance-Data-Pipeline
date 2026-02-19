
-- AFTER OPTIMIZATION
-- Uses proper joins, selective filters, and index-friendly conditions

SELECT 
    o.OrderID,
    o.CustomerID,
    o.OrderDate,
    od.ProductID,
    od.Quantity
FROM Orders o
JOIN OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN Customers c 
    ON o.CustomerID = c.CustomerID
WHERE od.Quantity > 10
  AND c.Region = 'North'
  AND o.OrderDate >= '2023-01-01'
ORDER BY o.OrderDate;

-- Recommended indexes:
-- CREATE INDEX idx_orders_orderdate ON Orders(OrderDate);
-- CREATE INDEX idx_orderdetails_quantity ON OrderDetails(Quantity);
-- CREATE INDEX idx_customers_region ON Customers(Region);
