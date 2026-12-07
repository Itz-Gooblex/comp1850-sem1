-- 1 - List the rewards that cost 300 points or fewer, cheapest first.
SELECT name
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost ASC;
-- Free delivery, then £2 off, then free drink

-- 2 - How many loyalty accounts were created in November 2026?
SELECT COUNT(*) AS 'Accounts made in Nov 26'
FROM loyalty_accounts
WHERE date_created LIKE '2026-11%';
-- 10 accounts

-- 3 - Leeds Eats is adding a new reward: Free garlic bread, costing 150 points, for bronze members and above. Add it.
-- INSERT INTO rewards
-- (reward_id, name, points_cost, tier_required)
-- VALUES (9, 'Free garlic bread', 150, 'bronze');

-- 4 - The customer with loyalty account 5 has moved up to silver. Update their account. Run a SELECT before and after to check it worked.

-- UPDATE loyalty_accounts
-- SET tier = 'silver'
-- WHERE account_id = 5;

-- SELECT * FROM loyalty_accounts

-- 5 - Try to set loyalty account 6's tier to 'platinum'. What happens, and which part of the table design causes it?
UPDATE loyalty_accounts
SET tier = 'platinum'
WHERE account_id = 6;

SELECT * FROM loyalty_accounts;
-- It cancels the request, due to the check for the tier attribute

-- 6 - What is the total number of points spent across all reward transactions? And the average points per transaction, to 1 decimal place?
SELECT SUM(R.points_cost) AS 'Total Points Spent'
FROM reward_transactions AS LT
JOIN rewards AS R
ON LT.reward_id = R.reward_id;
-- 26950 as the total

-- 7 - Which tiers have more than 10 accounts? Show only those tiers.
SELECT DISTINCT tier, COUNT(*)
FROM loyalty_accounts
GROUP BY tier
HAVING COUNT(*) > 10;
-- Bronze has 46 accounts, Silver has 22 accounts

-- 8 - Show the names of all customers with a gold account.
SELECT C.name
FROM customers AS C
JOIN loyalty_accounts AS LA
ON C.customer_id = LA.customer_id
WHERE LA.tier LIKE 'Gold';

-- 9 - For each reward, show its name, how many times it has been used, and the total points spent on it. Most popular first.
SELECT R.name, COUNT(*) AS 'times used', SUM(R.points_cost) AS 'total points spent'
FROM reward_transactions AS RT
JOIN rewards AS R
ON RT.reward_id = R.reward_id
GROUP BY R.name;

-- 10 - Show every reward transaction with the reward's name and the time of the order it was used on.
SELECT R.name, O.order_time AS 'times ordered'
FROM reward_transactions AS RT
JOIN orders AS O
ON RT.order_id = O.order_id
JOIN rewards AS R
ON RT.reward_id = R.reward_id
GROUP BY O.order_time, R.name;

-- 11 - Which customers have spent more than 500 points in total? Show their names and the total, highest first.
SELECT C.name, SUM(points_cost) AS 'total points spent'
FROM customers AS C
JOIN orders as O
ON O.customer_id = C.customer_id
JOIN reward_transactions as LT
ON LT.order_id = O.order_id
GROUP BY C.name
HAVING SUM(points_cost) > 500;

-- 12.
SELECT R.tier_required, LA.tier
FROM reward_transactions as RT
JOIN rewards as R
ON R.reward_id = RT.reward_id
JOIN orders as O
ON RT.order_id = O.order_id
JOIN loyalty_accounts as LA
ON LA.customer_id = O.customer_id
WHERE ((R.tier_required LIKE 'silver') AND (LA.tier LIKE 'bronze')) 
OR ((R.tier_required LIKE 'gold') AND ((LA.tier LIKE 'bronze') OR (LA.tier LIKE 'silver')));
-- Foun


