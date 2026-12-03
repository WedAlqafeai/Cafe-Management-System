# Database Normalization #


## 1. First Normal Form (1NF)
All tables contain unique primary keys, and each column stores a single atomic value. There are no repeating groups or multiple values stored in one field.


## 2. Second Normal Form (2NF)
All tables are in 1NF. Every non-key attribute depends on the entire primary key. The tables use single-column primary keys, so there are no partial dependencies.


## 3. Third Normal Form (3NF)
All tables are in 2NF. Non-key attributes depend on the primary key, the whole key, and nothing but the key. Related information is separated into appropriate tables to reduce redundancy.


## 4. Relationship Design
- Categories → Products: One-to-Many
- Customers → Orders: One-to-Many
- Employees → Orders: One-to-Many
- Orders → Order_Details: One-to-Many
- Products → Order_Details: One-to-Many


The Order_Details table resolves the many-to-many relationship between Orders and Products. It stores the quantity and unit price for each product in an order.


## 5. Conclusion
The database is designed to follow the principles of 1NF, 2NF, and 3NF. This structure improves data consistency, reduces unnecessary duplication, and makes the database easier to maintain.
