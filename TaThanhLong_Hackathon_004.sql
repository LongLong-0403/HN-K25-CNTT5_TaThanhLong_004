
CREATE DATABASE shop; -- tao du lieu 
USE shop ; 

CREATE TABLE Customer(
	customer_id VARCHAR(5) PRIMARY KEY , 
    customer_name VARCHAR(100) NOT NULL , 
    customer_email VARCHAR(100) NOT NULL UNIQUE , 
    customer_phone VARCHAR(15) NOT NULL UNIQUE , 
    customer_address VARCHAR(255) NOT NULL

); 

CREATE TABLE Product(
	product_id VARCHAR(5) PRIMARY KEY , 
    product_name VARCHAR(100) NOT NULl , 
    product_price DECIMAL(10,2) CHECK (product_price>0) NOT NULL  , 
    category VARCHAR(20) NOT NULL  , 
    stock_quantity INT NOT NULL 
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT , 
    customer_id VARCHAR(5) NOT NULL, 
    product_id VARCHAR(5) NOT NULL , 
    order_date DATE NOT NULL , 
    order_quantity INT NOT NULL , 
    total_amount DECIMAL(10,2) NOT NULL , 
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id) , 
	FOREIGN KEY (product_id) REFERENCES Product(product_id) 
); 

CREATE TABLE Payment(
	payment_id INT PRIMARY KEY AUTO_INCREMENT , 
    order_id INT NOT NULL , 
    payment_method VARCHAR(50) NOT NULL , 
    payment_date DATE NOT NULL , 
    payment_status VARCHAR(50) NOT NULL , 
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) 
);

-- THEM GIU LIEU 
INSERT INTO Customer(customer_id, customer_name, customer_email, customer_phone,customer_address) 
VALUES
	('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0987654321', 'Hanoi'),
    ('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0987654322', 'Ho Chi Minh'),
    ('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0987654323', 'Danang'),
    ('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0987654324', 'Hue'),
    ('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0987654325', 'Hai Phong'); 

INSERT INTO Product(product_id , product_name , category, product_price,stock_quantity)
VALUES 
	('P001' , 'Laptop Dell' , 'Electronics', 15000.00 ,10), 
    ('P002' , 'iPhone 15' , 'Electronics', 20000.00 ,5), 
    ('P003' , 'T-Shirt' , 'Clothing', 200.00 ,50), 
    ('P004' , 'Running Shoes' , 'Footwear', 1500.00 ,20), 
    ('P005' , 'Footwear' , 'Furniture', 500.00 ,15); 

INSERT INTO Orders(order_id ,customer_id ,product_id ,order_date ,order_quantity ,total_amount )
VALUES
	(1 , 'C001', 'P001', '2025-06-01', 1, 15000.00), 
    (2 , 'C002', 'P002', '2025-06-02', 2, 400.00), 
    (3 , 'C003', 'P003', '2025-06-03', 1, 20000.00), 
    (4 , 'C004', 'P004', '2025-06-04', 1, 1500.00), 
    (5 , 'C005', 'P005', '2025-06-05', 2, 30000.00); 
    
INSERT INTO Payment(payment_id,order_id,payment_date,payment_method,payment_status) 
VALUES
	(1 , 1, '2025-06-01', 'Banking' ,'Paid' ), 
    (2 , 2, '2025-06-02', 'Cash' ,'Paid' ), 
    (3 , 3, '2025-06-03', 'Credit Card' ,'Paid' ), 
    (4 , 4, '2025-06-04', 'Banking' ,'Pending' ), 
    (5 , 5, '2025-06-05', 'Credit Card' ,'Paid' ); 

-- PHAN 2 : TRUY VAN DU LIEU CO BAN 
-- 3 THAY DOI PHONE 
UPDATE Customer 
SET customer_phone = '0999888777'
WHERE customer_id = 'C001' ; 
-- 4 THAY DOI KHO HANG 
UPDATE Product 
SET stock_quantity = stock_quantity+50 AND product_price = product_price+ product_price*0.1 
WHERE  product_id = ' P003'; 
-- 5 XOA CAC BAN GHI TRONG PAYMENT 
SET SQL_SAFE_UPDATES = 0;
DELETE FROM Payment WHERE payment_status = 'Pending' AND payment_method = 'Banking'; 
-- 6 Liet Ke product
SELECT product_id , product_name , product_price 
FROM Product 
WHERE category = 'Electronics' AND product_price > 10000 ; 
-- 7 Lay thong tin customer
SELECT customer_name, customer_email, customer_address
FROM Customer 
WHERE customer_name LIKE '%Nguyen%'; 
-- 8 Hien thi danh sach cac don hang 
SELECT order_id, order_date, total_amount
FROM Orders 
ORDER BY total_amount DESC ; 
-- 9 Lấy thông tin 3 bản ghi thanh toán mới nhất
SELECT * FROM Payment 
ORDER BY payment_date ASC 
LIMIT 3 ; 
-- 10 Hiển thị thông tin các sản phẩm
SELECT product_id, product_name 
FROM Product 
LIMIT 3 OFFSET 2 ; 

-- PHAN 3 TRUY VAN NANG CAO 
-- 11 Hiển thị danh sách đơn hàng
SELECT o.order_id, c.customer_name , p.product_name , o.total_amount
FROM Orders o 
INNER JOIN Customer c ON o.customer_id = c.customer_id 
INNER JOIN Product p ON o.product_id = p.product_id 
WHERE total_amount > 1000; 

-- 12 Liệt kê tất cả các sản phẩm trong hệ thống gồm
SELECT p.product_id, p.product_name ,o.order_id 
FROM Orders o 
INNER JOIN Product p 
ON o.product_id = p.product_id ; 

-- 13 Tính tổng danh thu cho từng loại sản phẩm
SELECT category , SUM(product_price) AS 'Total_Revenue'
FROM Product 
GROUP BY category; 

-- 14 Thống kê số lượng đơn hàng của mỗi khách hàng
SELECT c.customer_name , o.order_quantity AS 'Order_Count' 
FROM Orders o
INNER JOIN Customer c
ON o.customer_id = c.customer_id  
WHERE o.order_quantity >= 2;


-- 15 lấy thông tin chi tiết các đơn hàng 
SELECT o.order_id, c.customer_name, o.total_amount 
FROM Orders o
INNER JOIN Customer c 
ON o.customer_id = c.customer_id 
WHERE total_amount>(SELECT AVG(total_amount)
					FROM Orders ); 
                    
                    
-- 16 -- Hiển thị customer_name và customer_phone của những khách hàng đã từng mua sản phẩm có danh mục là 'Electronics'
SELECT c.customer_name , c.customer_phone 
FROM Orders o 
INNER JOIN Customer c  ON o.customer_id = c.customer_id 
INNER JOIN Product p ON o.product_id = p.product_id 
WHERE p.product_id IN (SELECT p1.product_id 
	FROM Product p1
	WHERE p1.category = 'Electronics' ) ; 



-- 17 Hiển thị thông tin tổng hợp gồm 
SELECT  o.order_id, c.customer_name, p.product_name, p1.payment_method , p1.payment_status
FROM Orders o 
INNER JOIN Customer c ON o.customer_id = c.customer_id 
INNER JOIN Product p ON o.product_id = p.product_id 
INNER JOIN Payment p1 ON o.order_id = p1.order_id




	


	






