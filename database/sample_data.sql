USE RetailInventoryDB;

-- =========================
-- Categories
-- =========================

INSERT INTO Categories(CategoryName)
VALUES
('Electronics'),
('Groceries'),
('Stationery'),
('Clothing');

-- =========================
-- Suppliers
-- =========================

INSERT INTO Suppliers(
    SupplierName,
    Contact,
    Email
)
VALUES
('ABC Traders', '9876543210', 'abc@gmail.com'),
('Fresh Mart', '9123456780', 'fresh@gmail.com'),
('Office Needs', '9988776655', 'office@gmail.com');

-- =========================
-- Products
-- =========================

INSERT INTO Products(
    ProductName,
    Price,
    CategoryID,
    SupplierID,
    Barcode,
    Brand
)
VALUES
('Laptop', 55000, 1, 1, 'ELEC001', 'Dell'),
('Mouse', 800, 1, 1, 'ELEC002', 'Logitech'),
('Rice Bag', 1200, 2, 2, 'GROC001', 'Aashirvaad'),
('Notebook', 50, 3, 3, 'STAT001', 'Classmate'),
('T-Shirt', 700, 4, 1, 'CLOT001', 'Puma');

-- =========================
-- Inventory
-- =========================

INSERT INTO Inventory(
    ProductID,
    Quantity,
    ThresholdLevel
)
VALUES
(1, 10, 3),
(2, 25, 5),
(3, 15, 5),
(4, 50, 10),
(5, 5, 3);

-- =========================
-- Customers
-- =========================

INSERT INTO Customers(
    CustomerName,
    Phone,
    LoyaltyPoints
)
VALUES
('Rahul', '9000000001', 100),
('Sneha', '9000000002', 150),
('Arjun', '9000000003', 80);

-- =========================
-- Transactions
-- =========================

INSERT INTO Transactions(
    ProductID,
    CustomerID,
    Quantity
)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(1, 2, 1),
(4, 1, 5);