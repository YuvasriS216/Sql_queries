-- 1. Select all customers
SELECT * FROM Customers;

-- 2. Filter customers from Chennai
SELECT * FROM Customers
WHERE city = 'Chennai';

-- 3. Sort orders by amount
SELECT * FROM Orders
ORDER BY amount DESC;

-- 4. Total order amount
SELECT SUM(amount) AS total_sales FROM Orders;

-- 5. Average order amount
SELECT AVG(amount) AS avg_order FROM Orders;

-- 6. Count total orders
SELECT COUNT(*) FROM Orders;

-- 7. Join customers with orders
SELECT c.name, o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- 8. Total amount per customer
SELECT c.name, SUM(o.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 9. Update a customer city
UPDATE Customers
SET city = 'Bangalore'
WHERE customer_id = 2;

-- 10. Delete an order
DELETE FROM Orders
WHERE order_id = 104;
