-- Inventory Management
CREATE DATABASE IF NOT EXISTS Inventory;
USE Inventory;
-- Create a table: Product_ID, Product_Name, Stock, Price
CREATE TABLE Pd_Details (
						Product_ID INT PRIMARY KEY,
                        Product_Name VARCHAR(40),
                        Stock INT,
                        Price INT
                        );
SELECT * FROM Pd_Details;
-- Insert the data
INSERT INTO Pd_Details (Product_ID, Product_Name, Stock, Price) VALUES
(1, 'Notebook', 100, 50),
(2, 'Pen', 200, 10),
(3, 'Pencil', 150, 5),
(4, 'Eraser', 120, 3),
(5, 'Marker', 80, 25);
SELECT * FROM Pd_Details;

-- Check Current Stock
SELECT Product_Name, Stock FROM Pd_Details 
WHERE Product_Name = 'Pencil'; 

-- Update stock after sale
UPDATE Pd_Details 
SET Stock = Stock - 50 WHERE Product_ID = 3;

SELECT Product_Name, Stock FROM Pd_Details 
WHERE Product_ID = 3;

-- Insert new product
INSERT INTO Pd_Details (Product_ID, Product_Name, Stock, Price) VALUE
(6, 'Color_Pencil', 120, 20);

SELECT * FROM Pd_Details;
                        



