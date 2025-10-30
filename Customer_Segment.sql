-- Customer Segmentation
CREATE DATABASE IF NOT EXISTS Cus_DB;
USE Cus_DB;
-- Create a table Cust_Sales (Cust_ID, Cust_Name, Order_ID, Amount)
CREATE TABLE Cust_Sales (
						Cust_ID INT,
                        Cust_Name VARCHAR(50),
                        Order_ID INT PRIMARY KEY,
                        Amount INT
                        );
SELECT * FROM Cust_Sales;
DESC Cust_Sales;
-- Insert data
INSERT INTO Cust_Sales (Cust_ID, Cust_Name, Order_ID, Amount) VALUES
(2501, 'Arun', 101, 500),
(2502, 'Bob', 102, 700),
(2503, 'Aparna', 103, 600),
(2504, 'Shyam', 104, 1200),
(2501, 'Arun', 105, 300),
(2506, 'Basker', 106, 400),
(2507, 'Yuvi', 107, 1000),
(2508, 'Sasi', 108, 450),
(2502, 'Bob', 109, 800),
(2504, 'Shyam', 110, 200); 
SELECT * FROM Cust_Sales;
-- Total spending and top 5 customer
SELECT Cust_Name, Sum(Amount) AS Total_Spending 
FROM Cust_Sales
GROUP BY Cust_ID, Cust_Name 
ORDER BY Total_Spending DESC
LIMIT 5;
