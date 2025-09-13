-- Normalization Assignment

-- Question 1: 1NF
CREATE TABLE ProductDetail_1NF (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(50)
);

INSERT INTO ProductDetail_1NF VALUES (101, 'Chinedu Okafor', 'Laptop');
INSERT INTO ProductDetail_1NF VALUES (101, 'Chinedu Okafor', 'Mouse');
INSERT INTO ProductDetail_1NF VALUES (102, 'Amina Bello', 'Tablet');
INSERT INTO ProductDetail_1NF VALUES (102, 'Amina Bello', 'Keyboard');
INSERT INTO ProductDetail_1NF VALUES (102, 'Amina Bello', 'Mouse');
INSERT INTO ProductDetail_1NF VALUES (103, 'Kwame Mensah', 'Phone');
INSERT INTO ProductDetail_1NF VALUES (104, 'Hassan Ibrahim Suleiman', 'Printer');
INSERT INTO ProductDetail_1NF VALUES (104, 'Hassan Ibrahim Suleiman', 'Router');

-- Question 2: 2NF
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

INSERT INTO Orders VALUES (101, 'Chinedu Okafor');
INSERT INTO Orders VALUES (102, 'Amina Bello');
INSERT INTO Orders VALUES (103, 'Kwame Mensah');
INSERT INTO Orders VALUES (104, 'Hassan Ibrahim Suleiman');

CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(50),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO OrderItems VALUES (101, 'Laptop', 2);
INSERT INTO OrderItems VALUES (101, 'Mouse', 1);
INSERT INTO OrderItems VALUES (102, 'Tablet', 3);
INSERT INTO OrderItems VALUES (102, 'Keyboard', 1);
INSERT INTO OrderItems VALUES (102, 'Mouse', 2);
INSERT INTO OrderItems VALUES (103, 'Phone', 1);
INSERT INTO OrderItems VALUES (104, 'Printer', 1);
INSERT INTO OrderItems VALUES (104, 'Router', 2);
