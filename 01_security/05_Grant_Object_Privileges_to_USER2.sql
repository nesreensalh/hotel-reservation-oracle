-- 05_Grant_Object_Privileges_to_USER2.sql: grants object privileges from USER1 to USER2
-- Execute this script after 06_schema_and_trigger.sql, as it depends on the tables and sequences created there.
-- Run as: USER1 on FREEPDB1

-- Object privilege: allow USER2 to read the Rooms table.
GRANT SELECT ON Rooms TO USER2;


-- Object privilege: allow USER2 to read the Guests table.
GRANT SELECT ON Guests TO USER2;


-- Object privilege: allow USER2 to read, insert, and update reservations.
-- WITH GRANT OPTION lets USER2 pass these privileges to other users.
GRANT SELECT, INSERT, UPDATE ON Reservations TO USER2 WITH GRANT OPTION;


-- Object privilege: allow USER2 to use the sequences when inserting new rows.
GRANT SELECT ON seq_room_id TO USER2;
GRANT SELECT ON seq_guest_id TO USER2;
GRANT SELECT ON seq_reservation_id TO USER2;


-- Verification: object privileges granted by USER1 to USER2.
SELECT grantee, table_name, privilege, grantable
FROM   user_tab_privs_made
WHERE  grantee = 'USER2'
ORDER  BY table_name, privilege;
