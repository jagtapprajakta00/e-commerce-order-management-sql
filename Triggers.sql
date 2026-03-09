/*Creating trigger function for stock*/

CREATE OR REPLACE FUNCTION reduce_stock()
RETURNS TRIGGER AS $$
BEGIN

UPDATE products
SET stock = stock - NEW.quantity
WHERE product_id = NEW.product_id;

RETURN NEW;

END;
$$ LANGUAGE plpgsql;             --Tells how PostgreSQL should execute the code

/* Create Trigger */

CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION reduce_stock();
