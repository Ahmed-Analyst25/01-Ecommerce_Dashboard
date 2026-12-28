-- Schema-only copy of the supplied training database.
-- Run once on a disposable local MySQL instance with an empty ecommercedb.
-- No DROP, no customer rows and no imported personal information.

CREATE DATABASE IF NOT EXISTS ecommercedb;
USE ecommercedb;




-- =================== TABLES ===================

CREATE TABLE Address (
    AddressID INT NOT NULL AUTO_INCREMENT,
    Address VARCHAR(50) NOT NULL,
    PostalCode VARCHAR(50) NULL,
    City VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    PRIMARY KEY (AddressID)
);

CREATE TABLE Calendar (
    DateID INT NOT NULL AUTO_INCREMENT,
    DATE DATE NOT NULL,
    YEAR INT NOT NULL,
    MONTH INT NOT NULL,
    DAY INT NOT NULL,
    DAYOFWEEK VARCHAR(10) NOT NULL,
    PRIMARY KEY (DateID)
);

ALTER TABLE Calendar ADD CONSTRAINT UQ_DATE UNIQUE (DATE);

CREATE TABLE Categories (
    CategoryID INT NOT NULL AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL,
    PRIMARY KEY (CategoryID)
);

CREATE TABLE Customers (
    CustomerID INT NOT NULL AUTO_INCREMENT,
    FirstName VARCHAR(50) NULL,
    LastName VARCHAR(50) NULL,
    Email VARCHAR(100) NULL,
    Phone VARCHAR(50) NULL,
    AddressID INT NOT NULL,
    RegistrationDateID INT NOT NULL,
    PRIMARY KEY (CustomerID)
);

ALTER TABLE Customers ADD CONSTRAINT UQ_Email UNIQUE (Email);

CREATE TABLE OrderDetails (
    OrderDetailID INT NOT NULL AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10, 2) NULL,
    PRIMARY KEY (OrderDetailID)
);

CREATE TABLE Orders (
    OrderID INT NOT NULL AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDateID INT NOT NULL,
    DeliveryDateID INT NOT NULL,
    TotalAmount DECIMAL(10, 2) NULL,
    PRIMARY KEY (OrderID)
);

CREATE TABLE Products (
    ProductID INT NOT NULL AUTO_INCREMENT,
    ProductName VARCHAR(100) NULL,
    Description VARCHAR(255) NULL,
    Price DECIMAL(10, 2) NULL,
    StockQuantity INT NULL,
    CategoryID INT NULL,
    PRIMARY KEY (ProductID)
);

ALTER TABLE Products
  ADD CONSTRAINT FK_Categories_TO_Products
    FOREIGN KEY (CategoryID)
    REFERENCES Categories (CategoryID);

ALTER TABLE Orders
  ADD CONSTRAINT FK_Customers_TO_Orders
    FOREIGN KEY (CustomerID)
    REFERENCES Customers (CustomerID);

ALTER TABLE OrderDetails
  ADD CONSTRAINT FK_Orders_TO_OrderDetails
    FOREIGN KEY (OrderID)
    REFERENCES Orders (OrderID);

ALTER TABLE OrderDetails
  ADD CONSTRAINT FK_Products_TO_OrderDetails
    FOREIGN KEY (ProductID)
    REFERENCES Products (ProductID);

ALTER TABLE Customers
  ADD CONSTRAINT FK_Address_TO_Customers
    FOREIGN KEY (AddressID)
    REFERENCES Address (AddressID);

ALTER TABLE Orders
  ADD CONSTRAINT FK_Calendar_TO_Orders
    FOREIGN KEY (OrderDateID)
    REFERENCES Calendar (DateID);

ALTER TABLE Customers
  ADD CONSTRAINT FK_Calendar_TO_Customers
    FOREIGN KEY (RegistrationDateID)
    REFERENCES Calendar (DateID);

ALTER TABLE Orders
  ADD CONSTRAINT FK_Calendar_TO_Orders1
    FOREIGN KEY (DeliveryDateID)
    REFERENCES Calendar (DateID);
