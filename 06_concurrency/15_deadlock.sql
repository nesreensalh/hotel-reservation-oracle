-- Project 7: Hotel Reservation System
-- 15_deadlock.sql : demonstrates a deadlock scenario (part j)
-- Run this file step by step across two separate SQL Developer sessions:
-- USER1 and USER2.

-- Step 1: Run in USER1.
-- USER1 updates a row in RESERVATIONS (row A) and does NOT commit.
-- This locks the row and prepares for the deadlock.
UPDATE USER1.RESERVATIONS
SET    cost = cost + 100
WHERE  reservationid = 1;

-- Do NOT commit yet.

-- Step 2: Run in USER2.
-- USER2 updates a row in ROOMS (row R) and does NOT commit.
-- This locks the room row and prepares for the deadlock.
UPDATE USER1.ROOMS
SET    price = price + 100
WHERE  roomid = 1;

-- Do NOT commit yet.

-- Step 3: Run in USER1.
-- USER1 tries to update the SAME row in ROOMS (row R).
-- This will WAIT because USER2 holds the lock on that row.
UPDATE USER1.ROOMS
SET    price = price + 200
WHERE  roomid = 1;

-- This statement will hang (waiting).

-- Step 4: Run in USER2.
-- USER2 tries to update the SAME row in RESERVATIONS (row A).
-- Within a few seconds, Oracle detects the deadlock and one session
-- receives: ORA-00060: deadlock detected while waiting for resource
UPDATE USER1.RESERVATIONS
SET    cost = cost + 200
WHERE  reservationid = 1;

-- Expected: ORA-00060 deadlock detected.

-- Step 5: Run in the session that got ORA-00060 (USER1 in this run).
ROLLBACK;

-- Step 6: Run in the other session (USER2).
ROLLBACK;
