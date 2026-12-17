-- 09_functions.sql : creates three functions for the hotel reservation system
-- Run as: USER1 on FREEPDB1


-- Function 1: Calculate the number of nights between check-in and check-out.
-- Returns 1 if the dates are the same day (minimum stay of one night).
CREATE OR REPLACE FUNCTION calculate_stay_duration (
    p_checkin  IN DATE,
    p_checkout IN DATE
) RETURN NUMBER IS
    v_nights NUMBER;
BEGIN
    v_nights := TRUNC(p_checkout) - TRUNC(p_checkin);

    IF v_nights < 1 THEN
        v_nights := 1;
    END IF;

    RETURN v_nights;
END calculate_stay_duration;
/


-- Function 2: Return the nightly price of a room based on its type.
-- Types: SINGLE = 1900, DOUBLE = 3000, SUITE = 7000.
CREATE OR REPLACE FUNCTION get_room_price (
    p_roomtype IN VARCHAR2
) RETURN NUMBER IS
    v_price NUMBER;
BEGIN
    CASE UPPER(p_roomtype)
        WHEN 'SINGLE' THEN v_price := 1900;
        WHEN 'DOUBLE' THEN v_price := 3000;
        WHEN 'SUITE'  THEN v_price := 7000;
        ELSE v_price := 0;
    END CASE;

    RETURN v_price;
END get_room_price;
/


-- Function 3: Check whether a room is available for a given date range.
-- Returns 'AVAILABLE' if there is no active (non-cancelled) reservation
-- overlapping the requested dates, otherwise returns 'NOT AVAILABLE'.
CREATE OR REPLACE FUNCTION check_room_availability (
    p_roomid    IN NUMBER,
    p_checkin   IN DATE,
    p_checkout  IN DATE
) RETURN VARCHAR2 IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO   v_count
    FROM   reservations
    WHERE  roomid = p_roomid
    AND    status <> 'CANCELLED'
    AND    checkindate < p_checkout
    AND    checkoutdate > p_checkin;

    IF v_count = 0 THEN
        RETURN 'AVAILABLE';
    ELSE
        RETURN 'NOT AVAILABLE';
    END IF;
END check_room_availability;
/



-- Verification: test the three functions with sample data.
SELECT calculate_stay_duration(DATE '2026-11-01', DATE '2026-11-04') AS stay_nights
FROM   dual;

SELECT get_room_price('SINGLE') AS single_price,
       get_room_price('DOUBLE') AS double_price,
       get_room_price('SUITE')  AS suite_price
FROM   dual;

SELECT check_room_availability(101, DATE '2026-12-01', DATE '2026-12-03') AS availability
FROM   dual;