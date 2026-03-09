/* Join Queries */
/* Orders with Customer Details */

SELECT 
o.order_id,
c.customer_id,
c.name,
o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

/* Order items with product details*/

SELECT
oi.order_id,
p.product_id,
p.name AS product_name,
oi.quantity
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

/* Complete Order Details (Customer + Product) */ 

SELECT
o.order_id,
c.name AS customer_name,
p.name AS product_name,
oi.quantity,
o.order_date
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;

/*Orders with Payment Details */
/*Shows payment status for each order*/

SELECT
o.order_id,
c.name,
p.amount,
p.status
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN payments p
ON o.order_id = p.order_id;

/*Customer Purchase History */
/*Shows all orders placed by customers*/

SELECT
c.customer_id,
c.name,
o.order_id,
o.order_date
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

/*Product Sales Report */
/*Gives total quantity sold for each product.*/

SELECT
p.product_id,
p.name,
SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC;

/*Orders with Product Price and Quantity*/
/*Gives price and quantity for products in each order*/

SELECT
o.order_id,
p.name,
p.price,
oi.quantity
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;

/*Total Order Amount Calculation*/
/*Calculates order total using price × quantity*/

SELECT
o.order_id,
SUM(p.price * oi.quantity) AS order_total
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY o.order_id;

/*Customer Orders with Payment Status*/
/*Shows which customers completed payments*/

SELECT
c.name,
o.order_id,
p.status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id;

/*Products Ordered by Each Customer*/
/*Shows which products each customer purchased*/

SELECT
c.name AS customer_name,
p.name AS product_name,
oi.quantity
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;
