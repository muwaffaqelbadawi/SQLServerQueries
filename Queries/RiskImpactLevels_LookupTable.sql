

-- Lookup Table

-- RiskImpactLevels Table



-- /*

CREATE TABLE [dbo].[RiskImpactLevels] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,

    -- ImpactLevelCode
    ImpactLevelCode NVARCHAR(200) NOT NULL UNIQUE, -- (Low, Medium, High, Critical)

    -- ImpactLevelName
    ImpactLevelName NVARCHAR(200) NOT NULL UNIQUE, -- (Low, Medium, High, Critical)

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */




/*

INSERT INTO dbo.RiskImpactLevels
(
    ImpactLevelCode,
    ImpactLevelName,
    IsActive,
    SortOrder
)
VALUES
    ('Low', 'Low', 1, 1),
    ('Medium', 'Medium', 1, 2),
    ('High', 'High', 1, 3),
    ('Critical', 'Critical', 1, 4);

*/

