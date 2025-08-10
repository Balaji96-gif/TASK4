CREATE DATABASE ecommerce;
USE ecommerce;
-- Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);

-- Categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50)
);

-- Products
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    cost DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
select * from customers WHERE country = 'USA';

select sum(total_amount) as total_sales from orders;
select c.country, count(o.order_id) as total_orders, sum(o.total_amount) as revenue
from customers c 
join orders o on c.customer_id = o.customer_id
group by c.country;

select product_name, price
from products
where price > (select avg(price) from products);

create view top_customers as
select 
c.customers_id,
concat(c.first_name, ' ', c.last_name) as customer_name, 
sum(o.total_amount) as total_spent
from customers c 
join orders o 
     on c.customer_id = o.customer_id
group by 
     c.customer_id, c.first_name, c.last_name
having total_spent > 50000;

SELECT * FROM top_customers;

SHOW COLUMNS FROM customers;

CREATE VIEW top_customers AS
SELECT 
    c.customer_id, 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name, 
    SUM(o.total_amount) AS total_spent
FROM customers c 
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name
HAVING total_spent > 50000;

CREATE INDEX idx_customer_id ON orders(customer_id);

SELECT * FROM top_customers;

