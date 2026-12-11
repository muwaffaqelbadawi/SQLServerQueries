

-- Lookup Table



-- IssuePriorities Table

-- /*

CREATE TABLE [dbo].[IssuePriorities] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,


    -- PriorityCode
    PriorityCode NVARCHAR(100) NOT NULL UNIQUE,

    -- PriorityName
    PriorityName NVARCHAR(100) NOT NULL UNIQUE,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */





/*

INSERT INTO dbo.IssuePriorities
(
    PriorityCode,
    PriorityName,
    IsActive,
    SortOrder
)
VALUES
    ('LOW',      'Low',      1, 1),
    ('MEDIUM',   'Medium',   1, 2),
    ('HIGH',     'High',     1, 3),
    ('CRITICAL', 'Critical', 1, 4);

*/


