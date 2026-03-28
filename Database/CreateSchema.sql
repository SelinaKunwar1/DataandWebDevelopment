-- =============================================================
--  CinemaBookingSystem — Oracle Schema Creation Script
--  Run this script as the cinema_user (or DBA) in Oracle SQL Developer
--  Drop tables in reverse dependency order first if re-running.
-- =============================================================

-- ---- Drop existing objects (safe order) --------------------
BEGIN
  FOR t IN (SELECT table_name FROM user_tables ORDER BY table_name) LOOP
    EXECUTE IMMEDIATE 'DROP TABLE "' || t.table_name || '" CASCADE CONSTRAINTS';
  END LOOP;
END;
/

BEGIN
  FOR s IN (SELECT sequence_name FROM user_sequences) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || s.sequence_name;
  END LOOP;
END;
/

-- =============================================================
--  TABLES
-- =============================================================

-- User  (quoted because USER is an Oracle reserved word)
CREATE TABLE "User" (
    UserID    NUMBER         NOT NULL,
    UserName  VARCHAR2(100)  NOT NULL,
    Phone     VARCHAR2(20),
    Email     VARCHAR2(150)  UNIQUE,
    Age       NUMBER(3),
    CONSTRAINT pk_user PRIMARY KEY (UserID),
    CONSTRAINT chk_user_age CHECK (Age >= 0 AND Age <= 150)
);

-- Theater
CREATE TABLE Theater (
    TheaterID       NUMBER        NOT NULL,
    TheaterName     VARCHAR2(200) NOT NULL,
    TheaterLocation VARCHAR2(500),
    TheaterEmail    VARCHAR2(150) UNIQUE,
    TotalHalls      NUMBER(4) DEFAULT 0,
    CONSTRAINT pk_theater PRIMARY KEY (TheaterID)
);

-- Hall
CREATE TABLE Hall (
    HallID       NUMBER        NOT NULL,
    HallName     VARCHAR2(100) NOT NULL,
    HallCapacity NUMBER(6)     NOT NULL,
    HallNumber   NUMBER(4),
    HallType     VARCHAR2(50),
    TheaterID    NUMBER        NOT NULL,
    CONSTRAINT pk_hall     PRIMARY KEY (HallID),
    CONSTRAINT fk_hall_thr FOREIGN KEY (TheaterID) REFERENCES Theater(TheaterID) ON DELETE CASCADE
);

-- Movie
CREATE TABLE Movie (
    MovieID      NUMBER        NOT NULL,
    MovieTitle   VARCHAR2(200) NOT NULL,
    Genre        VARCHAR2(100),
    ReleaseDate  DATE,
    Rating       VARCHAR2(10),
    CONSTRAINT pk_movie PRIMARY KEY (MovieID)
);

-- Show  (quoted because SHOW could conflict — keep unquoted but note it)
CREATE TABLE Show (
    ShowID    NUMBER        NOT NULL,
    ShowTime  VARCHAR2(10)  NOT NULL,   -- e.g. '14:30'
    ShowDate  DATE          NOT NULL,
    ShowType  VARCHAR2(50),             -- e.g. '2D', '3D', 'IMAX'
    Language  VARCHAR2(50),
    MovieID   NUMBER        NOT NULL,
    HallID    NUMBER        NOT NULL,
    CONSTRAINT pk_show      PRIMARY KEY (ShowID),
    CONSTRAINT fk_show_mov  FOREIGN KEY (MovieID) REFERENCES Movie(MovieID),
    CONSTRAINT fk_show_hall FOREIGN KEY (HallID)  REFERENCES Hall(HallID)
);

-- User_Booking
CREATE TABLE User_Booking (
    BookingID     NUMBER        NOT NULL,
    BookingStatus VARCHAR2(50)  DEFAULT 'BOOKED',
    BookingTime   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    PaymentStatus VARCHAR2(50)  DEFAULT 'PENDING',
    ShowID        NUMBER        NOT NULL,
    UserID        NUMBER        NOT NULL,
    CONSTRAINT pk_booking      PRIMARY KEY (BookingID),
    CONSTRAINT fk_booking_show FOREIGN KEY (ShowID) REFERENCES Show(ShowID),
    CONSTRAINT fk_booking_user FOREIGN KEY (UserID) REFERENCES "User"(UserID),
    CONSTRAINT chk_bk_status   CHECK (BookingStatus IN ('BOOKED','CONFIRMED','CANCELLED','PENDING')),
    CONSTRAINT chk_pay_status  CHECK (PaymentStatus IN ('PENDING','PAID','FAILED','REFUNDED'))
);

