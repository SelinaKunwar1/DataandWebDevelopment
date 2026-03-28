-- =============================================================
--  CinemaBookingSystem — Sample Data Script
--  Replaces old data with the requested dataset
-- =============================================================

-- ---- Remove existing data (child to parent order) ----------
DELETE FROM Cancellation;
DELETE FROM Ticket;
DELETE FROM User_Booking;
DELETE FROM Seat;
DELETE FROM Pricing;
DELETE FROM Show;
DELETE FROM Movie;
DELETE FROM Hall;
DELETE FROM Theater;
DELETE FROM "User";

-- ---- Users --------------------------------------------------
-- Note: schema does not have Password; Age is set to NULL.
INSERT INTO "User" (UserID, UserName, Phone, Email, Age)
VALUES (1, 'Rajesh Shrestha', '9841234567', 'rajesh.shrestha@email.com', NULL);
INSERT INTO "User" (UserID, UserName, Phone, Email, Age)
VALUES (2, 'Sunita Gurung', '9851234568', 'sunita.gurung@email.com', NULL);
INSERT INTO "User" (UserID, UserName, Phone, Email, Age)
VALUES (3, 'Amit Tamang', '9861234569', 'amit.tamang@email.com', NULL);
INSERT INTO "User" (UserID, UserName, Phone, Email, Age)
VALUES (4, 'Priya Poudel', '9871234570', 'priya.poudel@email.com', NULL);
INSERT INTO "User" (UserID, UserName, Phone, Email, Age)
VALUES (5, 'Bikram Lama', '9881234571', 'bikram.lama@email.com', NULL);

-- ---- Movies -------------------------------------------------
INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating)
VALUES (1, 'Kabaddi 4', 'Action/Drama', DATE '2024-09-27', 'U');
INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating)
VALUES (2, 'Pashupati Prasad 2', 'Comedy/Drama', DATE '2023-08-04', 'U');
INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating)
VALUES (3, 'Jatrai Jatra', 'Comedy', DATE '2024-11-15', 'U');
INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating)
VALUES (4, 'Lal Purja', 'Drama/Romance', DATE '2024-12-01', 'PG');
INSERT INTO Movie (MovieID, MovieTitle, Genre, ReleaseDate, Rating)
VALUES (5, 'Mero Best Friend', 'Romance/Comedy', DATE '2024-10-20', 'U');

-- ---- Theaters ----------------------------------------------
INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls)
VALUES (1, 'QFX Cinemas', 'Civil Mall, Kathmandu', 'info@qfxcinemas.com', 5);
INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls)
VALUES (2, 'Big Movies', 'Bhaktapur', 'contact@bigmovies.com.np', 3);
INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls)
VALUES (3, 'Jai Nepal Hall', 'Jamal, Kathmandu', 'info@jaynepal.com.np', 2);
INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls)
VALUES (4, 'Gopi Krishna Cinema', 'New Road, Kathmandu', 'gopikrishna@cinema.com', 1);
INSERT INTO Theater (TheaterID, TheaterName, TheaterLocation, TheaterEmail, TotalHalls)
VALUES (5, 'FCube Cinemas', 'Bag Bazar, Kathmandu', 'fcube@movies.com.np', 4);

-- ---- Halls --------------------------------------------------
INSERT INTO Hall (HallID, HallName, HallCapacity, HallNumber, HallType, TheaterID)
VALUES (1, 'Suwarna Kakshya', 50, 1, 'Premium', 1);
INSERT INTO Hall (HallID, HallName, HallCapacity, HallNumber, HallType, TheaterID)
VALUES (2, 'Rajat Kakshya', 80, 2, 'Standard', 1);
INSERT INTO Hall (HallID, HallName, HallCapacity, HallNumber, HallType, TheaterID)
VALUES (3, 'Parda Ghar', 100, 1, 'Standard', 2);
INSERT INTO Hall (HallID, HallName, HallCapacity, HallNumber, HallType, TheaterID)
VALUES (4, 'Rajakiya Kakshya', 60, 1, 'Premium', 3);
INSERT INTO Hall (HallID, HallName, HallCapacity, HallNumber, HallType, TheaterID)
VALUES (5, 'Pragatisilal Hall', 120, 1, 'Standard', 4);

-- ---- Pricing ------------------------------------------------
-- Y/N converted to 1/0 to match NUMBER(1) columns.
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (1, 0, 0, 300);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (2, 1, 0, 400);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (3, 0, 1, 500);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (4, 1, 1, 600);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (5, 0, 0, 250);

