Create database Suppliers;
Use Suppliers;
-- 1. DROP OLD TABLES & VIEWS (if exists)
DROP VIEW IF EXISTS Local_Suppliers;
DROP VIEW IF EXISTS Supplier_Product_Summary;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Suppliers;


-- 2. CREATE TABLES

CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    contact_email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    supplier_id INT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);


-- 3. INSERT SAMPLE DATA
INSERT INTO Suppliers VALUES
(1, 'FreshFoods Ltd', 'freshfoods@example.com', 'Mumbai'),
(2, 'AgroMart', 'agromart@example.com', 'Delhi'),
(3, 'GreenHarvest', 'greenharvest@example.com', 'Mumbai');

INSERT INTO Products VALUES
(101, 1, 'Apples', 120.50),
(102, 1, 'Bananas', 45.00),
(103, 2, 'Rice', 800.00),
(104, 3, 'Mangoes', 150.00),
(105, 3, 'Grapes', 90.00);


-- 4. CREATE SIMPLE VIEW

CREATE VIEW Local_Suppliers AS
SELECT supplier_name, contact_email
FROM Suppliers
WHERE city = 'Mumbai';


-- 5. CREATE COMPLEX VIEW

CREATE VIEW Supplier_Product_Summary AS
SELECT s.supplier_id, s.supplier_name, COUNT(p.product_id) AS total_products, 
       SUM(p.price) AS total_price
FROM Suppliers s
LEFT JOIN Products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_id, s.supplier_name;


-- 6. USING VIEWS


-- Get all local suppliers from Mumbai
SELECT * FROM Local_Suppliers;

-- Get product summary for each supplier
SELECT * FROM Supplier_Product_Summary;

-- Filter suppliers with total price above 200
SELECT * FROM Supplier_Product_Summary
WHERE total_price > 200;


-- 7. UPDATE THROUGH VIEW (Only works for non-aggregated view)

UPDATE Local_Suppliers
SET contact_email = 'freshfoods.new@example.com'
WHERE supplier_name = 'FreshFoods Ltd';

-- Check update
SELECT * FROM Suppliers;


-- 8. DROP VIEWS

DROP VIEW Local_Suppliers;
DROP VIEW Supplier_Product_Summary;