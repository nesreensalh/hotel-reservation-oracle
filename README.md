# Hotel Reservation System – Oracle Database

A Database 2 practical project that implements a Hotel Reservation System using Oracle SQL and PL/SQL. The project demonstrates database administration, user and privilege management, relational schema design, stored program units, reporting, triggers, and transaction concurrency.

## Project Overview

The system manages hotel rooms, guests, and reservations. It includes database security, reservation validation, automated logging, reporting queries, and practical demonstrations of blocking and deadlocks.

| Item | Details |
|---|---|
| Project | Hotel Reservation System |
| Course | Database 2 |
| Database | Oracle Database Free (23ai / 26ai) |
| Pluggable Database (PDB) | `FREEPDB1` |
| Development Tool | Oracle SQL Developer |

## Team

| Member | Parts | Folder |
|---|---|---|
| Person 1 | a, c - Users, roles, privileges, ALTER USER | `01_security` |
| Person 2 | b, k - Tables, sequences, constraints, trigger | `02_schema` |
| Person 3 | d, g - Functions, additional query | `03_functions` |
| Person 4 | e - Stored procedure | `04_procedures` |
| Person 5 | f, h - Cursor report, views | `05_reports_views` |
| Person 6 | i, j - Blocking, deadlock | `06_concurrency` |

## Project Structure

```text
hotel-reservation-oracle/
│
├── 01_security/
│   ├── 01_dba_setup.sql
│   ├── 02_manager_users.sql
│   ├── 03_user1_grant_session.sql
│   ├── 04_Alter_USER2_Password_and_Session_Info.sql
│   └── 05_Grant_Object_Privileges_to_USER2.sql
│
├── 02_schema/
│   ├── 06_schema_and_trigger.sql
│   ├── 07_trigger_demo.sql
│   └── 08_user2_inserts.sql
│
├── 03_functions/
│   ├── 09_functions.sql
│   └── 10_extra_query.sql
│
├── 04_procedures/
│   └── 11_create_reservation.sql
│
├── 05_reports_views/
│   ├── 12_views.sql
│   └── 13_cursor_report.sql
│
├── 06_concurrency/
│   ├── 14_blocking.sql
│   └── 15_deadlock.sql
│
├── Pic/
│   └── Screenshots organized by SQL script
│
└── README.md
```

## Database Components

### 1. Security and User Management

- Create and manage database users and roles.
- Grant system and object privileges.
- Configure session access.
- Modify USER2's password and retrieve session information.
- Verify granted privileges and role assignments.

### 2. Database Schema

The project includes the following main tables:

| Table | Description |
|---|---|
| `ROOMS` | Stores hotel room information. |
| `GUESTS` | Stores guest information. |
| `RESERVATIONS` | Stores hotel reservation records. |
| `RESERVATIONS_LOG` | Records reservation insert and update operations. |

Sequences generate identifiers, while constraints help maintain data integrity.

### 3. Functions and Additional Query

The project includes three PL/SQL functions that:

- Calculate stay duration.
- Retrieve room price.
- Check room availability.

An additional SQL query calculates reservation counts and revenue by room type.

### 4. Stored Procedure

The `CREATE_RESERVATION` procedure:

- Validates check-in and check-out dates.
- Checks for overlapping reservations.
- Retrieves the room price.
- Calculates the reservation cost.
- Inserts a confirmed reservation.
- Raises application errors when validation fails.

### 5. Views and Cursor Report

Two views provide different reservation perspectives:

- Reservation details.
- Reservation summary.

A PL/SQL cursor FOR LOOP generates a reservation report using joined data and conditional status labels.

### 6. Trigger and Logging

An `AFTER INSERT OR UPDATE` trigger automatically records reservation changes in `RESERVATIONS_LOG`.

### 7. Transaction Concurrency

The project demonstrates two transaction scenarios:

- **Blocking:** Shows how one transaction waits while another session holds a row lock.
- **Deadlock:** Demonstrates conflicting locks involving the reservations and rooms tables and the Oracle `ORA-00060` error.

## Database Users

| User | Responsibility |
|---|---|
| `SYS` / `SYSTEM` | Database administration and initial setup. |
| `MANAGER_USER` | User and privilege management. |
| `USER1` | Owns the project schema and database objects. |
| `USER2` | Performs reservation data-entry operations. |

## Execution Order

1. Make sure Oracle Database Free is installed and the `FREEPDB1` PDB is available.
2. Connect to the appropriate database account using Oracle SQL Developer.
3. Execute `01_security/01_dba_setup.sql` using the account specified in its script instructions.
4. Execute `01_security/02_manager_users.sql` as `MANAGER_USER`.
5. Execute `01_security/03_user1_grant_session.sql` as `USER1`.
6. Execute `02_schema/06_schema_and_trigger.sql` as `USER1` to create the schema objects and initial data.
7. Execute `01_security/04_Alter_USER2_Password_and_Session_Info.sql` using the manager account.
8. Execute `01_security/05_Grant_Object_Privileges_to_USER2.sql` as `USER1` after the required objects have been created.
9. Execute `02_schema/07_trigger_demo.sql` and `02_schema/08_user2_inserts.sql` using the accounts specified in their script headers.
10. Execute the remaining scripts in numerical order, following the connection instructions in each file.

**Important:** Some scripts require different database accounts or multiple sessions. Check the comments at the beginning of each SQL file before execution. The concurrency demonstrations require separate database sessions. Do not publish database passwords or personal credentials.

## Screenshots and Documentation

The `Pic/` directory contains screenshots documenting the implementation and execution of the project. Screenshots are grouped into subfolders corresponding to their SQL scripts, making it easier to follow each project section and review its results.

## Technologies Used

- Oracle Database Free
- SQL
- PL/SQL
- Oracle SQL Developer
- Git and GitHub

## Learning Outcomes

This project provides practical experience with:

- Relational database design and constraints.
- SQL queries and joins.
- Oracle users, roles, and privileges.
- PL/SQL functions and stored procedures.
- Triggers and automated logging.
- Views and cursor-based reports.
- Transaction management, blocking, and deadlocks.

## Repository Conventions

- SQL scripts include comments describing their purpose and execution account.
- SQL comments are written in English.
- Keep screenshots organized in the `Pic/` directory by their corresponding SQL script.
- Never commit database passwords, personal credentials, or other secrets.

---

**Course:** Database 2  
**Project:** Hotel Reservation System – Oracle Database