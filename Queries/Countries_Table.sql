

-- Lookup Table

-- Countries Table



/*

CREATE TABLE [dbo].[Countries] (

                    -- Primary Key --[dbo].[Countries][dbo].[Countries]
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- CountryCode
    CountryCode CHAR(20) NOT NULL UNIQUE, -- ISO Alpha-2

    -- CountryName
    CountryName NVARCHAR(100) NOT NULL,

    -- NationalityName
    NationalityName NVARCHAR(100) NOT NULL,

    -- SortOrder
    SortOrder INT NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,
);

*/






-- /*

INSERT INTO [dbo].[Countries]
(
    CountryCode,
    CountryName,
    SortOrder
)
VALUES
('AF', 'Afghanistan', 1),
('AL', 'Albania', 2),
('DZ', 'Algeria', 3),
('AR', 'Argentina', 4),
('AU', 'Australia', 5),
('AT', 'Austria', 6),
('BH', 'Bahrain', 7),
('BD', 'Bangladesh', 8),
('BE', 'Belgium', 9),
('BR', 'Brazil', 10),
('CA', 'Canada', 11),
('CN', 'China', 12),
('DK', 'Denmark', 13),
('EG', 'Egypt', 14),
('FI', 'Finland', 15),
('FR', 'France', 16),
('DE', 'Germany', 17),
('GR', 'Greece', 18),
('IN', 'India', 19),
('ID', 'Indonesia', 20),
('IQ', 'Iraq', 21),
('IE', 'Ireland', 22),
('IT', 'Italy', 23),
('JP', 'Japan', 24),
('JO', 'Jordan', 25),
('KW', 'Kuwait', 26),
('LB', 'Lebanon', 27),
('MY', 'Malaysia', 28),
('MX', 'Mexico', 29),
('MA', 'Morocco', 30),
('NL', 'Netherlands', 31),
('NZ', 'New Zealand', 32),
('NG', 'Nigeria', 33),
('NO', 'Norway', 34),
('OM', 'Oman', 35),
('PK', 'Pakistan', 36),
('PH', 'Philippines', 37),
('QA', 'Qatar', 38),
('RU', 'Russia', 39),
('SA', 'Saudi Arabia', 40),
('SG', 'Singapore', 41),
('ZA', 'South Africa', 42),
('KR', 'South Korea', 43),
('ES', 'Spain', 44),
('SE', 'Sweden', 45),
('CH', 'Switzerland', 46),
('SY', 'Syria', 47),
('TH', 'Thailand', 48),
('TR', 'Turkey', 49),
('AE', 'United Arab Emirates', 50),
('GB', 'United Kingdom', 51),
('US', 'United States', 52),
('YE', 'Yemen', 53);

-- */
