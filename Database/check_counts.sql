CONNECT selina/selina@192.168.1.71:1521/orclpdb
SELECT 'User'         AS tbl, COUNT(*) AS cnt FROM "User"
UNION ALL SELECT 'Theater',      COUNT(*) FROM Theater
UNION ALL SELECT 'Hall',         COUNT(*) FROM Hall
UNION ALL SELECT 'Movie',        COUNT(*) FROM Movie
UNION ALL SELECT 'Show',         COUNT(*) FROM Show
UNION ALL SELECT 'Seat',         COUNT(*) FROM Seat
UNION ALL SELECT 'Pricing',      COUNT(*) FROM Pricing
UNION ALL SELECT 'User_Booking', COUNT(*) FROM User_Booking
UNION ALL SELECT 'Ticket',       COUNT(*) FROM Ticket
UNION ALL SELECT 'Cancellation', COUNT(*) FROM Cancellation;

-- Also show what PriceIDs exist
SELECT PriceID, IsHoliday, IsRelease, BasePrice FROM Pricing ORDER BY PriceID;

EXIT;
