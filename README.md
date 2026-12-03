# Café Management System


## Project Overview
A relational database project built using **MySQL** to manage café operations, including products, categories, customers, employees, and orders.



## Technologies
- MySQL
- MySQL Workbench 8.0
- SQL


## Database Structure
The `CafeManagement` database contains six tables:

- **Categories:** Stores product categories.
- **Products:** Stores menu items and prices.
- **Customers:** Stores customer details and loyalty points.
- **Employees:** Stores employee information.
- **Orders:** Records customer orders and the employees handling them.
- **Order_Details:** Stores the products, quantities, and prices associated with each order.



## Relationships
The database contains five one-to-many relationships:

1. Categories → Products
2. Customers → Orders
3. Employees → Orders
4. Orders → Order_Details
5. Products → Order_Details

*Many-to-Many Relationship:* Orders and Products originally have a many-to-many relationship: one order can contain multiple products, and one product can appear in multiple orders. We resolved this using the `Order_Details` junction table, converting the relationship into two one-to-many relationships.



## Database Features
- Primary keys and foreign keys
- Database normalization (1NF, 2NF, and 3NF)
- Sample data for all six tables
- SQL business reports and analysis queries
- Views for menu information and customer order summaries




## How to Run
1. Open MySQL Workbench.
2. Run `01_database_and_tables.sql`.
3. Run `02_sample_data.sql`.
4. Run `03_business_reports.sql`.
5. Run `04_views.sql`.

Run the scripts in order using a fresh database to avoid duplicate records.



## Project Purpose
This project demonstrates relational database design, SQL skills, normalization, table relationships, and basic business reporting.