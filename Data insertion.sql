/* Data Insertion */

INSERT INTO customers(name,email,phone) VALUES
('Rahul Sharma','rahul@gmail.com','9876543210'),
('Sneha Patil','sneha@gmail.com','9876543211'),
('Amit Joshi','amit@gmail.com','9876543212'),
('Priya Desai','priya@gmail.com','9876543213'),
('Rohit Mehta','rohit@gmail.com','9876543214'),
('Anjali Verma','anjali@gmail.com','9876543215'),
('Vikas Singh','vikas@gmail.com','9876543216'),
('Neha Gupta','neha@gmail.com','9876543217'),
('Karan Shah','karan@gmail.com','9876543218'),
('Pooja Nair','pooja@gmail.com','9876543219');

INSERT INTO products(name,price,stock) VALUES
('Laptop',60000,10),
('Mobile',25000,20),
('Headphones',2000,50),
('Keyboard',1500,30),
('Mouse',800,40),
('Smart Watch',5000,25),
('Tablet',30000,15),
('Camera',45000,8),
('Printer',7000,12),
('Speaker',3500,22);

INSERT INTO orders(customer_id,order_date) VALUES
(1,'2026-01-01'),
(2,'2026-01-02'),
(3,'2026-01-03'),
(4,'2026-01-04'),
(5,'2026-01-05'),
(6,'2026-01-06'),
(7,'2026-01-07'),
(8,'2026-01-08'),
(9,'2026-01-09'),
(10,'2026-01-10');

INSERT INTO order_items(order_id,product_id,quantity) VALUES
(1,1,1),
(2,2,1),
(3,3,2),
(4,4,1),
(5,5,2),
(6,6,1),
(7,7,1),
(8,8,1),
(9,9,2),
(10,10,1);

INSERT INTO payments(order_id,amount,status) VALUES
(1,60000,'Completed'),
(2,25000,'Completed'),
(3,4000,'Completed'),
(4,1500,'Completed'),
(5,1600,'Completed'),
(6,5000,'Completed'),
(7,30000,'Completed'),
(8,45000,'Completed'),
(9,14000,'Completed'),
(10,3500,'Completed');
