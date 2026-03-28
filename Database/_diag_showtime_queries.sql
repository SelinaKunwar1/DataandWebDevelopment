set pages 200
set lines 250
SELECT s.ShowID, m.MovieTitle, t.TheaterName, h.HallName,
       s.ShowDate, s.ShowTime, s.ShowType, s.Language
FROM Show s
JOIN Movie m   ON s.MovieID = m.MovieID
JOIN Hall h    ON s.HallID  = h.HallID
JOIN Theater t ON h.TheaterID = t.TheaterID
ORDER BY s.ShowDate DESC, s.ShowTime;

SELECT MovieID, MovieTitle FROM Movie ORDER BY MovieTitle;
SELECT h.HallID, h.HallName || ' - ' || t.TheaterName AS HallDisplay FROM Hall h JOIN Theater t ON h.TheaterID=t.TheaterID ORDER BY t.TheaterName, h.HallName;
exit;
