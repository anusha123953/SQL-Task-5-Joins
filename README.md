# SQL-Task-5-Joins
SQL Joins Task - Inner, Left, Right, Full Join Implementation
# SQL Task 5 - Joins

## 📌 Objective

To learn and implement SQL JOIN operations (INNER, LEFT, RIGHT, FULL) by combining data from multiple tables.

---

## 🗂 Tables Used

### 1. Customers

* customer_id (Primary Key)
* name
* city

### 2. Orders

* order_id (Primary Key)
* customer_id (Foreign Key)
* product
* amount

---

## 🔗 Joins Implemented

### 🔹 INNER JOIN

Returns only matching records from both tables.

### 🔹 LEFT JOIN

Returns all records from Customers and matching records from Orders.

### 🔹 RIGHT JOIN

Returns all records from Orders and matching records from Customers.

### 🔹 FULL JOIN

Returns all records from both tables using UNION.

---

## 📊 Output

All JOIN outputs are included as screenshots in the `screenshots` folder.

---

## 🧠 ER Diagram

The ER diagram shows a one-to-many relationship:

* One customer can have multiple orders.

---

## 🛠 Tools Used

* MySQL Command Line / Workbench
* draw.io (for ER diagram)

---

## ✅ Outcome

Successfully learned how to combine data from multiple tables using SQL JOIN operations and understood relationships between tables.

