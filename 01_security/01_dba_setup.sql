-- Project 7: Hotel Reservation System
-- 01_dba_setup.sql : creates MANAGER_ROLE and MANAGER_USER
-- Run as: SYSTEM on FREEPDB1 (one statement requires SYS, noted below)


-- Create a custom role that groups the privileges the Manager needs.
CREATE ROLE MANAGER_ROLE;

-- System privileges for the role:
--   CREATE SESSION        : connect to the database
--   CREATE USER           : create new database accounts
--   ALTER USER            : modify existing accounts (password, lock/unlock, quota)
--   GRANT ANY PRIVILEGE   : grant system privileges to other users
GRANT CREATE SESSION, CREATE USER, ALTER USER, GRANT ANY PRIVILEGE
  TO MANAGER_ROLE;

-- Object privilege: allow the role to monitor sessions through V$SESSION.
-- NOTE: run this one statement as SYS, because SYS owns V_$SESSION.
GRANT SELECT ON SYS.V_$SESSION TO MANAGER_ROLE;
  
-- Verification: confirm that the role holds the object privilege on V$SESSION.
SELECT grantee, table_name, privilege
FROM   dba_tab_privs
WHERE  grantee = 'MANAGER_ROLE';

-- Create the Manager account.
CREATE USER MANAGER_USER IDENTIFIED BY Mgr_2026;

-- Assign the role to the Manager account.
GRANT MANAGER_ROLE TO MANAGER_USER;


-- Verification: system privileges held by the role.
SELECT grantee, privilege, admin_option
FROM   dba_sys_privs
WHERE  grantee = 'MANAGER_ROLE';

-- Verification: object privilege held by the role.
SELECT grantee, table_name, privilege
FROM   dba_tab_privs
WHERE  grantee = 'MANAGER_ROLE';

-- Verification: role assigned to the Manager.
SELECT grantee, granted_role
FROM   dba_role_privs
WHERE  grantee = 'MANAGER_USER';
