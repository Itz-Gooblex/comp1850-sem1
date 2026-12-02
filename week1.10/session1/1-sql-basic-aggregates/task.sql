-- 1 - How many restaurants does Leeds Eats have?
SELECT COUNT(*) FROM restaurants; -- 30

-- 2 - What is the most expensive menu item's price? And the cheapest?
SELECT MIN(price) AS cheapest, MAX(price) AS 'most expensive'
FROM menu_items; -- min = £3.50, max = £15.95

-- 3 - What is the average rating of an order? Round it to 2 decimal places and name the column sensibly.
SELECT ROUND(AVG(rating), 2) AS 'average rating'
FROM reviews; -- 3.81

-- 4 - How many menu items are vegetarian?
SELECT COUNT(*) AS 'vegetarian'
FROM menu_items
WHERE is_vegetarian = 1; -- 144

-- 5 - What is the total of all delivery fees Leeds Eats has charged?
SELECT ROUND(SUM(delivery_fee),2) AS 'total fees'
FROM orders; -- £3083.24

-- 6 -How many orders were placed in November 2026?
SELECT COUNT(*) AS 'November orders'
FROM orders
WHERE order_time LIKE '2026-11%'; -- 125

-- 7 - SELECT COUNT(*), COUNT(phone) FROM customers; Will the two numbers be the same? What does the difference tell you?
SELECT COUNT(*), COUNT(phone) FROM customers;
-- COUNT(*) is the number of customers in the relation, COUNT(phone) is the number of unique phone numbers;

-- 8 - Stretch: How many different cuisines are there? (
SELECT COUNT(DISTINCT cuisine) as 'number of cuisines'
FROM restaurants;