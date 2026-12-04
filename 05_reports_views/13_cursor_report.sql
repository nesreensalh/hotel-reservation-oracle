-- Project 7: Hotel Reservation System
-- 13_cursor_report.sql : cursor report for reservations (part f)
-- Run as: USER1 on FREEPDB1



-- Part f: Processing & Reporting (Cursor)
-- Displays each reservation with guest name, room number, room type,
-- check-in, check-out, cost, and a status label using IF/ELSIF.
SET SERVEROUTPUT ON SIZE UNLIMITED;

DECLARE
    CURSOR res_cur IS
        SELECT r.reservationid,
               g.name AS guest_name,
               rm.roomnumber,
               rm.roomtype,
               r.checkindate,
               r.checkoutdate,
               r.cost,
               r.status
        FROM   reservations r
        JOIN   guests g ON r.guestid = g.guestid
        JOIN   rooms rm ON r.roomid = rm.roomid
        ORDER  BY r.reservationid;

    v_label VARCHAR2(100);
    v_line  VARCHAR2(1000);
BEGIN
    FOR rec IN res_cur LOOP
        IF rec.status = 'CONFIRMED' THEN
            v_label := 'CONFIRMED - Upcoming stay';
        ELSIF rec.status = 'COMPLETED' THEN
            v_label := 'COMPLETED - Stay finished';
        ELSE
            v_label := 'CANCELLED - Reservation cancelled';
        END IF;

        v_line := 'Reservation ' || rec.reservationid ||
                  ' | Guest: ' || rec.guest_name ||
                  ' | Room: ' || rec.roomnumber ||
                  ' (' || rec.roomtype || ')' ||
                  ' | Check-in: ' || TO_CHAR(rec.checkindate, 'DD-MON-YYYY') ||
                  ' | Check-out: ' || TO_CHAR(rec.checkoutdate, 'DD-MON-YYYY') ||
                  ' | Cost: ' || rec.cost ||
                  ' | Status: ' || v_label;

        DBMS_OUTPUT.PUT_LINE(v_line);
    END LOOP;
END;
/
