-- Assignment 7: Database Design and Normalization
-- Week 7
-- ================================================

-- ======================
-- Question 1: Achieving 1NF
-- ======================
-- Problem: "Products" column has multiple values (multi-valued attributes),
-- which violates 1NF.
-- Solution: Split the products so each row contains only ONE product.

-- Create normalized ProductDetail_1NF table
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

-- Insert transformed rows (one product per row)
INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- Query to check results
SELECT * FROM ProductDetail_1NF;


-- ======================
-- Question 2: Achieving 2NF
-- ======================
-- Problem: Table is in 1NF but has partial dependency.
-- CustomerName depends only on OrderID, not on (OrderID + Product).
-- Solution: Break into two tables: Orders (Order info) and OrderDetails (Product info).

-- Table 1: Orders (OrderID is PK, CustomerName depends only on OrderID)
CREATE TABLE Orders_2NF (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

-- Insert into Orders_2NF
INSERT INTO Orders_2NF (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Table 2: OrderDetails (composite PK = OrderID + Product)
CREATE TABLE OrderDetails_2NF (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders_2NF(OrderID)
);

-- Insert into OrderDetails_2NF
INSERT INTO OrderDetails_2NF (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Query to check results
SELECT o.OrderID, o.CustomerName, d.Product, d.Quantity
FROM Orders_2NF o
JOIN OrderDetails_2NF d ON o.OrderID = d.OrderID;