-- Seat
CREATE TABLE Seat (
    SeatID      NUMBER        NOT NULL,
    SeatNumber  VARCHAR2(10)  NOT NULL,
    SeatRow     VARCHAR2(5),
    SeatType    VARCHAR2(50)  DEFAULT 'STANDARD',
    SeatStatus  VARCHAR2(20)  DEFAULT 'AVAILABLE',
    HallID      NUMBER        NOT NULL,
    CONSTRAINT pk_seat      PRIMARY KEY (SeatID),
    CONSTRAINT fk_seat_hall FOREIGN KEY (HallID) REFERENCES Hall(HallID) ON DELETE CASCADE,
    CONSTRAINT chk_seat_status CHECK (SeatStatus IN ('AVAILABLE','BOOKED','BLOCKED'))
);

-- Pricing
CREATE TABLE Pricing (
    PriceID    NUMBER          NOT NULL,
    IsHoliday  NUMBER(1)       DEFAULT 0,
    IsRelease  NUMBER(1)       DEFAULT 0,
    BasePrice  NUMBER(10,2)    NOT NULL,
    CONSTRAINT pk_pricing PRIMARY KEY (PriceID),
    CONSTRAINT chk_holiday CHECK (IsHoliday IN (0,1)),
    CONSTRAINT chk_release CHECK (IsRelease IN (0,1))
);

-- Ticket
CREATE TABLE Ticket (
    TicketID     NUMBER        NOT NULL,
    TicketNumber VARCHAR2(50)  UNIQUE,
    TicketStatus VARCHAR2(50)  DEFAULT 'ACTIVE',
    SeatID       NUMBER        NOT NULL,
    PriceID      NUMBER        NOT NULL,
    BookingID    NUMBER        NOT NULL,
    CONSTRAINT pk_ticket      PRIMARY KEY (TicketID),
    CONSTRAINT fk_ticket_seat FOREIGN KEY (SeatID)    REFERENCES Seat(SeatID),
    CONSTRAINT fk_ticket_prc  FOREIGN KEY (PriceID)   REFERENCES Pricing(PriceID),
    CONSTRAINT fk_ticket_bk   FOREIGN KEY (BookingID) REFERENCES User_Booking(BookingID) ON DELETE CASCADE,
    CONSTRAINT chk_tkt_status CHECK (TicketStatus IN ('ACTIVE','USED','CANCELLED'))
);

-- Cancellation
CREATE TABLE Cancellation (
    CancellationID     NUMBER        NOT NULL,
    CancellationTime   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    CancellationStatus VARCHAR2(50)  DEFAULT 'PROCESSED',
    CancellationReason VARCHAR2(500),
    TicketID           NUMBER        NOT NULL,
    CONSTRAINT pk_cancel       PRIMARY KEY (CancellationID),
    CONSTRAINT fk_cancel_tkt   FOREIGN KEY (TicketID) REFERENCES Ticket(TicketID) ON DELETE CASCADE
);

-- =============================================================
--  SEQUENCES  (auto-increment equivalents)
-- =============================================================
CREATE SEQUENCE user_seq         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE theater_seq      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE hall_seq         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE movie_seq        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE show_seq         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE booking_seq      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seat_seq         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE pricing_seq      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE ticket_seq       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE cancellation_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

-- =============================================================
--  INDEXES  (on FK columns for query performance)
-- =============================================================
CREATE INDEX idx_hall_theater    ON Hall         (TheaterID);
CREATE INDEX idx_show_movie      ON Show         (MovieID);
CREATE INDEX idx_show_hall       ON Show         (HallID);
CREATE INDEX idx_booking_show    ON User_Booking (ShowID);
CREATE INDEX idx_booking_user    ON User_Booking (UserID);
CREATE INDEX idx_seat_hall       ON Seat         (HallID);
CREATE INDEX idx_ticket_seat     ON Ticket       (SeatID);
CREATE INDEX idx_ticket_booking  ON Ticket       (BookingID);
CREATE INDEX idx_cancel_ticket   ON Cancellation (TicketID);

-- =============================================================
--  SYNONYMS / GRANTS  (optional — uncomment if needed)
-- =============================================================
-- GRANT SELECT, INSERT, UPDATE, DELETE ON "User" TO cinema_user;

COMMIT;
