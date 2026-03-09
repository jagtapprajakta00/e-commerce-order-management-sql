/* Index creation for the Performance Optimization */
CREATE INDEX idx_customer_email
ON customers(email);

CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_products_price
ON products(price);
