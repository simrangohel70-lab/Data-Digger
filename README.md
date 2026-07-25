# 🕵️‍♂️ Data Digger

A PostgreSQL-based Database Management System for managing **Clients, Purchases, Items, and Purchase Details** using SQL.

---

# 📌 Project Overview

**Data Digger** is a relational database project developed using **PostgreSQL**. The main purpose of this project is to store and manage shop-related information in a structured way. It demonstrates how different tables are connected using **Primary Keys** and **Foreign Keys** while performing various SQL operations.

This project covers basic as well as intermediate SQL concepts like table creation, data insertion, updating records, deleting records, filtering data, sorting, and using aggregate functions.

---

# 🎯 Objectives

- 🗂️ Create and manage a PostgreSQL database.
- 👥 Store client information.
- 🛒 Manage purchase records.
- 📦 Maintain product details.
- 🔗 Build relationships between multiple tables.
- 📊 Perform CRUD operations.
- 📈 Generate reports using SQL functions.

---

# 🛠️ Technologies Used

- 🐘 PostgreSQL
- 💻 SQL
- 🖥️ pgAdmin 4

---

# 📂 Database Name

```
shop_management
```

---

# 📋 Tables Used

## 👤 Clients

The **Clients** table stores customer information such as client ID, name, email, and city. Every client has a unique **ClientID**, which acts as the **Primary Key**.

| Column | Description |
|---------|-------------|
| ClientID | Primary Key |
| ClientName | Client Name |
| ClientEmail | Email Address |
| City | Client City |

---

## 🛒 Purchases

The **Purchases** table stores purchase records of clients. Each purchase is connected to a client using the **ClientID Foreign Key**.

| Column | Description |
|---------|-------------|
| PurchaseID | Primary Key |
| ClientID | Foreign Key |
| PurchaseDate | Date of Purchase |
| BillAmount | Total Purchase Amount |

---

## 📦 Items

The **Items** table stores all product-related information such as product name, price, and available quantity.

| Column | Description |
|---------|-------------|
| ItemID | Primary Key |
| ItemName | Product Name |
| Price | Product Price |
| QuantityAvailable | Available Stock |

---

## 🧾 PurchaseDetails

The **PurchaseDetails** table stores detailed information about each purchase. It connects the **Purchases** and **Items** tables using foreign keys.

| Column | Description |
|---------|-------------|
| DetailID | Primary Key |
| PurchaseID | Foreign Key |
| ItemID | Foreign Key |
| Quantity | Purchased Quantity |
| TotalPrice | Total Price |

---

# ✨ Features

- ✅ Database Creation
- ✅ Table Creation
- ✅ Data Insertion
- ✅ Data Retrieval
- ✅ Data Update
- ✅ Data Deletion
- ✅ Data Filtering using WHERE
- ✅ Data Sorting using ORDER BY
- ✅ Range Search using BETWEEN
- ✅ Aggregate Functions
- ✅ GROUP BY
- ✅ LIMIT
- ✅ Primary Key & Foreign Key Relationships

---

# 📊 SQL Operations Performed

### ➕ INSERT

Inserted sample records into all four tables to store client, purchase, item, and purchase detail information.

### 🔍 SELECT

Retrieved complete records as well as filtered records using different SQL conditions.

### ✏️ UPDATE

Modified existing records like client city, purchase amount, and product price.

### ❌ DELETE

Deleted records while maintaining proper foreign key relationships.

---

# 📈 Aggregate Functions Used

### 🔹 MAX()

Returns the highest value from a column.

### 🔹 MIN()

Returns the lowest value from a column.

### 🔹 AVG()

Calculates the average bill amount.

### 🔹 SUM()

Calculates the total revenue generated.

### 🔹 COUNT()

Counts how many times a product has been sold.

---

# 🔗 Table Relationships

- 👤 One Client can have multiple Purchases.
- 🛒 One Purchase can contain multiple Purchase Details.
- 📦 One Item can appear in multiple Purchase Details.

These relationships are maintained using **Foreign Keys**, ensuring data consistency and integrity.

---

# 📚 SQL Concepts Covered

- Database Creation
- Table Creation
- Primary Key
- Foreign Key
- CRUD Operations
- WHERE Clause
- ORDER BY
- BETWEEN
- Aggregate Functions
- GROUP BY
- LIMIT

---

# 📸 Output Screenshots

Add screenshots of:

- 📷 Database Creation
- 📷 Clients Table
- 📷 Purchases Table
- 📷 Items Table
- 📷 PurchaseDetails Table
- 📷 Aggregate Function Results
- 📷 Top 3 Most Ordered Products
- 📷 Delete Operation Output

---

# 🎓 Learning Outcomes

Through this project, I learned how to:

- ✅ Create and manage databases in PostgreSQL.
- ✅ Design relational database tables.
- ✅ Use Primary Keys and Foreign Keys.
- ✅ Perform CRUD operations.
- ✅ Retrieve and filter data using SQL queries.
- ✅ Sort and organize records.
- ✅ Use Aggregate Functions for data analysis.
- ✅ Maintain relationships between multiple tables.

---

# 👩‍💻 Author

**Name:** Simran

**Project Name:** Data Digger

**Database:** PostgreSQL

**Language:** SQL

---

# ⭐ Conclusion

**Data Digger** is a beginner-friendly PostgreSQL project that demonstrates the practical implementation of SQL concepts. It provides a clear understanding of relational databases, table relationships, CRUD operations, and data analysis using SQL queries. This project serves as a strong foundation for learning database management systems
