
CREATE DATABASE IF NOT EXISTS CafeManagement;
USE CafeManagement;


CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(25)
);


CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(25),
    price DECIMAL(4,2),
    category_id INT,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
);


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    loyalty_points INT NOT NULL DEFAULT 0
);


CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    job_title VARCHAR(30),
    salary DECIMAL(8,2),
    phone VARCHAR(15)
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id)
        REFERENCES Employees(employee_id)
);


CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(4,2),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);
