-- 07_trigger_demo.sql : part (k) demo
-- Run as USER1 after USER2 has inserted his rows 

-- new insert
INSERT INTO Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2027-01-10', DATE '2027-01-13', (DATE '2027-01-13' - DATE '2027-01-10') * r.Price, 'CONFIRMED'
FROM   Rooms r, Guests g WHERE r.RoomNumber = '302' AND g.Phone = '01545678901';

-- update: extend the stay by one night
UPDATE Reservations
SET    CheckOutDate = DATE '2027-01-14',
       Cost         = 4 * 3000
WHERE  RoomID = (SELECT RoomID FROM Rooms WHERE RoomNumber = '302')
AND    CheckInDate = DATE '2027-01-10';
COMMIT;

-- log contents
SELECT * FROM Reservations_LOG ORDER BY LogID;
