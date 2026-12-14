-Write 10 queries (joins, group by, subquery) and commit them as sql/queries.sql.

mysql> use s3db2;
Database changed
mysql> CREATE TABLE customers (
    ->     customer_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     customer_name VARCHAR(50),
    ->     city VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.13 sec)

mysql> CREATE TABLE orders (
    ->     order_id INT PRIMARY KEY AUTO_INCREMENT,
    ->     customer_id INT,
    ->     order_date DATE,
    ->     amount DECIMAL(10,2),
    ->     FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    -> );
Query OK, 0 rows affected (0.12 sec)

mysql> INSERT INTO customers(customer_name, city) VALUES
    -> ('Rahul', 'Hyderabad'),
    -> ('Priya', 'Bangalore'),
    -> ('Arjun', 'Chennai'),
    -> ('Sneha', 'Mumbai'),
    -> ('Ravi', 'Delhi');
Query OK, 5 rows affected (0.09 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO orders(customer_id, order_date, amount) VALUES
    -> (1, '2026-01-10', 2000),
    -> (1, '2026-01-15', 3500),
    -> (2, '2026-01-12', 1500),
    -> (3, '2026-01-13', 4500),
    -> (3, '2026-01-20', 2500),
    -> (5, '2026-01-21', 6000);
Query OK, 6 rows affected (0.01 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> -- 1. INNER JOIN
mysql> SELECT c.customer_name, o.order_id, o.amount
    -> FROM customers c
    -> JOIN orders o
    -> ON c.customer_id = o.customer_id;
+---------------+----------+---------+
| customer_name | order_id | amount  |
+---------------+----------+---------+
| Rahul         |        1 | 2000.00 |
| Rahul         |        2 | 3500.00 |
| Priya         |        3 | 1500.00 |
| Arjun         |        4 | 4500.00 |
| Arjun         |        5 | 2500.00 |
| Ravi          |        6 | 6000.00 |
+---------------+----------+---------+
6 rows in set (0.02 sec)

mysql> -- 2. LEFT JOIN
mysql> SELECT c.customer_name, o.order_id
    -> FROM customers c
    -> LEFT JOIN orders o
    -> ON c.customer_id = o.customer_id;
+---------------+----------+
| customer_name | order_id |
+---------------+----------+
| Rahul         |        1 |
| Rahul         |        2 |
| Priya         |        3 |
| Arjun         |        4 |
| Arjun         |        5 |
| Sneha         |     NULL |
| Ravi          |        6 |
+---------------+----------+
7 rows in set (0.08 sec)

mysql> -- 3. RIGHT JOIN
mysql> SELECT c.customer_name, o.order_id
    -> FROM customers c
    -> RIGHT JOIN orders o
    -> ON c.customer_id = o.customer_id;
+---------------+----------+
| customer_name | order_id |
+---------------+----------+
| Rahul         |        1 |
| Rahul         |        2 |
| Priya         |        3 |
| Arjun         |        4 |
| Arjun         |        5 |
| Ravi          |        6 |
+---------------+----------+
6 rows in set (0.00 sec)

mysql> -- 4. Count orders per customer
mysql> SELECT customer_id, COUNT(*) AS total_orders
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+--------------+
| customer_id | total_orders |
+-------------+--------------+
|           1 |            2 |
|           2 |            1 |
|           3 |            2 |
|           5 |            1 |
+-------------+--------------+
4 rows in set (0.01 sec)

mysql> -- 5. Total amount spent by each customer
mysql> SELECT customer_id, SUM(amount) AS total_amount
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+--------------+
| customer_id | total_amount |
+-------------+--------------+
|           1 |      5500.00 |
|           2 |      1500.00 |
|           3 |      7000.00 |
|           5 |      6000.00 |
+-------------+--------------+
4 rows in set (0.07 sec)

mysql> -- 6. Average order amount per customer
mysql> SELECT customer_id, AVG(amount) AS avg_amount
    -> FROM orders
    -> GROUP BY customer_id;
+-------------+-------------+
| customer_id | avg_amount  |
+-------------+-------------+
|           1 | 2750.000000 |
|           2 | 1500.000000 |
|           3 | 3500.000000 |
|           5 | 6000.000000 |
+-------------+-------------+
4 rows in set (0.00 sec)

mysql> -- 7. Customers spending more than 5000
mysql> SELECT customer_id, SUM(amount) AS total_amount
    -> FROM orders
    -> GROUP BY customer_id
    -> HAVING SUM(amount) > 5000;
+-------------+--------------+
| customer_id | total_amount |
+-------------+--------------+
|           1 |      5500.00 |
|           3 |      7000.00 |
|           5 |      6000.00 |
+-------------+--------------+
3 rows in set (0.07 sec)

mysql> -- 8. Customers who placed orders (Subquery)
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id IN
    -> (
    ->     SELECT customer_id
    ->     FROM orders
    -> );
+---------------+
| customer_name |
+---------------+
| Rahul         |
| Priya         |
| Arjun         |
| Ravi          |
+---------------+
4 rows in set (0.07 sec)

mysql> -- 9. Orders above average amount (Subquery)
mysql> SELECT *
    -> FROM orders
    -> WHERE amount >
    -> (
    ->     SELECT AVG(amount)
    ->     FROM orders
    -> );
+----------+-------------+------------+---------+
| order_id | customer_id | order_date | amount  |
+----------+-------------+------------+---------+
|        2 |           1 | 2026-01-15 | 3500.00 |
|        4 |           3 | 2026-01-13 | 4500.00 |
|        6 |           5 | 2026-01-21 | 6000.00 |
+----------+-------------+------------+---------+
3 rows in set (0.07 sec)

mysql> -- 10. Customer with highest order amount (Subquery)
mysql> SELECT customer_name
    -> FROM customers
    -> WHERE customer_id =
    -> (
    ->     SELECT customer_id
    ->     FROM orders
    ->     WHERE amount =
    ->     (
    ->         SELECT MAX(amount)
    ->         FROM orders
    ->     )
    -> );
+---------------+
| customer_name |
+---------------+
| Ravi          |
+---------------+
1 row in set (0.00 sec)

mysql>
