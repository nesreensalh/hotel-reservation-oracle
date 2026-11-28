-- 06_extra_query.sql : additional SQL query for reporting (part g)
-- Run as: USER1 on FREEPDB1

-- Additional SQL Query: reservations count and total revenue per room type.
-- Joins ROOMS with RESERVATIONS to show, for each room type:
--   - number of reservations
--   - total revenue (sum of reservation cost)
-- Cancelled reservations are excluded from both counts and revenue.
SELECT rm.roomtype AS room_type,
       COUNT(r.reservationid) AS number_of_reservations,
       NVL(SUM(r.cost), 0) AS total_revenue
FROM   rooms rm
LEFT JOIN reservations r ON rm.roomid = r.roomid
                        AND r.status <> 'CANCELLED'
GROUP BY rm.roomtype
ORDER BY total_revenue DESC;



-- Verification: confirm the query returns one row per room type
-- with the correct reservation count and revenue.
-- Expected result (based on current data):
--   SUITE  : 3 reservations, 23000 revenue
--   DOUBLE : 2 reservations, 6000 revenue
--   SINGLE : 3 reservations, 5700 revenue