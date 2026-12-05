-- Project 7: Hotel Reservation System
-- 14_blocking.sql : demonstrates a blocking scenario (part i)
-- Run this file step by step across three separate SQL Developer sessions:
-- USER1, USER2, and MANAGER_USER (or SYS).

-- Step 1: Run in USER1.
-- USER1 updates one row in RESERVATIONS and does NOT commit.
-- This locks the row and blocks any other session trying to update it.
UPDATE USER1.RESERVATIONS
SET    cost = cost + 100
WHERE  reservationid = 1;

-- Do NOT commit yet. Keep this session open.

-- Step 2: Run in USER2.
-- USER2 tries to update the SAME row.
-- This statement will WAIT because USER1 holds the row lock.
UPDATE USER1.RESERVATIONS
SET    cost = cost + 200
WHERE  reservationid = 1;

-- This statement will hang (waiting) until USER1 commits or rolls back.

-- Step 3: Run in MANAGER_USER (or SYS) while USER2 is waiting.
-- This query shows the blocker and the waiting session.
-- Expected result:
--   - USER1: the blocker (blocking_session is NULL)
--   - USER2: the waiter (blocking_session = USER1's SID)
--   - EVENT for USER2: 'enq: TX - row lock contention'
SELECT s.username,
       s.sid,
       s.serial#,
       s.event,
       s.blocking_session
FROM   v$session s
WHERE  s.username IN ('USER1', 'USER2')
ORDER  BY s.sid;

-- Step 4: Run in USER1.
-- USER1 commits (or rolls back) to release the lock.
-- Now USER2 will finish its UPDATE immediately.
COMMIT;

-- Step 5: Run in USER2.
-- USER2 commits to save its update.
COMMIT;
