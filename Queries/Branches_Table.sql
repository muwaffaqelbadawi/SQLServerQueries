

-- Branches table

-- Lookup table

-- /*

CREATE TABLE [dbo].[Branches] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,
    


    -- BranchCode
    BranchCode NVARCHAR(20) NOT NULL UNIQUE,

    -- BranchName
    BranchName NVARCHAR(150) NOT NULL,

    -- City
    City NVARCHAR(100) NOT NULL,

    -- Country
    Country NVARCHAR(100) NOT NULL,

    -- Address
    Address NVARCHAR(250) NULL,

    -- Phone
    Phone NVARCHAR(30) NULL,

    -- Email
    Email NVARCHAR(150) NULL,

    -- IsHeadOffice
    IsHeadOffice BIT NOT NULL DEFAULT 0,

    -- SortOrder
    SortOrder INT NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1
);

-- */





/*

ALTER TABLE [dbo].[Branches]
ADD 

    BranchCode NVARCHAR(20) NOT NULL UNIQUE,
    City NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NOT NULL,
    Address NVARCHAR(250) NULL,
    Phone NVARCHAR(30) NULL,
    Email NVARCHAR(150) NULL,
    IsHeadOffice BIT NOT NULL DEFAULT 0,
    SortOrder INT NOT NULL

*/





-- /*

INSERT INTO [dbo].[Branches]
(
    BranchCode,
    BranchName,
    City,
    Country,
    IsHeadOffice,
    SortOrder
)
VALUES
('MED-HQ', 'Madinah Main Branch', 'Al-Madinah Al-Munawwarah', 'Saudi Arabia', 1, 1),
('RUH', 'Riyadh Branch', 'Riyadh', 'Saudi Arabia', 0, 2),
('JED', 'Jeddah Branch', 'Jeddah', 'Saudi Arabia', 0, 3),
('DAM', 'Dammam Branch', 'Dammam', 'Saudi Arabia', 0, 4),
('MKK', 'Makkah Branch', 'Makkah', 'Saudi Arabia', 0, 5),
('TAB', 'Tabuk Branch', 'Tabuk', 'Saudi Arabia', 0, 6),
('ABH', 'Abha Branch', 'Abha', 'Saudi Arabia', 0, 7),
('QSM', 'Qassim Branch', 'Buraydah', 'Saudi Arabia', 0, 8),
('JZN', 'Jazan Branch', 'Jazan', 'Saudi Arabia', 0, 9),
('HOF', 'Al Ahsa Branch', 'Al Hofuf', 'Saudi Arabia', 0, 10);

-- */






