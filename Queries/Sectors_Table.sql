

-- Sectors table

-- Lookup table


/*

CREATE TABLE [dbo].[Sectors] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- SectorCode
    SectorCode NVARCHAR(50) NOT NULL,

    -- SectorName
    SectorName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

*/




-- /*

INSERT INTO [dbo].[Sectors]
(
    SectorCode,
    SectorName,
    IsActive,
    SortOrder
)
VALUES
('TECH', 'Technology', 1, 1),
('OPS', 'Operations', 1, 2),
('FIN', 'Finance', 1, 3),
('HR', 'Human Resources', 1, 4),
('ADM', 'Administration', 1, 5);

-- */


