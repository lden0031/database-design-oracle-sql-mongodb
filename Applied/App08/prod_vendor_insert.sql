/*
Applied Task 8
prod_vendor_insert.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 4/5/2026

*/

/*

AI Prompt used:

generate SQL INSERT statements to add sample data into the vendor table and product table
The data must include five vendors and ten products. 
Two vendors must have no products and two products must have a prod_stock below 10.

*/

-- AI Output:

-- Insert 5 vendors
INSERT INTO vendor (vendor_id, vendor_name, vendor_phone) 
VALUES (101, 'Tech Supplies Inc', '5551234567');

INSERT INTO vendor (vendor_id, vendor_name, vendor_phone) 
VALUES (102, 'Office Depot Pro', '5552345678');

INSERT INTO vendor (vendor_id, vendor_name, vendor_phone) 
VALUES (103, 'Global Electronics', '5553456789');

INSERT INTO vendor (vendor_id, vendor_name, vendor_phone) 
VALUES (104, 'Premium Hardware', '5554567890');

INSERT INTO vendor (vendor_id, vendor_name, vendor_phone) 
VALUES (105, 'Quality Components', '5555678901');

-- Insert 10 products
-- Vendors 104 and 105 will have no products
-- Products 1004 and 1007 will have stock below 10

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1001, 'Wireless Mouse', 29.99, 45, 101);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1002, 'USB Keyboard', 49.99, 32, 101);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1003, 'LED Monitor 24inch', 199.99, 18, 102);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1004, 'Laptop Stand', 35.50, 5, 102);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1005, 'HDMI Cable 6ft', 12.99, 150, 103);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1006, 'Webcam HD', 79.99, 25, 103);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1007, 'Mechanical Keyboard', 129.99, 8, 101);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1008, 'USB Hub 4-Port', 24.99, 60, 102);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1009, 'Laptop Cooling Pad', 39.99, 40, 103);

INSERT INTO product (prod_no, prod_name, prod_price, prod_stock, vendor_id) 
VALUES (1010, 'Wireless Headset', 89.99, 22, 101);

COMMIT;
