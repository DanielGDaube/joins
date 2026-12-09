SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName FROM products p 
INNER JOIN categories c ON p.CategoryID = c.CategoryID 
ORDER BY CategoryName, ProductName;

SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName FROM products p 
INNER JOIN suppliers s ON p.SupplierID = s.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;