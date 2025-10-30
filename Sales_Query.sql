-- Sales Data Querying
CREATE DATABASE IF NOT EXISTS Sales_Details;
-- Create a table: Sales (order_id, product, quantity, price, and region)
CREATE TABLE Sales_Info (
							Order_ID INT PRIMARY KEY,
                            Product VARCHAR(50),
                            Quantity INT,
                            Price INT,
                            Region VARCHAR(50)
                            );
USE Sales_Details;
SHOW TABLES;
SELECT * FROM Sales_Info;
-- Insert the data into Sales_Info
INSERT INTO Sales_Info (Order_ID, Product, Quantity, Price, Region) VALUES
(431, 'Rice', 5, 500, 'Chennai'),
(432, 'Wheat_Flour', 4, 200, 'Madurai'),
(433, 'Sugar', 7, 900, 'Trichy'),
(434, 'Maida', 4, 350, 'Chennai'),
(435, 'Oil', 5, 1200, 'Madurai'),
(436, 'Cheese', 8, 1700, 'Chennai'),
(437, 'Soap', 4, 80, 'Trichy');
DESCRIBE Sales_Info;
SELECT * FROM Sales_Info;

-- Query 1 : Find the total revenue from all sales
SELECT SUM(Quantity * Price) AS total_revenue FROM Sales_Info;

-- Query 2 (Filtering and Ordering): Find all sales in the 'East' region that 
-- had a quantity greater than 5, and order them by price in descending order
SELECT * FROM Sales_Info WHERE Region = 'Chennai' AND Quantity > 5
ORDER BY Price DESC;

-- Query 3 (Grouping): Find the average price of sales for each product
SELECT Product, AVG(Price) FROM Sales_Info GROUP BY Product;








