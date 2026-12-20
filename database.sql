CREATE DATABASE IF NOT EXISTS koperasi CHARACTER SET utf8mb4; USE koperasi;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,username VARCHAR(80) UNIQUE,password_hash VARCHAR(255),role ENUM('pengurus','penjaga'));
CREATE TABLE products(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(150),category VARCHAR(100),price INT UNSIGNED,stock INT UNSIGNED,min_stock INT UNSIGNED);
CREATE TABLE sales(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT,total INT UNSIGNED,status ENUM('active','cancelled') DEFAULT 'active',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,cancelled_at DATETIME NULL,FOREIGN KEY(user_id) REFERENCES users(id));
CREATE TABLE sale_items(id INT AUTO_INCREMENT PRIMARY KEY,sale_id INT,product_id INT,quantity INT UNSIGNED,unit_price INT UNSIGNED,FOREIGN KEY(sale_id) REFERENCES sales(id),FOREIGN KEY(product_id) REFERENCES products(id));
CREATE TABLE stock_entries(id INT AUTO_INCREMENT PRIMARY KEY,product_id INT,quantity INT UNSIGNED,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(product_id) REFERENCES products(id));
INSERT INTO products(name,category,price,stock,min_stock) VALUES ('Pulpen','Alat tulis',3000,20,5),('Kertas folio','Alat tulis',500,50,50),('Buku','Alat tulis',6000,10,3),('Masker','Perlengkapan praktikum',2000,0,5),('Roti','Makanan',5000,8,3);
INSERT INTO users(username,password_hash,role) VALUES ('pengurus','$2y$12$/vsV.4woZCLcpUw9YIvWxu222p7Ody5JByD47aH3YEkMxEXQmqKqu','pengurus');
INSERT INTO users(username,password_hash,role) VALUES ('penjaga','$2y$12$jTskgtD9qhvjHH8CTK7CLORnOJ.VrgcHbNzoGi2icNXH48Sp1Orfa','penjaga');
