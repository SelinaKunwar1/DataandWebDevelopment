CONNECT selina/selina@192.168.1.71:1521/orclpdb

-- Verify Pricing is empty before inserting
SELECT COUNT(*) AS pricing_count FROM Pricing;

-- Insert Pricing rows (independent table, no FK dependencies)
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (pricing_seq.NEXTVAL, 0, 0, 12.50);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (pricing_seq.NEXTVAL, 1, 0, 16.00);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (pricing_seq.NEXTVAL, 0, 1, 18.50);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (pricing_seq.NEXTVAL, 1, 1, 22.00);
INSERT INTO Pricing (PriceID, IsHoliday, IsRelease, BasePrice)
VALUES (pricing_seq.NEXTVAL, 0, 0, 20.00);

-- Show what IDs were assigned
SELECT PriceID, IsHoliday, IsRelease, BasePrice FROM Pricing ORDER BY PriceID;

EXIT;
