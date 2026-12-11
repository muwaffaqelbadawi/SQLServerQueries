


DECLARE @SaudiArabiaId INT;

SELECT @SaudiArabiaId = Id
FROM Countries
WHERE CountryCode = 'SA';

INSERT INTO [dbo].[Cities]
(
    CityCode,
    CityName,
    CountryId,
    SortOrder
)
VALUES
('MED', 'Al-Madinah Al-Munawwarah', @SaudiArabiaId, 1),
('RUH', 'Riyadh', @SaudiArabiaId, 2),
('JED', 'Jeddah', @SaudiArabiaId, 3),
('MKK', 'Makkah', @SaudiArabiaId, 4),
('DAM', 'Dammam', @SaudiArabiaId, 5),
('KBR', 'Khobar', @SaudiArabiaId, 6),
('DHR', 'Dhahran', @SaudiArabiaId, 7),
('TIF', 'Taif', @SaudiArabiaId, 8),
('TAB', 'Tabuk', @SaudiArabiaId, 9),
('ABH', 'Abha', @SaudiArabiaId, 10),
('BUR', 'Buraydah', @SaudiArabiaId, 11),
('HOF', 'Al Hofuf', @SaudiArabiaId, 12),
('JZN', 'Jazan', @SaudiArabiaId, 13),
('NJN', 'Najran', @SaudiArabiaId, 14),
('HIL', 'Hail', @SaudiArabiaId, 15),
('YAN', 'Yanbu', @SaudiArabiaId, 16);







