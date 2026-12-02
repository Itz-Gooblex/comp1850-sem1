-- 1 - How many restaurants are there of each cuisine?
SELECT cuisine, COUNT(*)
FROM restaurants
GROUP BY cuisine;

-- 2 - How many menu items does each restaurant offer? Show restaurant_id and the count.
SELECT restaurant_id, COUNT(*) as 'No. of items'
FROM menu_items
GROUP BY restaurant_id;

-- 3 - What is the average menu item price at each restaurant?
SELECT restaurant_id, ROUND(AVG(price), 2) as 'average price'
FROM menu_items
GROUP BY restaurant_id;

-- 4 - Which restaurant offers the most menu items?
SELECT restaurant_id, COUNT(*)
FROM menu_items
GROUP BY restaurant_id
HAVING COUNT(*) = MAX(COUNT()

-- 5 - How many orders are there of each status?
SELECT status, COUNT(order_id)
FROM orders
GROUP BY status;

-- 6 - How many orders has each driver delivered? Look at the first row of the results: what does a NULL driver_id mean?
SELECT driver_id, COUNT(*)
FROM orders
GROUP BY driver_id;
-- NULL are the number of orders that we're unassigned

-- 7 - SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id;
-- What does the difference between the two counts tell you on each row?
SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id;
-- COUNT(*) is the number of orders from each restaurant
-- COUNT(driver_id) is the number of unique drivers assigned to each restaurant

-- 8 - A colleague wants the number of restaurants per cuisine, with the restaurant names. They run...
-- SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine;
-- It runs without an error, but the name column is misleading. Why? How could you make this work the way they want?
SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine, name;
-- This query only select the first name of the restaurant for each cuisine. To fix it, there write 'GROUP BY cuisine, name'