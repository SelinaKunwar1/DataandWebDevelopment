SET PAGESIZE 50
SET LINESIZE 120
CONNECT selina/selina@192.168.1.71:1521/orclpdb
-- Check actual IDs in each table
SELECT 'User' AS tbl, UserID AS id, UserName AS label FROM "User"
UNION ALL
SELECT 'Theater', TheaterID, TheaterName FROM Theater
UNION ALL
SELECT 'Hall', HallID, HallName FROM Hall
UNION ALL
SELECT 'Movie', MovieID, MovieTitle FROM Movie
UNION ALL
SELECT 'Show', ShowID, TO_CHAR(ShowDate,'DD-MON-YY')||' '||ShowTime FROM Show
UNION ALL
SELECT 'Seat', SeatID, SeatNumber||'-'||SeatRow FROM Seat
UNION ALL
SELECT 'Pricing', PriceID, TO_CHAR(BasePrice) FROM Pricing
UNION ALL
SELECT 'Booking', BookingID, BookingStatus FROM User_Booking
ORDER BY 1, 2;
EXIT;
