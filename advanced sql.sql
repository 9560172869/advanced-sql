CREATE TABLE Products (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2)

);

INSERT INTO Products VALUES
(1, 'Keyboard', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 2500),
(4, 'Desk', 'Furniture', 5500);

CREATE TABLE Sales (
SaleID INT PRIMARY KEY,
ProductID INT,
Quantity INT,
SaleDate DATE,
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)

);

INSERT INTO Sales VALUES
(1, 1, 4, '2024-01-05'),
(2, 2, 10, '2024-01-06'),
(3, 3, 2, '2024-01-10'),
(4, 4, 1, '2024-01-11');

-- Question 6. Q6. Write a CTE to calculate the total revenue for each product
-- (Revenues = Price × Quantity), and return only products where  revenue > 3000.
--  Ans -> 
WITH ProductRevenue AS ( 
SELECT Products.ProductName, (Products.Price * Sales.Quantity) 
FROM Products 
JOIN Sales ON Products.ProductID = Sales.ProductID 
)

SELECT * FROM ProductRevenue
WHERE (Products.Price * Sales.Quantity) > 3000;

-- Q7. Create a view named vw_CategorySummary that shows: Category, TotalProducts, 
-- AveragePrice.
-- Ans ->  

CREATE VIEW vw_CategorySummary AS 
SELECT Category, COUNT(ProductID), AVG(Price) 
FROM Products 
GROUP BY Category; 

-- Q8. Create an updatable view containing ProductID, ProductName, and Price. Then update 
-- the price of ProductID = 1 using the view.  
-- Ans -> 
CREATE VIEW vw_ProductBasic AS 
SELECT ProductID, ProductName, Price 
FROM Products; 

UPDATE vw_ProductBasic 
SET Price = 1300 
WHERE ProductID = 1;

-- Q9. Create a stored procedure that accepts a category name and returns all products 
-- belonging to that category.  
-- Ans -> 
 
DELIMITER // 
CREATE PROCEDURE GetProductsByCategory(IN input_category VARCHAR(50)) 
BEGIN 
SELECT * FROM Products  
WHERE Category = input_category; 
END // 
DELIMITER ;

-- Q10. Create an AFTER DELETE trigger on the Products table that archives deleted product 
-- rows into a new table ProductArchive.
-- Ans -> 

CREATE TABLE ProductArchive ( 
ProductID INT, 
ProductName VARCHAR(100), 
Category VARCHAR(50), 
Price DECIMAL(10,2), 
DeletedAt TIMESTAMP 
); 
DELIMITER // 
CREATE TRIGGER tr_ArchiveDeletedProduct 
AFTER DELETE ON Products 
FOR EACH ROW 
BEGIN 
INSERT INTO ProductArchive (ProductID, ProductName, Category, Price, DeletedAt) 
VALUES (OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price, 
CURRENT_TIMESTAMP); 
END // 
DELIMITER ; 

