-- 06_schema_and_trigger.sql
-- Parts (b) and (k). Run as USER1.
-- Additions to the original schema: Rooms.RoomNumber (UNIQUE), the sequences,
-- the Reservations_LOG table and the extra constraints.

-- sequences
CREATE SEQUENCE seq_room_id        START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_guest_id       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_reservation_id START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE seq_log_id         START WITH 1 INCREMENT BY 1 NOCACHE;

-- tables
CREATE TABLE Rooms (
  RoomID      NUMBER        CONSTRAINT pk_rooms PRIMARY KEY,
  RoomNumber  VARCHAR2(10)  CONSTRAINT nn_rooms_number NOT NULL,
  RoomType    VARCHAR2(20)  CONSTRAINT nn_rooms_type   NOT NULL,
  Floor       NUMBER(3)     CONSTRAINT nn_rooms_floor  NOT NULL,
  Price       NUMBER(10,2)  CONSTRAINT nn_rooms_price  NOT NULL,
  CONSTRAINT uq_rooms_number UNIQUE (RoomNumber),
  CONSTRAINT ck_rooms_type   CHECK (RoomType IN ('SINGLE','DOUBLE','SUITE')),
  CONSTRAINT ck_rooms_floor  CHECK (Floor >= 0),
  CONSTRAINT ck_rooms_price  CHECK (Price > 0)
);

CREATE TABLE Guests (
  GuestID  NUMBER         CONSTRAINT pk_guests PRIMARY KEY,
  Name     VARCHAR2(100)  CONSTRAINT nn_guests_name  NOT NULL,
  Phone    VARCHAR2(20)   CONSTRAINT nn_guests_phone NOT NULL,
  CONSTRAINT uq_guests_phone UNIQUE (Phone)
);

CREATE TABLE Reservations (
  ReservationID  NUMBER        CONSTRAINT pk_reservations PRIMARY KEY,
  RoomID         NUMBER        CONSTRAINT nn_res_room  NOT NULL,
  GuestID        NUMBER        CONSTRAINT nn_res_guest NOT NULL,
  CheckInDate    DATE          CONSTRAINT nn_res_in    NOT NULL,
  CheckOutDate   DATE          CONSTRAINT nn_res_out   NOT NULL,
  Cost           NUMBER(10,2)  CONSTRAINT nn_res_cost  NOT NULL,
  Status         VARCHAR2(10)  DEFAULT 'CONFIRMED' CONSTRAINT nn_res_status NOT NULL,
  CONSTRAINT fk_res_room   FOREIGN KEY (RoomID)  REFERENCES Rooms(RoomID),
  CONSTRAINT fk_res_guest  FOREIGN KEY (GuestID) REFERENCES Guests(GuestID),
  CONSTRAINT ck_res_dates  CHECK (CheckOutDate > CheckInDate),
  CONSTRAINT ck_res_cost   CHECK (Cost > 0),
  CONSTRAINT ck_res_status CHECK (Status IN ('CONFIRMED','COMPLETED','CANCELLED'))
);

CREATE TABLE Reservations_LOG (
  LogID          NUMBER        CONSTRAINT pk_res_log PRIMARY KEY,
  ReservationID  NUMBER        CONSTRAINT nn_log_resid  NOT NULL,
  ActionType     VARCHAR2(10)  CONSTRAINT nn_log_action NOT NULL,
  ActionTime     TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,
  CONSTRAINT ck_log_action CHECK (ActionType IN ('INSERT','UPDATE'))
);

-- trigger
CREATE OR REPLACE TRIGGER trg_reservations_log
AFTER INSERT OR UPDATE ON Reservations
FOR EACH ROW
BEGIN
  IF INSERTING THEN
    INSERT INTO Reservations_LOG (LogID, ReservationID, ActionType)
    VALUES (seq_log_id.NEXTVAL, :NEW.ReservationID, 'INSERT');
  ELSIF UPDATING THEN
    INSERT INTO Reservations_LOG (LogID, ReservationID, ActionType)
    VALUES (seq_log_id.NEXTVAL, :NEW.ReservationID, 'UPDATE');
  END IF;
END;
/

-- rooms
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '101', 'SINGLE', 1,  800);
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '102', 'SINGLE', 1,  850);
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '201', 'DOUBLE', 2, 1200);
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '202', 'DOUBLE', 2, 1300);
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '301', 'SUITE',  3, 2500);
INSERT INTO Rooms (RoomID, RoomNumber, RoomType, Floor, Price) VALUES (seq_room_id.NEXTVAL, '302', 'SUITE',  3, 3000);

-- guests
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Ahmed Hassan',    '01012345678');
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Mona Ali',        '01123456789');
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Omar Khaled',     '01234567890');
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Sara Mahmoud',    '01545678901');
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Youssef Ibrahim', '01056789012');
INSERT INTO Guests (GuestID, Name, Phone) VALUES (seq_guest_id.NEXTVAL, 'Laila Samir',     '01167890123');

-- old reservations (cost = nights * price)
INSERT INTO Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-10-01', DATE '2026-10-04', (DATE '2026-10-04' - DATE '2026-10-01') * r.Price, 'COMPLETED'
FROM   Rooms r, Guests g WHERE r.RoomNumber = '101' AND g.Phone = '01012345678';

INSERT INTO Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-10-10', DATE '2026-10-12', (DATE '2026-10-12' - DATE '2026-10-10') * r.Price, 'COMPLETED'
FROM   Rooms r, Guests g WHERE r.RoomNumber = '201' AND g.Phone = '01123456789';

INSERT INTO Reservations (ReservationID, RoomID, GuestID, CheckInDate, CheckOutDate, Cost, Status)
SELECT seq_reservation_id.NEXTVAL, r.RoomID, g.GuestID,
       DATE '2026-10-20', DATE '2026-10-22', (DATE '2026-10-22' - DATE '2026-10-20') * r.Price, 'CANCELLED'
FROM   Rooms r, Guests g WHERE r.RoomNumber = '301' AND g.Phone = '01234567890';
COMMIT;

-- checks
SELECT table_name FROM user_tables ORDER BY table_name;
SELECT sequence_name FROM user_sequences ORDER BY sequence_name;
SELECT table_name, constraint_name, constraint_type, search_condition
FROM   user_constraints
WHERE  table_name IN ('ROOMS','GUESTS','RESERVATIONS','RESERVATIONS_LOG')
ORDER  BY table_name, constraint_type;
SELECT * FROM Rooms ORDER BY RoomID;
SELECT * FROM Guests ORDER BY GuestID;
SELECT * FROM Reservations ORDER BY ReservationID;
