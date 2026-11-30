.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

-- 1  Standardise cuisine names (italian, ITALIAN → Italian)
-- UPDATE restaurants 
-- SET cuisine = UPPER(SUBSTR(cuisine, 1, 1)) || LOWER(SUBSTR(cuisine, 2, LENGTH(cuisine)-1));

-- 2 Make postcodes upper case with no extra spaces (hint: UPPER(), TRIM())

-- UPDATE restaurants
-- SET postcode = UPPER(TRIM(postcode));
-- UPDATE customers
-- SET postcode = UPPER(TRIM(postcode));

-- SELECT * FROM restaurants;
-- SELECT * FROM customers;

-- 3 Set missing delivery fees to £2.49
-- UPDATE orders
-- SET delivery_fee = 2.49
-- WHERE status = 'cancelled';

-- SELECT * from orders;

-- 4 Delete the test accounts (emails ending in @test.com)
-- DELETE
-- FROM customers
-- WHERE email LIKE '%@test.com';

-- 5 Find the duplicate restaurant and remove it safely

-- SELECT name
-- FROM restaurants
-- GROUP BY name
-- HAVING COUNT(*) > 1

SELECT *
FROM restaurants
GROUP BY restaurant_id
HAVING name = 'Spicy Route';
