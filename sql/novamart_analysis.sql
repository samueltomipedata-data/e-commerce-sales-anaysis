CREATE DATABASE novamart_analysis;

USE novamart_analysis;

SELECT 'customer'
AS table_name, COUNT(*)
AS total_rows 
FROM customers 
UNION ALL SELECT 'products', COUNT(*)
FROM products
UNION ALL SELECT 'orders', COUNT(*)
FROM orders
UNION ALL SELECT 'order_items', COUNT(*)
FROM order_items 
UNION ALL SELECT 'payments', COUNT(*)
FROM payments;

DESCRIBE customers;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE payments;

SELECT *
FROM customers 
LIMIT 5;
SELECT *
FROM products
LIMIT 5;
SELECT *
FROM orders
LIMIT 5;
SELECT *
FROM order_items
LIMIT 5;
SELECT *
FROM payments
LIMIT 5;

-- Duplicates IDs --
SELECT order_id,
COUNT(*) 
FROM orders 
GROUP BY order_id 
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM payments
GROUP BY order_id
HAVING COUNT(*) > 1; 

SELECT city,country, COUNT(*)
FROM customers
GROUP BY city,country ORDER BY city;

CREATE OR REPLACE VIEW delivered_sales AS
SELECT o.order_id, o.order_date, o.shipping_city, 
o.customer_id, i.product_id, i.quantity, 
i.quantity*i.unit_price*(1 - i.discount_rate) AS revenue
FROM orders o JOIN order_items i
ON i.order_id=o.order_id 
WHERE o.order_status = 'Delivered';

-- Total orders

SELECT COUNT(*) AS total_orders 
FROM orders;

SELECT *
FROM orders;

-- Revenue and average order value
SELECT ROUND(SUM(revenue),2) AS Revenue,
	ROUND(SUM(revenue)/COUNT(DISTINCT order_id),2) AS avg_order_value
    FROM delivered_sales;

-- Top 10 Products --

SELECT p.product_name, ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_rate)),2) AS revenue
FROM orders o JOIN order_items oi 
	ON o.order_id = oi.order_id
JOIN products p
	ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category, p.product_name ORDER BY revenue DESC LIMIT 10;

-- Categories --

SELECT p.category, ROUND(SUM(d.revenue),2) AS revenue, SUM(d.quantity) AS units
FROM delivered_sales d JOIN products p ON p.product_id = d.product_id
GROUP BY p.category ORDER BY revenue DESC;

-- Cities(by shipping city) --

SELECT shipping_city, COUNT(DISTINCT order_id) AS orders, ROUND(SUM(revenue),2) AS revenue
FROM delivered_sales GROUP BY shipping_city ORDER BY revenue DESC;

-- Payment methods --

SELECT payment_method, COUNT(*) AS payments, SUM(payment_status='Paid') AS paid
FROM payments GROUP BY payment_method ORDER BY payments DESC;

-- Cancelled / returned --

SELECT order_status, COUNT(*) AS orders, 
	ROUND(100*COUNT(*)/(SELECT COUNT(*) FROM orders),2) AS pct
FROM orders GROUP BY order_status ORDER BY orders DESC;

-- Top 10 customers --

SELECT c.customer_id, c.first_name, c.last_name, ROUND(SUM(d.revenue),2) AS spend
FROM delivered_sales d JOIN customers c ON c.customer_id = d.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name ORDER BY spend DESC LIMIT 10;

-- Monthly revenue and change --

WITH m AS (
  SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(revenue) AS revenue
  FROM delivered_sales GROUP BY month
)
SELECT month, ROUND(revenue,2) AS revenue,
       ROUND(100*(revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month),1) AS pct_change
FROM m ORDER BY month;

-- Data quality: payments that don't match items(expect 0)

SELECT COUNT(*) FROM orders o JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_date < c.signup_date;

-- Data quality: payments that don't match items + shipping (expect 0)
SELECT COUNT(*) AS mismatches
FROM payments p
JOIN orders o ON o.order_id = p.order_id
JOIN (SELECT order_id, SUM(quantity*unit_price*(1-discount_rate)) AS items
      FROM order_items GROUP BY order_id) t ON t.order_id = p.order_id
WHERE ABS(p.amount - t.items - o.shipping_fee) > 1;



