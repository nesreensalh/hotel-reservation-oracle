# Hotel Reservation System (Oracle)

Database course project (Project 7). Oracle Database 23ai Free, PDB `FREEPDB1`.

## Team
| Member | Parts | Folder |
|---|---|---|
| Person 1 | a, c - Users, roles, privileges, ALTER USER | `01_security` |
| Person 2 | b, k - Tables, sequences, constraints, trigger | `02_schema` |
| Person 3 | d, g - Functions, additional query | `03_functions` |
| Person 4 | e - Stored procedure | `04_procedures` |
| Person 5 | f, h - Cursor report, views | `05_reports_views` |
| Person 6 | i, j - Blocking, deadlock | `06_concurrency` |

## Execution order
1. `01_security/01_dba_setup.sql` - run as SYSTEM (one statement as SYS)
2. `01_security/02_manager_users.sql` - run as MANAGER_USER
3. `01_security/03_user1_grant_session.sql` - run as USER1
4. `02_schema` - run as USER1
5. Remaining folders - run as USER1 unless stated in the file header
6. Object privileges to USER2 - run as USER1 after all objects exist

## Connections
| User | Role |
|---|---|
| SYSTEM / SYS | DBA |
| MANAGER_USER | Manager |
| USER1 | Object owner |
| USER2 | Data entry |

## Conventions
- Every file starts with a header comment: file name, purpose, user to run as.
- Comments in English.
- One branch per member: `feature/<name>`; merge through Pull Requests.
