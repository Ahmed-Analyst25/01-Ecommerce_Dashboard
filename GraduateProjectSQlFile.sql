USE ecommercedb;

-- Task 01 : List All Products Whose Price Is Between 50 AND 200, Order By Price Descending.
SELECT
ProductID, ProductName, Price
FROM Products
WHERE Price >= 50 AND Price <= 200
ORDER BY Price DESC ;



-- Task 02 : Show All Customers Who Registered In 2004, And Are FROM "USA"
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    a.Country,
    cal.DATE AS RegistrationDate
FROM Customers AS c
JOIN Calendar AS cal 
    ON c.RegistrationDateID = cal.DateID
JOIN Address a 
    ON c.AddressID = a.AddressID
WHERE cal.YEAR = 2024 AND a.Country = 'USA';



-- Task 03 : Update The Price Of All Products In Category Electronics By Increasing It By 10%.
UPDATE Products p
JOIN Categories c 
    ON p.CategoryID = c.CategoryID
SET p.Price = p.Price * 1.10
WHERE c.CategoryName = 'Electronics';

SELECT * FROM Products;



-- Task 04 : Delete All Orders That Have TotalAmount = 0
DELETE FROM Orders
WHERE TotalAmount = 0 AND OrderID > 0;



/* Task 05 : Create A View Named Top_Customers_2024 That Shows
CustomerName, TotalOrders, And Total Amount Of Customers Who Spent More Than 5000 In 2024 */
CREATE VIEW Top_Customers_2024 AS
SELECT 
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.TotalAmount) AS TotalAmount
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN Calendar cal 
    ON o.OrderDateID = cal.DateID
WHERE cal.YEAR = 2024
GROUP BY c.CustomerID, CustomerName
HAVING SUM(o.TotalAmount) > 5000;

SELECT * FROM Top_Customers_2024;



-- Task 06 : Find Products Whose Price Is Greater Than The Average Product Price.
SELECT 
    ProductID,
    ProductName,
    Price
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);



-- Task 07 : List Customers Who Placed An Order For The Most Expensive Product In The Database.
SELECT DISTINCT
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    p.ProductName,
    p.Price
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN Products p 
    ON od.ProductID = p.ProductID
WHERE p.Price = (
    SELECT MAX(Price)
    FROM Products
);



-- Task 08 : Create A Stored Procedure GetOrdersByCustomer That Takes A CustomerID And Returns All Orders For That Customer.
DELIMITER //

CREATE PROCEDURE GetOrdersByCustomer(IN cust_id INT)
BEGIN
    SELECT 
        o.OrderID,
        cal.DATE AS OrderDate,
        o.TotalAmount
    FROM Orders o
    JOIN Calendar cal 
        ON o.OrderDateID = cal.DateID
    WHERE o.CustomerID = cust_id;
END //

DELIMITER ;



-- Task 09 : Using A CTE , Find The Top 3 Products By Total Sales Amount In Each Category.
WITH ProductSales AS (
    SELECT
        c.CategoryName,
        p.ProductID,
        p.ProductName,
        SUM(od.Quantity * od.UnitPrice) AS TotalSales,
        RANK() OVER (PARTITION BY c.CategoryID ORDER BY SUM(od.Quantity * od.UnitPrice) DESC) AS rnk
    FROM OrderDetails od
    JOIN Products p 
        ON od.ProductID = p.ProductID
    JOIN Categories c 
        ON p.CategoryID = c.CategoryID
    GROUP BY c.CategoryName, c.CategoryID, p.ProductID, p.ProductName
)
SELECT 
    CategoryName,
    ProductName,
    TotalSales
FROM ProductSales
WHERE rnk <= 3
ORDER BY CategoryName, TotalSales DESC;



-- Task 10 : Find The Total Sales Per Month For The year 2024.
SELECT
    cal.YEAR,
    cal.MONTH,
    SUM(o.TotalAmount) AS TotalSales
FROM Orders o
JOIN Calendar cal 
    ON o.OrderDateID = cal.DateID
WHERE cal.YEAR = 2024
GROUP BY cal.YEAR, cal.MONTH
ORDER BY cal.MONTH;



-- Task 11 : List All Orders Placed On A Weekend (Saturday or Sunday).
SELECT 
    o.OrderID,
    o.CustomerID,
    cal.DATE AS OrderDate,
    cal.DAYOFWEEK,
    o.TotalAmount
FROM Orders o
JOIN Calendar cal 
    ON o.OrderDateID = cal.DateID
WHERE cal.DAYOFWEEK IN ('Saturday', 'Sunday')
ORDER BY cal.DATE;



-- Task 12 : Show The Average Delivery Time In Days For All Completed Orders.
SELECT 
    AVG(DATEDIFF(delivery.DATE, orderd.DATE)) AS AvgDeliveryTime_Days
FROM Orders o
JOIN Calendar orderd 
    ON o.OrderDateID = orderd.DateID
JOIN Calendar delivery 
    ON o.DeliveryDateID = delivery.DateID
WHERE delivery.DATE IS NOT NULL;



/* Task 13 : Find The Category With The Highest Total Quantity Sold Using A JOIN Between
Products, OrderDetails, And Categories.
*/
SELECT 
    c.CategoryName,
    SUM(od.Quantity) AS TotalQuantitySold
FROM OrderDetails od
JOIN Products p 
    ON od.ProductID = p.ProductID
JOIN Categories c 
    ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY TotalQuantitySold DESC
LIMIT 1;



-- Task 14 : Find The Top 5 Customers Who Placed The Largest Number Of Orders In The Last 90 Days.
SELECT 
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN Calendar cal 
    ON o.OrderDateID = cal.DateID
WHERE cal.DATE >= CURDATE() - INTERVAL 90 DAY
GROUP BY c.CustomerID, CustomerName
ORDER BY TotalOrders DESC
LIMIT 5;

-- Note That : There Is No Result As The Last Date Here Was In 2023 (Before 2024) So The Result Is Empty
SELECT 
    MIN(DATE) AS OldestDate,
    MAX(DATE) AS NewestDate
FROM Calendar;



-- Task 15 : Using A Window Function, Rank Customers Based On Total Purchase Amount In 2024.
SELECT 
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(o.TotalAmount) AS TotalPurchase,
    RANK() OVER (ORDER BY SUM(o.TotalAmount) DESC) AS PurchaseRank
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN Calendar cal 
    ON o.OrderDateID = cal.DateID
WHERE YEAR(cal.DATE) = 2024
GROUP BY c.CustomerID, CustomerName
ORDER BY PurchaseRank;
