CONNECT selina/selina@192.168.1.71:1521/orclpdb

-- Insert Tickets (SeatID 1-5 exist, PriceID 1-5 exist, BookingID 1-8 exist)
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0001', 'ACTIVE',    1, 1, 1);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0002', 'ACTIVE',    2, 5, 2);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0003', 'ACTIVE',    3, 3, 3);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0004', 'ACTIVE',    4, 1, 4);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0005', 'ACTIVE',    5, 2, 5);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0006', 'CANCELLED', 1, 1, 6);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0007', 'ACTIVE',    2, 4, 7);
INSERT INTO Ticket (TicketID, TicketNumber, TicketStatus, SeatID, PriceID, BookingID)
VALUES (ticket_seq.NEXTVAL, 'TKT-2026-0008', 'ACTIVE',    3, 5, 8);

-- Insert Cancellation (TicketID 6 = 'TKT-2026-0006' CANCELLED)
INSERT INTO Cancellation (CancellationID, CancellationTime, CancellationStatus, CancellationReason, TicketID)
VALUES (cancellation_seq.NEXTVAL, TIMESTAMP '2026-03-01 09:00:00', 'PROCESSED', 'Customer request', 6);

COMMIT;

-- Final verification
SELECT 'User'         AS tbl, COUNT(*) AS cnt FROM "User"
UNION ALL SELECT 'Theater',      COUNT(*) FROM Theater
UNION ALL SELECT 'Hall',         COUNT(*) FROM Hall
UNION ALL SELECT 'Movie',        COUNT(*) FROM Movie
UNION ALL SELECT 'Show',         COUNT(*) FROM Show
UNION ALL SELECT 'Seat',         COUNT(*) FROM Seat
UNION ALL SELECT 'Pricing',      COUNT(*) FROM Pricing
UNION ALL SELECT 'User_Booking', COUNT(*) FROM User_Booking
UNION ALL SELECT 'Ticket',       COUNT(*) FROM Ticket
UNION ALL SELECT 'Cancellation', COUNT(*) FROM Cancellation
ORDER BY 1;

EXIT;
