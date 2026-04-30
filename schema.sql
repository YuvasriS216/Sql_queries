CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers VALUES
(1, 'Asha', 'Chennai'),
(2, 'Rahul', 'Delhi'),
(3, 'Meena', 'Mumbai');

INSERT INTO Orders VALUES
(101, 1, 500.00, '2024-01-10'),
(102, 2, 300.00, '2024-01-11'),
(103, 1, 700.00, '2024-01-12'),
(104, 3, 200.00, '2024-01-13');
