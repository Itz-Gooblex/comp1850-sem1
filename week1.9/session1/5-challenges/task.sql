.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

.tables

-- Bronze
SELECT *
FROM drivers;

SELECT name, price
FROM menu_items;

SELECT name
FROM restaurants
WHERE cuisine = 'Indian';

-- Silver
SELECT name
FROM menu_items
WHERE is_vegetarian = 1 AND price <= 8.00
ORDER BY price ASC;
LIMIT 10;

-- Gold
SELECT order_id
FROM orders
WHERE status = 'placed' AND order_time LIKE '____-10%';

SELECT COUNT(*) as 'Number of Orders'
FROM orders
WHERE order_time LIKE '____-__-__ 21:__' OR order_time LIKE '____-__-__ 22:__' OR order_time LIKE '____-__-__ 23:__'

