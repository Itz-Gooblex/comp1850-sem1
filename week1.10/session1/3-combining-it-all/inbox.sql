-- 1 - What is the average delivery fee across all our orders? Please round it to 2 decimal places. I need the figure for a meeting.
SELECT ROUND(AVG(delivery_fee), 2)
FROM orders;
-- The average delivery fee is £2.37

-- 2 - Drivers sometimes need to call customers. How many customers do we have with no phone number on file?
SELECT COUNT(*) as 'Phoneless Customers'
FROM customers
WHERE phone = NULL;
-- There are no customer that with no phone number on file

-- 3 - How many restaurants do we have for each type of cuisine? I want to see if we need more of any type.
SELECT cuisine, COUNT(*)
FROM restaurants
GROUP BY cuisine;
-- There are 2 restaurants for each cuisine except for Indian, Italian which have 4 restaurants

-- 4 - The diagram says an order can have no driver. How many orders don't have a driver yet?
SELECT COUNT(*)
FROM orders
WHERE driver_id = NULL;
-- There are no orders that don't have a driver

-- 5 - Which restaurant has had the most orders? I'd like to thank them. The restaurant ID is fine.
SELECT restaurant_id, COUNT(*) AS highest
FROM orders
GROUP BY restaurant_id
ORDER BY COUNT(*) DESC
LIMIT 1;
-- The id for that restaurant is 1

-- 6 - The diagram says a driver can deliver many orders. What's the most orders any one driver has delivered? I want to check nobody is overloaded.
SELECT driver_id, COUNT(*) AS highest
FROM orders
GROUP BY driver_id
ORDER BY COUNT(*) DESC;
-- Driver 17 has delivered 94 orders

-- 7 - Which star rating (1 to 5) do customers give most often?
SELECT rating, COUNT(*)
FROM reviews
GROUP BY rating;
-- The most common rating is 5 start

-- 8 - Which cuisines have more than 3 restaurants? I only want to see those cuisines, not the full list.
SELECT cuisine, COUNT(*)
FROM restaurants
GROUP BY cuisine
HAVING COUNT(*) > 3;
-- Indian, Italian are the only cuisine with more than 3 restaurants

-- 9 - The diagram says every restaurant offers at least one menu item. Is that true? And which restaurant has the fewest items?
SELECT restaurant_id, COUNT(*) AS lowest
FROM orders
GROUP BY restaurant_id
ORDER BY COUNT(*) ASC
LIMIT 1;
-- Yes, every restaurant offers at least one menu items, and restaurant with the lowest values has an id of 17

-- 10 - Has any customer been referred by more than one person? If not, can you tell me who has referred the most new customers?
SELECT customer_id, COUNT(referred_by)
FROM customers
GROUP BY customer_id
HAVING COUNT(referred_by) > 1;

SELECT referred_by, COUNT(*)
FROM customers
GROUP BY referred_by
ORDER BY COUNT(*) DESC;
-- There are no customers that have been referred to more than one person
-- and the person who was reffered to the most customer had the id 67



