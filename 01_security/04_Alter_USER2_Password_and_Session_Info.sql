-- 04_Alter_USER2_Password_and_Session_Info.sql: ALTER USER demonstration and session information 
-- Run as: MANAGER_USER

-- The Manager modifies USER2 by changing its password.
ALTER USER USER2 IDENTIFIED BY User2_New_2026;

-- Display the current session's username, SID and SERIAL#.
SELECT username, sid, serial#
FROM   v$session
WHERE  sid = SYS_CONTEXT('USERENV', 'SID');
