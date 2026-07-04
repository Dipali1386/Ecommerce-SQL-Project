SELECT SUM(total_amount) AS Total_Revenue
FROM Orders;

SELECT COUNT(*) AS Total_Orders
FROM Orders;

SELECT COUNT(*) AS Total_Customers
FROM Customers;

SELECT
    p.product_name,
    SUM(oi.quantity) AS Total_Sold
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY Total_Sold DESC
LIMIT 5;

SELECT
    c.category_name,
    SUM(oi.quantity * oi.price) AS Revenue
FROM Categories c
JOIN Products p
ON c.category_id = p.category_id
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY Revenue DESC;

SELECT
    CONCAT(c.first_name,' ',c.last_name) AS Customer_Name,
    SUM(o.total_amount) AS Total_Spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY Total_Spent DESC
LIMIT 5;

SELECT
AVG(total_amount) AS Average_Order_Value
FROM Orders;

SELECT
payment_status,
COUNT(*) AS Total
FROM Payments
GROUP BY payment_status;

SELECT
product_name,
stock_quantity
FROM Products
WHERE stock_quantity < 20;

SELECT
city,
COUNT(o.order_id) AS Total_Orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY city
ORDER BY Total_Orders DESC;