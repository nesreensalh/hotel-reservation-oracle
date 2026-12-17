-- 02_manager_users.sql : creates USER1 and USER2 and grants USER1's privileges
-- Run as: MANAGER_USER

-- Create USER1 (object owner) and USER2 (data entry).
CREATE USER USER1 IDENTIFIED BY User1_2026 DEFAULT TABLESPACE USERS;
CREATE USER USER2 IDENTIFIED BY User2_2026 DEFAULT TABLESPACE USERS;

-- USER1 may log in and pass this privilege on to others (ADMIN OPTION).
GRANT CREATE SESSION TO USER1 WITH ADMIN OPTION;

-- Privileges to build project objects.
-- Granted directly (not via a role) because PL/SQL ignores role privileges
GRANT CREATE TABLE, CREATE SEQUENCE, CREATE VIEW,
        CREATE PROCEDURE, CREATE TRIGGER TO USER1;

-- Storage quota on the USERS tablespace.
ALTER USER USER1 QUOTA UNLIMITED ON USERS;
