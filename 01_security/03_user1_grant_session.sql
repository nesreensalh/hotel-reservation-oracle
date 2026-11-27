-- 03_user1_grant_session.sql : USER1 lets USER2 log in
-- Run as: USER1

-- Possible only because USER1 received CREATE SESSION WITH ADMIN OPTION.
GRANT CREATE SESSION TO USER2;
