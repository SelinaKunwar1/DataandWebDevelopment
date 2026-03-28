CONNECT selina/selina@192.168.1.71:1521/orclpdb

INSERT INTO Cancellation (CancellationID, CancellationTime, CancellationStatus, CancellationReason, TicketID)
VALUES (cancellation_seq.NEXTVAL, TIMESTAMP '2026-03-01 09:00:00', 'PROCESSED', 'Customer request', 14);

COMMIT;

-- Final verification counts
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
