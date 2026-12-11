

-- Religions table

-- Lookup table

/*

CREATE TABLE [dbo].[Religions] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- ReligionsCode
    ReligionsCode NVARCHAR(50) NOT NULL,

    -- ReligionsName
    ReligionsName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL

);

*/




INSERT INTO [dbo].[Religions]
(
    ReligionsCode,
    ReligionsName,
    IsActive,
    SortOrder
)
VALUES
('ISL', 'Islam',        1, 1),
('CHR', 'Christianity', 1, 2);



