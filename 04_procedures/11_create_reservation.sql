-- Project 7: Hotel Reservation System
-- 11_create_reservation.sql : creates the CREATE_RESERVATION stored procedure (part e)
-- Run as: USER1 on FREEPDB1



-- Stored Procedure: CREATE_RESERVATION
-- Creates a new reservation for a given room and guest.
-- Validations:
--   -20003 : check-out date must be after check-in date
--   -20001 : room must not have a non-cancelled reservation overlapping the requested dates
-- On success: inserts a reservation with Status = 'CONFIRMED'
-- and Cost = number of nights * room price.
-- Note: the procedure does NOT commit; the calling block commits.
CREATE OR REPLACE PROCEDURE create_reservation (
    p_roomid   IN NUMBER,
    p_guestid  IN NUMBER,
    p_checkin  IN DATE,
    p_checkout IN DATE
) IS
    v_price      NUMBER;
    v_nights     NUMBER;
    v_conflicts  NUMBER;
BEGIN
    -- Validation 1: check-out must be after check-in
    IF p_checkout <= p_checkin THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Check-out date must be after check-in date.');
    END IF;

    -- Validation 2: check for overlapping non-cancelled reservations
    -- Two stays overlap when: existing CheckIn < new CheckOut
    --                     AND existing CheckOut > new CheckIn
    SELECT COUNT(*)
    INTO   v_conflicts
    FROM   reservations
    WHERE  roomid = p_roomid
    AND    status <> 'CANCELLED'
    AND    checkindate < p_checkout
    AND    checkoutdate > p_checkin;

    IF v_conflicts > 0 THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Room is not available for the requested dates (overlapping reservation).');
    END IF;

    -- Get the room price and calculate the number of nights
    SELECT price
    INTO   v_price
    FROM   rooms
    WHERE  roomid = p_roomid;

    v_nights := TRUNC(p_checkout) - TRUNC(p_checkin);

    -- Insert the new reservation
    INSERT INTO reservations (
        reservationid, roomid, guestid,
        checkindate, checkoutdate, cost, status
    ) VALUES (
        SEQ_RESERVATION_ID.NEXTVAL, p_roomid, p_guestid,
        p_checkin, p_checkout,
        v_nights * v_price, 'CONFIRMED'
    );

    -- No COMMIT here; the calling block commits.
END create_reservation;
/



-- Verification: test the procedure with a successful call and two failing calls.
-- Test order: success first, then overlap error, then date error.

-- Test 1: Successful call (valid dates, no overlap)
-- Expected: new reservation inserted with Status = 'CONFIRMED'
BEGIN
    create_reservation(1, 1, DATE '2026-12-10', DATE '2026-12-13');
    COMMIT;
END;
/

-- Test 2: Failing call - overlapping reservation (error -20001)
-- Uses the same room and overlapping dates as Test 1, so it should fail.
BEGIN
    create_reservation(1, 3, DATE '2026-12-11', DATE '2026-12-14');
    COMMIT;
END;
/

-- Test 3: Failing call - check-out before check-in (error -20003)
BEGIN
    create_reservation(1, 2, DATE '2026-12-20', DATE '2026-12-18');
    COMMIT;
END;
/



-- Verification: confirm the new reservation was inserted correctly.
SELECT reservationid, roomid, guestid, checkindate, checkoutdate, cost, status
FROM   reservations
ORDER  BY reservationid DESC;
