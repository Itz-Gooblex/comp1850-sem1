.headers on
.mode column

-- Insert entities with the same primary key
--INSERT INTO drivers (driver_id, name, vehicle, phone) VALUES (1, 'Andy', 'Car', '07334 192049');
--INSERT INTO drivers (driver_id, name, vehicle, phone) VALUES (1, 'Samantha', 'Bike', '07756 728991');#
-- Should return UNIQUE property not followed
-- Returned 'UNIQUE constraint failed: drivers.driver_id'

-- A customer with no email
-- INSERT INTO customers (customer_id, name, email, postcode, phone) VALUES (45, 'John', 'LS3 9AS', 'john.wavers@outlook.com','07894 120193');
-- Should return NOT NULL constraint failed
-- 'NOT NULL constraint failed: customers.email'

-- Insert an order for a driver who doesn't exist 
-- INSERT INTO orders (order_id, driver_id, customer_id, restaurant_id, order_time, status) VALUES (16, 23, 45, 34, '2026-12-01 18:32', 'placed');
-- Should return a REFERENCE error
-- Did not break

-- Insert a review with a rating of 7
-- INSERT INTO reviews (review_id, order_id, rating) VALUES (23, 16, 7);
-- Should return bounds error
-- 'CHECK constraint failed: rating BETWEEN 1 AND 5'

-- Insert two customers with the same email
-- INSERT INTO customers (customer_id, name, email, postcode, phone) VALUES (45, 'John', 'LS3 9AS', 'john.wavers@outlook.com','07894 120193');
-- Should return UNIQUE constraint failed
-- 'UNIQUE constraint failed: customers.email'