-- ---- Seats --------------------------------------------------
INSERT INTO Seat (SeatID, SeatNumber, SeatRow, SeatType, SeatStatus, HallID)
VALUES (1, 'A1', 'A', 'Premium', 'AVAILABLE', 1);
INSERT INTO Seat (SeatID, SeatNumber, SeatRow, SeatType, SeatStatus, HallID)
VALUES (2, 'A2', 'A', 'Premium', 'BOOKED', 1);
INSERT INTO Seat (SeatID, SeatNumber, SeatRow, SeatType, SeatStatus, HallID)
VALUES (3, 'B1', 'B', 'Standard', 'AVAILABLE', 2);
INSERT INTO Seat (SeatID, SeatNumber, SeatRow, SeatType, SeatStatus, HallID)
VALUES (4, 'B2', 'B', 'Standard', 'AVAILABLE', 2);
INSERT INTO Seat (SeatID, SeatNumber, SeatRow, SeatType, SeatStatus, HallID)
VALUES (5, 'C1', 'C', 'Standard', 'BOOKED', 3);

-- ---- Shows --------------------------------------------------
INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID)
VALUES (1, '12:00 PM', DATE '2024-12-25', 'Regular', 'Nepali', 1, 1);
INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID)
VALUES (2, '03:00 PM', DATE '2024-12-25', 'Regular', 'Nepali', 2, 2);
INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID)
VALUES (3, '06:00 PM', DATE '2024-12-25', 'Regular', 'Nepali', 3, 3);
INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID)
VALUES (4, '09:00 PM', DATE '2024-12-26', 'First Day First Show', 'Nepali', 4, 4);
INSERT INTO Show (ShowID, ShowTime, ShowDate, ShowType, Language, MovieID, HallID)
VALUES (5, '12:30 PM', DATE '2024-12-26', 'Regular', 'Nepali', 5, 5);

-- ---- User Bookings -----------------------------------------
INSERT INTO User_Booking (BookingID, BookingStatus, BookingTime, PaymentStatus, ShowID, UserID)
VALUES (1, 'CONFIRMED', TO_TIMESTAMP('2024-12-23 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'PAID', 1, 1);
INSERT INTO User_Booking (BookingID, BookingStatus, BookingTime, PaymentStatus, ShowID, UserID)
VALUES (2, 'CONFIRMED', TO_TIMESTAMP('2024-12-23 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'PAID', 2, 2);
INSERT INTO User_Booking (BookingID, BookingStatus, BookingTime, PaymentStatus, ShowID, UserID)
VALUES (3, 'CONFIRMED', TO_TIMESTAMP('2024-12-23 14:15:00', 'YYYY-MM-DD HH24:MI:SS'), 'PAID', 3, 3);
INSERT INTO User_Booking (BookingID, BookingStatus, BookingTime, PaymentStatus, ShowID, UserID)
VALUES (4, 'PENDING', TO_TIMESTAMP('2024-12-23 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), 'PENDING', 4, 4);
INSERT INTO User_Booking (BookingID, BookingStatus, BookingTime, PaymentStatus, ShowID, UserID)
VALUES (5, 'CONFIRMED', TO_TIMESTAMP('2024-12-23 18:20:00', 'YYYY-MM-DD HH24:MI:SS'), 'PAID', 5, 5);

-- ---- Tickets ------------------------------------------------
-- Source values for payment method/ticket type are not present in schema.
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (1, 'TKT-2024-0001', 'ACTIVE', 2, 2, 1);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (2, 'TKT-2024-0002', 'ACTIVE', 5, 1, 2);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (3, 'TKT-2024-0003', 'ACTIVE', 1, 3, 3);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (4, 'TKT-2024-0004', 'ACTIVE', 3, 1, 4);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (5, 'TKT-2024-0005', 'ACTIVE', 4, 5, 5);

-- ---- Cancellations -----------------------------------------
INSERT INTO Cancellation (CancellationID, CancellationStatus, CancellationTime, CancellationReason, TicketID)
VALUES (1, 'Processed', TO_TIMESTAMP('2024-12-23 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Time Schedule Changed', 1);
INSERT INTO Cancellation (CancellationID, CancellationStatus, CancellationTime, CancellationReason, TicketID)
VALUES (2, 'Pending', TO_TIMESTAMP('2024-12-23 13:30:00', 'YYYY-MM-DD HH24:MI:SS'), 'Personal Reasons', 2);
INSERT INTO Cancellation (CancellationID, CancellationStatus, CancellationTime, CancellationReason, TicketID)
VALUES (3, 'Processed', TO_TIMESTAMP('2024-12-23 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Show Cancelled', 3);
INSERT INTO Cancellation (CancellationID, CancellationStatus, CancellationTime, CancellationReason, TicketID)
VALUES (4, 'Rejected', TO_TIMESTAMP('2024-12-23 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Refund Time Expired', 4);
INSERT INTO Cancellation (CancellationID, CancellationStatus, CancellationTime, CancellationReason, TicketID)
VALUES (5, 'Processed', TO_TIMESTAMP('2024-12-23 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Medical Emergency', 5);

COMMIT;
