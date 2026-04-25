CREATE DATABASE MINI_MART;
USE MINI_MART;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    customer_type VARCHAR(20) CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) CHECK (price > 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, full_name, phone, address, customer_type)
VALUES 
(1, 'Nguyen Van An', '0911000001', 'Ha Noi', 'VIP'),
(2, 'Le Thi Binh', '0911000002', 'TP HCM', 'VIP'),
(3, 'Tran Van Cuong', '0911000003', 'Da Nang', 'Normal'),
(4, 'Pham Minh Duc', '0911000004', 'Can Tho', 'Normal'),
(5, 'Hoang Anh Em', '0911000005', 'Hai Phong', 'Normal'),
(6, 'Vu Chi Fe', '0911000006', 'Hue', 'Normal'),
(7, 'Dang Thu Giang', '0911000007', 'Nha Trang', 'Normal');

INSERT INTO products (id, product_name, category, price, stock)
VALUES 
(1, 'Sua Tuoi', 'Thuc Pham', 25000, 50),
(2, 'Banh Mi', 'Thuc Pham', 15000, 20),
(3, 'Nuoc Suoi', 'Thuc Pham', 5000, 100),
(4, 'Xa Phong', 'Hoa My Pham', 45000, 30),
(5, 'Dau Goi', 'Hoa My Pham', 120000, 15),
(6, 'Kem Danh Rang', 'Hoa My Pham', 35000, 0),
(7, 'Ao Thun', 'Thoi Trang', 150000, 10),
(8, 'Quan Jean', 'Thoi Trang', 350000, 5),
(9, 'Khan Mat', 'Thoi Trang', 20000, 40),
(10, 'Giay San-dan', 'Thoi Trang', 200000, 8);

INSERT INTO orders (id, customer_id, order_date, status)
VALUES 
(1, 1, '2024-03-01', 'completed'),
(2, 2, '2024-03-02', 'completed'),
(3, 3, '2024-03-03', 'cancelled'),
(4, 4, '2024-03-04', 'completed'),
(5, 5, '2024-03-05', 'completed');

INSERT INTO order_details (id, order_id, product_id, quantity, total_price)
VALUES 
(1, 1, 1, 2, 50000),
(2, 1, 2, 3, 45000),
(3, 1, 4, 1, 45000),
(4, 2, 5, 1, 120000),
(5, 2, 7, 2, 300000),
(6, 3, 1, 1, 25000),
(7, 3, 3, 5, 25000),
(8, 4, 2, 2, 30000),
(9, 4, 9, 1, 20000),
(10, 4, 10, 1, 200000),
(11, 5, 4, 2, 90000),
(12, 5, 8, 1, 350000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

select * from products;