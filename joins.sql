SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName FROM products p 
INNER JOIN categories c ON p.CategoryID = c.CategoryID 
ORDER BY CategoryName, ProductName;

SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName FROM products p 
INNER JOIN suppliers s ON p.SupplierID = s.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;

SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName, s.CompanyName FROM products p 
INNER JOIN categories c ON p.CategoryID = c.CategoryID
INNER JOIN suppliers s ON p.SupplierID = s.SupplierID
ORDER BY ProductName;

SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName FROM products p 
INNER JOIN categories c ON p.CategoryID = c.CategoryID 
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM products)
ORDER BY CategoryName, ProductName;

SELECT o.OrderID, o.ShipName, o.ShipAddress, s.CompanyName FROM orders o
INNER JOIN shippers s ON o.ShipVia = s. ShipperID
WHERE o.ShipCountry = "Germany";

SELECT o.OrderID, o.OrderDate, o.ShipName, o.ShipAddress FROM orders o
WHERE OrderID IN (SELECT OrderID FROM `order details` WHERE ProductID = 
(SELECT ProductID FROM products WHERE ProductName = "Sasquatch Ale"));