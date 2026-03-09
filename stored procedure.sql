CREATE OR REPLACE PROCEDURE create_order(
cust_id INT,
order_dt DATE
)
LANGUAGE SQL
AS $$
INSERT INTO orders(customer_id,order_date)
VALUES(cust_id,order_dt);
$$;

/* Stored Procedure for adding the product */

CREATE OR REPLACE PROCEDURE add_product(
pname VARCHAR,
pprice DECIMAL,
pstock INT
)
LANGUAGE SQL
AS $$
INSERT INTO products(name,price,stock)
VALUES(pname,pprice,pstock);
$$;