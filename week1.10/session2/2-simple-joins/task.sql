-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*)
FROM loyalty_accounts
GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.
SELECT O.order_id, R.name
FROM orders AS O JOIN restaurants as R
ON O.restaurant_id = R.restaurant_id;

-- Show each menu item's name next to its restaurant's name.

SELECT M.name, R.name
FROM menu_items AS M JOIN restaurants as R
ON M.restaurant_id = R.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.

SELECT C.name, L.tier
FROM customers AS C JOIN loyalty_accounts as L
ON C.customer_id = L.customer_id;

-- List all orders from Italian restaurants, newest first.
SELECT O.*
FROM orders as O JOIN restaurants as R
ON O.restaurant_id = R.restaurant_id
WHERE R.cuisine = 'Italian'
ORDER By O.order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.
SELECT RT.order_id, R.name, RT.points_cost
FROM reward_transactions as RT JOIN rewards AS R
ON RT.reward_id = R.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT R.name, COUNT(*)
FROM restaurants as R JOIN menu_items as M
ON R.restaurant_id = M.restaurant_id
GROUP BY R.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT D.name, COUNT(*)
FROM drivers as D JOIN orders as O
ON D.driver_id = O.driver_id
GROUP BY D.name
ORDER BY COUNT(*) DESC;

-- Which reward has been used the most? Show its name.

SELECT R.name, COUNT(*)
FROM rewards as R JOIN reward_transactions as RT
ON R.reward_id = RT.reward_id
GROUP BY R.name
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.

SELECT R.name, ROUND(AVG(rev.rating), 1) as 'average rating'
FROM restaurants as R JOIN reviews as rev JOIN orders as O
ON R.restaurant_id = O.restaurant_id AND O.order_id = rev.order_id
GROUP BY R.name