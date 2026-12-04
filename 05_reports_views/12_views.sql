-- Project 7: Hotel Reservation System
-- 12_views.sql : creates two views for reservations (part h)
-- Run as: USER1 on FREEPDB1



-- View 1: Reservation details with guest name, room number, room type, and nights
CREATE OR REPLACE VIEW vreservationsdetails AS
SELECT r.reservationid,
       g.name AS guest_name,
       rm.roomnumber,
       rm.roomtype,
       r.checkindate,
       r.checkoutdate,
       TRUNC(r.checkoutdate) - TRUNC(r.checkindate) AS nights,
       r.cost,
       r.status
FROM   reservations r
JOIN   guests g ON r.guestid = g.guestid
JOIN   rooms rm ON r.roomid = rm.roomid;


-- View 2: Summary of reservations and total cost per room type
CREATE OR REPLACE VIEW vreservationsummary AS
SELECT rm.roomtype,
       COUNT(r.reservationid) AS number_of_reservations,
       NVL(SUM(r.cost), 0) AS total_cost
FROM   rooms rm
LEFT JOIN reservations r ON rm.roomid = r.roomid
GROUP BY rm.roomtype;



-- Verification: show the output of each view
SELECT * FROM vreservationsdetails;

SELECT * FROM vreservationsummary;
