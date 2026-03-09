/* Query run */

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;

SELECT o.order_id,c.name,o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;