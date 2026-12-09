SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName FROM products p 
INNER JOIN categories c ON p.CategoryID = c.CategoryID 
ORDER BY CategoryName, ProductName;