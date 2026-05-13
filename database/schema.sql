CREATE DATABASE RetailInventoryDB;

USE RetailInventoryDB;

-- =========================
-- Categories Table
-- =========================

CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

-- =========================
-- Suppliers Table
-- =========================

CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    Contact VARCHAR(15) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

-- =========================
-- Products Table
-- =========================

CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    
    Price DECIMAL(10,2) NOT NULL,
    
    CategoryID INT,
    SupplierID INT,
    
    Barcode VARCHAR(50) UNIQUE,
    
    Brand VARCHAR(100),
    
    CHECK (Price > 0),
    
    FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID),
        
    FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
);

-- =========================
-- Inventory Table
-- =========================

CREATE TABLE Inventory (
    InventoryID INT AUTO_INCREMENT PRIMARY KEY,
    
    ProductID INT UNIQUE,
    
    Quantity INT NOT NULL DEFAULT 0,
    
    ThresholdLevel INT DEFAULT 5,
    
    CHECK (Quantity >= 0),
    
    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);

-- =========================
-- Customers Table
-- =========================

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    
    CustomerName VARCHAR(100) NOT NULL,
    
    Phone VARCHAR(15) UNIQUE,
    
    LoyaltyPoints INT DEFAULT 0
);

-- =========================
-- Transactions Table
-- =========================

CREATE TABLE Transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    
    ProductID INT,
    
    CustomerID INT,
    
    Quantity INT NOT NULL,
    
    TransactionDate TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,
    
    CHECK (Quantity > 0),
    
    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID),
        
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

-- =========================
-- VIEW
-- =========================

CREATE VIEW ProductStockView AS
SELECT 
    P.ProductID,
    P.ProductName,
    P.Price,
    C.CategoryName,
    I.Quantity
FROM Products P
JOIN Categories C
    ON P.CategoryID = C.CategoryID
JOIN Inventory I
    ON P.ProductID = I.ProductID;

-- =========================
-- STORED PROCEDURE
-- =========================

DELIMITER $$

CREATE PROCEDURE AddInventory(
    IN p_productid INT
)
BEGIN

    INSERT INTO Inventory(
        ProductID,
        Quantity
    )
    VALUES (
        p_productid,
        0
    );

END $$

DELIMITER ;

-- =========================
-- TRIGGER:
-- Reduce Inventory After Purchase
-- =========================

DELIMITER $$

CREATE TRIGGER UpdateInventory
AFTER INSERT ON Transactions
FOR EACH ROW

BEGIN

    UPDATE Inventory
    SET Quantity = Quantity - NEW.Quantity
    WHERE ProductID = NEW.ProductID;

END $$

DELIMITER ;

-- =========================
-- TRIGGER:
-- Low Stock Warning
-- =========================

DELIMITER $$

CREATE TRIGGER LowStockAlert
AFTER UPDATE ON Inventory
FOR EACH ROW

BEGIN

    IF NEW.Quantity < NEW.ThresholdLevel THEN
    
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Warning: Stock below threshold!';
        
    END IF;

END $$

DELIMITER ;