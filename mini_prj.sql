CREATE DATABASE MINI_PROJECT;
USE MINI_PROJECT;


CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    gender TINYINT CHECK (gender IN (0, 1)), -- 1: Nam, 0: Nữ
    birthday DATETIME
);

CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(15, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Dữ liệu Category
INSERT INTO Category (category_name) VALUES 
('Điện tử'), ('Gia dụng'), ('Thời trang'), ('Sách'), ('Đồ chơi'),
('Thể thao'), ('Mỹ phẩm'), ('Nội thất'), ('Thực phẩm'), ('Văn phòng phẩm');

-- Dữ liệu Customer
INSERT INTO Customer (full_name, email, gender, birthday) VALUES 
('Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', 1, '2005-05-15 08:30:00'),
('Trần Thị Lan', 'lan.tt@gmail.com', 0, '1998-10-20 14:00:00'),
('Lê Văn Cường', 'cuong.lv@gmail.com', 1, '2002-03-12 09:15:00'),
('Phạm Minh Anh', 'anh.pm@gmail.com', 0, '1995-12-25 18:45:00'),
('Hoàng Văn Nam', 'nam.hv@gmail.com', 1, '2006-07-08 07:20:00'),
('Ngô Thanh Huyền', 'huyen.nt@gmail.com', 0, '1990-01-30 21:00:00'),
('Đỗ Quốc Bảo', 'bao.dq@gmail.com', 1, '2004-11-11 10:30:00'),
('Bùi Phương Thảo', 'thao.bp@gmail.com', 0, '2001-09-05 15:50:00'),
('Lý Hoàng Long', 'long.lh@gmail.com', 1, '1988-06-18 12:00:00'),
('Vũ Hải Yến', 'yen.vh@gmail.com', 0, '2003-02-14 13:10:00');

-- Dữ liệu Product
INSERT INTO Product (product_name, price, category_id) VALUES 
('iPhone 15 Pro', 28000000, 1),
('Tủ lạnh Samsung', 15000000, 2),
('Áo Khoác Bomber', 550000, 3),
('Sách SQL Cơ Bản', 120000, 4),
('Bộ xếp hình Lego', 1500000, 5),
('Vợt cầu lông Yonex', 3200000, 6),
('Kem chống nắng', 450000, 7),
('Bàn làm việc gỗ', 2200000, 8),
('Thùng sữa TH True Milk', 400000, 9),
('Bút bi Thiên Long', 5000, 10);

-- Dữ liệu Orders
INSERT INTO Orders (customer_id, order_date) VALUES 
(1, '2026-04-01 10:00:00'), (2, '2026-04-02 11:00:00'), 
(3, '2026-04-03 12:00:00'), (4, '2026-04-04 13:00:00'), 
(5, '2026-04-05 14:00:00'), (6, '2026-04-06 15:00:00'), 
(7, '2026-04-07 16:00:00'), (8, '2026-04-08 17:00:00'), 
(9, '2026-04-09 18:00:00'), (10, '2026-04-10 19:00:00');

-- Dữ liệu Order_Detail
INSERT INTO Order_Detail (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 28000000), (1, 4, 2, 120000), 
(2, 2, 1, 15000000), (3, 6, 2, 3200000), 
(4, 7, 1, 450000), (5, 3, 3, 550000), 
(6, 9, 1, 400000), (7, 8, 1, 2200000), 
(8, 10, 20, 5000), (9, 5, 1, 1500000);

-- 1. Cập nhật giá bán cho sản phẩm 'iPhone 15 Pro' (ID = 1)
UPDATE Product SET price = 27500000 WHERE product_id = 1;

-- 2. Cập nhật email cho khách hàng 'Nguyễn Minh Hiếu' (ID = 1)
UPDATE Customer SET email = 'hieusenior@gmail.com' WHERE customer_id = 1;

-- 3. Xóa một bản ghi chi tiết đơn hàng (Ví dụ: khách đổi ý không mua Sách ở đơn hàng 1)
DELETE FROM Order_Detail WHERE order_id = 1 AND product_id = 4;



SELECT 
    full_name AS 'Họ và Tên', 
    email AS 'Địa chỉ Email',
    CASE 
        WHEN gender = 1 THEN 'Nam'
        WHEN gender = 0 THEN 'Nữ'
        ELSE 'Chưa xác định'
    END AS 'Giới tính'
FROM Customer;


SELECT 
    full_name, 
    birthday, 
    (YEAR(CURRENT_DATE()) - YEAR(birthday)) AS age
FROM Customer
ORDER BY age ASC
LIMIT 3;


SELECT c.full_name, o.order_id, o.order_date
FROM `Order` o
JOIN Customer c ON o.customer_id = c.customer_id;


SELECT COUNT(category_id) AS `Số lượng sản phẩm`
FROM Product
GROUP BY category_id
HAVING COUNT(category_id) > 2;


SELECT product_name, price 
FROM Product
Where price > (
	SELECT AVG(price)
    FROM Product
);


SELECT c.full_name, c.email, c.birthday
FROM Customer c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

SELECT p.category_id AS 'Thứ tự loại', SUM (od.quantity * od.unit_price) AS 'Tổng tiền'
FROM Product p
JOIN Order_Detail od ON p.product_id = od.product_id
GROUP BY category_id
HAVING SUM(price) > 1.2 * (
SELECT AVG(total_revenues)
FROM (
	SELECT SUM(Order_Details.quantity * Order_Details.unit_price) AS total_revenues
    FROM Order_Details
    JOIN Product ON Order_Details.product_id = Product.product_id
    GROUP BY Product.category_id
) AS TEMP_TABLE
);


SELECT product_name, price
FROM Product p1
WHERE price = (
	SELECT MAX(price) AS 'Giá đắt nhất'
    FROM Product p2
    WHERE p2.category_id = p1.category_id);

SELECT full_name, email
FROM Customer
WHERE customer_id IN (
	SELECT customer_id
	FROM Orders    
	WHERE order_id IN (    
		SELECT order_id
		FROM Order_Detail
		WHERE product_id IN (
				SELECT product_id
				FROM Product 
				WHERE category_id IN (
					SELECT category_id
                    FROM Category
                    WHERE category_name = 'Điện tử'
				)
		)
	)
);