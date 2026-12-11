

-- Lookup Table

-- Cities Table



/*

CREATE TABLE [dbo].[Cities] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    
    -- CityCode
    CityCode NVARCHAR(20) NOT NULL UNIQUE,

    -- CityName
    CityName NVARCHAR(100) NOT NULL,

    -- CountryId
    CountryId INT NOT NULL,

    -- SortOrder
    SortOrder INT NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,




                    -- This table foreign keys
    CONSTRAINT FK_Cities_CountryId_Countries
    FOREIGN KEY (CountryId)
    REFERENCES [dbo].[Countries](Id)
);

*/






/*

ALTER TABLE [dbo].[Cities]
ADD

-- CityCode NVARCHAR(20) NOT NULL UNIQUE

CONSTRAINT UQ_Cities_CountryId_CityName
UNIQUE (CountryId, CityName)

*/

