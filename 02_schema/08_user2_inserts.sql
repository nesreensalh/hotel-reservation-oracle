-- 08_user2_inserts.sql : USER2 inserts 5 rows into Reservations
-- Run as: USER2 on FREEPDB1


-- Insert a new reservation for Room 101 and Guest Mona Ali.
INSERT INTO USER1.Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT USER1.seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-11-01', DATE '2026-11-03', (DATE '2026-11-03' - DATE '2026-11-01') * r.Price, 'CONFIRMED'
FROM   USER1.Rooms r, USER1.Guests g WHERE r.RoomNumber = '101' AND g.Phone = '01123456789';


-- Insert a new reservation for Room 201 and Guest Omar Khaled.
INSERT INTO USER1.Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT USER1.seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-11-05', DATE '2026-11-08', (DATE '2026-11-08' - DATE '2026-11-05') * r.Price, 'CONFIRMED'
FROM   USER1.Rooms r, USER1.Guests g WHERE r.RoomNumber = '201' AND g.Phone = '01234567890';


-- Insert a new reservation for Room 301 and Guest Sara Mahmoud.
INSERT INTO USER1.Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT USER1.seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-11-10', DATE '2026-11-12', (DATE '2026-11-12' - DATE '2026-11-10') * r.Price, 'CONFIRMED'
FROM   USER1.Rooms r, USER1.Guests g WHERE r.RoomNumber = '301' AND g.Phone = '01545678901';


-- Insert a new reservation for Room 302 and Guest Youssef Ibrahim.
INSERT INTO USER1.Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT USER1.seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-11-15', DATE '2026-11-17', (DATE '2026-11-17' - DATE '2026-11-15') * r.Price, 'CONFIRMED'
FROM   USER1.Rooms r, USER1.Guests g WHERE r.RoomNumber = '302' AND g.Phone = '01056789012';


-- Insert a new reservation for Room 102 and Guest Laila Samir.
INSERT INTO USER1.Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT USER1.seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-11-20', DATE '2026-11-22', (DATE '2026-11-22' - DATE '2026-11-20') * r.Price, 'CONFIRMED'
FROM   USER1.Rooms r, USER1.Guests g WHERE r.RoomNumber = '102' AND g.Phone = '01167890123';


-- Save all the new reservations.
COMMIT;


-- Verification: confirm that USER2 inserted 5 new rows (total should be 8).
SELECT COUNT(*) FROM USER1.Reservations;
