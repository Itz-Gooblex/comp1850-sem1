-- W1
SELECT M.membership, COUNT(*) AS 'number of trips', ROUND(SUM(T.cost),2) as 'total cost'
FROM members AS M
JOIN trips as T
ON M.member_id = T.member_id
GROUP BY M.membership
ORDER BY COUNT(*) DESC;

-- W2
SELECT M.first_name, M.last_name, COUNT(*)
FROM members AS M
JOIN trips as T
ON M.member_id = T.member_id
GROUP BY M.first_name, M.last_name
HAVING COUNT(*) > 10
ORDER BY COUNT(*) DESC, last_name ASC;

-- W3
SELECT T.trip_id, M.last_name, S.name, T.duration_mins
FROM members AS M
JOIN trips as T
ON M.member_id = T.member_id
JOIN stations AS S
ON T.start_station = S.station_id
WHERE T.duration_mins > 60
ORDER BY T.duration_mins DESC;

-- W4
SELECT S.name, COUNT(*)
FROM stations AS S
JOIN trips as T
ON S.station_id = T.start_station
WHERE T.start_time LIKE '2026-11%'
GROUP BY S.name
HAVING COUNT(*) > 5
ORDER BY COUNT(*) DESC, S.name ASC;

-- W5
SELECT M.last_name, ROUND(SUM(T.cost), 2) AS total_spent
FROM members AS M
JOIN trips as T
ON M.member_id = T.member_id
JOIN bikes as B
ON T.bike_id = B.bike_id
WHERE B.bike_type = 'electric'
GROUP BY M.last_name
HAVING total_spent > 50
ORDER BY total_spent DESC;