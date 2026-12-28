-- Independently authored fictional sample for the original schema.
-- No source rows or real identities are included. Run once, after schema.sql,
-- in an empty disposable local ecommercedb database. Not the PBIX source data.
USE ecommercedb;

INSERT INTO Address (AddressID, Address, PostalCode, City, Country) VALUES
(1,'Demo Street 1',NULL,'Demo City A','USA'),
(2,'Demo Street 2',NULL,'Demo City B','USA'),
(3,'Demo Street 3',NULL,'Demo City C','Canada');

INSERT INTO Calendar (DateID, DATE, YEAR, MONTH, DAY, DAYOFWEEK) VALUES
(1,'2024-01-02',2024,1,2,'Tuesday'),
(2,'2024-01-06',2024,1,6,'Saturday'),
(3,'2024-01-09',2024,1,9,'Tuesday'),
(4,'2024-02-04',2024,2,4,'Sunday'),
(5,'2024-02-07',2024,2,7,'Wednesday'),
(6,'2024-03-12',2024,3,12,'Tuesday'),
(7,'2024-03-15',2024,3,15,'Friday'),
(8,'2024-04-06',2024,4,6,'Saturday'),
(9,'2024-04-09',2024,4,9,'Tuesday');

INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1,'Electronics'),(2,'Home'),(3,'Accessories');

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, AddressID, RegistrationDateID) VALUES
(1,'Demo','Customer01',NULL,NULL,1,1),
(2,'Demo','Customer02',NULL,NULL,2,1),
(3,'Demo','Customer03',NULL,NULL,3,1);

INSERT INTO Products (ProductID, ProductName, Description, Price, StockQuantity, CategoryID) VALUES
(1,'Demo Monitor','Fictional product',200.00,20,1),
(2,'Demo Laptop','Fictional product',1250.00,10,1),
(3,'Demo Desk Lamp','Fictional product',65.00,35,2),
(4,'Demo Keyboard','Fictional product',80.00,40,1),
(5,'Demo Storage Box','Fictional product',25.00,55,2),
(6,'Demo Backpack','Fictional product',95.00,30,3);

INSERT INTO Orders (OrderID, CustomerID, OrderDateID, DeliveryDateID, TotalAmount) VALUES
(1,1,2,3,6250.00),
(2,1,4,5,160.00),
(3,2,4,5,265.00),
(4,2,6,7,200.00),
(5,3,8,9,95.00),
(6,3,8,9,0.00);

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES
(1,1,2,5,1250.00),
(2,2,4,2,80.00),
(3,3,1,1,200.00),
(4,3,3,1,65.00),
(5,4,5,8,25.00),
(6,5,6,1,95.00);
