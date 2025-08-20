CREATE DATABASE IF NOT EXISTS uao_tec;
USE uao_tec;

-- Dimensiones
CREATE TABLE product (
product_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
category VARCHAR(50) NOT NULL,
brand VARCHAR(50) NOT NULL,
unit_price DECIMAL(10,2) NOT NULL,
unit_cost DECIMAL(10,2) NOT NULL
);

CREATE TABLE customer (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
city VARCHAR(60) NOT NULL,
country VARCHAR(60) NOT NULL,
age INT NOT NULL
);

CREATE TABLE channel (
channel_id INT PRIMARY KEY AUTO_INCREMENT,
channel VARCHAR(30) NOT NULL   -- 'Physical Store' / 'Online'
);

CREATE TABLE date (
date_id INT PRIMARY KEY,       -- ej. 20250131
full_date DATE NOT NULL,
month TINYINT NOT NULL,
quarter TINYINT NOT NULL,
year SMALLINT NOT NULL
);

-- Hechos
CREATE TABLE sales (
fact_id BIGINT PRIMARY KEY AUTO_INCREMENT,
date_id INT NOT NULL,
product_id INT NOT NULL,
customer_id INT NOT NULL,
channel_id INT NOT NULL,
quantity INT NOT NULL,
unit_price_sale DECIMAL(10,2) NOT NULL,
-- FKs
CONSTRAINT fk_fs_date FOREIGN KEY (date_id) REFERENCES DimDate(date_id),
CONSTRAINT fk_fs_product FOREIGN KEY (product_id) REFERENCES DimProduct(product_id),
CONSTRAINT fk_fs_customer FOREIGN KEY (customer_id) REFERENCES DimCustomer(customer_id),
CONSTRAINT fk_fs_channel FOREIGN KEY (channel_id) REFERENCES DimChannel(channel_id)
);