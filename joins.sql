
mysql> CREATE DATABASE internship;
Query OK, 1 row affected (0.415 sec)

mysql> USE internship;
Database changed
mysql>
mysql> CREATE TABLE Customers (
    ->     customer_id INT PRIMARY KEY,
    ->     name VARCHAR(50),
    ->     city VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.355 sec)

mysql>
mysql> CREATE TABLE Orders (
    ->     order_id INT PRIMARY KEY,
    ->     customer_id INT,
    ->     product VARCHAR(50),
    ->     amount INT
    -> );
Query OK, 0 rows affected (0.153 sec)

mysql> INSERT INTO Customers VALUES
    -> (1, 'Aarav', 'Bangalore'),
    -> (2, 'Diya', 'Mumbai'),
    -> (3, 'Vihaan', 'Delhi'),
    -> (4, 'Ishita', 'Chennai');
Query OK, 4 rows affected (0.183 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO Orders VALUES
    -> (101, 1, 'Laptop', 50000),
    -> (102, 2, 'Phone', 20000),
    -> (103, 1, 'Tablet', 15000),
    -> (104, 5, 'Watch', 5000);
Query OK, 4 rows affected (0.058 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> INNER JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id;
+-------+---------+
| name  | product |
+-------+---------+
| Aarav | Laptop  |
| Diya  | Phone   |
| Aarav | Tablet  |
+-------+---------+
3 rows in set (0.088 sec)

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> LEFT JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id;
+--------+---------+
| name   | product |
+--------+---------+
| Aarav  | Tablet  |
| Aarav  | Laptop  |
| Diya   | Phone   |
| Vihaan | NULL    |
| Ishita | NULL    |
+--------+---------+
5 rows in set (0.059 sec)

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> RIGHT JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id;
+-------+---------+
| name  | product |
+-------+---------+
| Aarav | Laptop  |
| Diya  | Phone   |
| Aarav | Tablet  |
| NULL  | Watch   |
+-------+---------+
4 rows in set (0.007 sec)

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> LEFT JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id
    ->
    -> UNION
    ->
    -> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> RIGHT JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id;
+--------+---------+
| name   | product |
+--------+---------+
| Aarav  | Tablet  |
| Aarav  | Laptop  |
| Diya   | Phone   |
| Vihaan | NULL    |
| Ishita | NULL    |
| NULL   | Watch   |
+--------+---------+
6 rows in set (0.042 sec)

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> INNER JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id
    -> WHERE Orders.amount > 20000;
+-------+---------+
| name  | product |
+-------+---------+
| Aarav | Laptop  |
+-------+---------+
1 row in set (0.044 sec)

mysql> SELECT Customers.name, Orders.amount
    -> FROM Customers
    -> INNER JOIN Orders
    -> ON Customers.customer_id = Orders.customer_id
    -> ORDER BY Orders.amount DESC;
+-------+--------+
| name  | amount |
+-------+--------+
| Aarav |  50000 |
| Diya  |  20000 |
| Aarav |  15000 |
+-------+--------+
3 rows in set (0.047 sec)

mysql> SELECT A.name, B.name
    -> FROM Customers A, Customers B
    -> WHERE A.customer_id <> B.customer_id;
+--------+--------+
| name   | name   |
+--------+--------+
| Ishita | Aarav  |
| Vihaan | Aarav  |
| Diya   | Aarav  |
| Ishita | Diya   |
| Vihaan | Diya   |
| Aarav  | Diya   |
| Ishita | Vihaan |
| Diya   | Vihaan |
| Aarav  | Vihaan |
| Vihaan | Ishita |
| Diya   | Ishita |
| Aarav  | Ishita |
+--------+--------+
12 rows in set (0.008 sec)

mysql> SELECT Customers.name, Orders.product
    -> FROM Customers
    -> CROSS JOIN Orders;
+--------+---------+
| name   | product |
+--------+---------+
| Ishita | Laptop  |
| Vihaan | Laptop  |
| Diya   | Laptop  |
| Aarav  | Laptop  |
| Ishita | Phone   |
| Vihaan | Phone   |
| Diya   | Phone   |
| Aarav  | Phone   |
| Ishita | Tablet  |
| Vihaan | Tablet  |
| Diya   | Tablet  |
| Aarav  | Tablet  |
| Ishita | Watch   |
| Vihaan | Watch   |
| Diya   | Watch   |
| Aarav  | Watch   |
+--------+---------+
16 rows in set (0.006 sec)

mysql>
