

-- TaskPriorities table

-- Look up table


-- /*

CREATE TABLE [dbo].[TaskPriorities] (

                    -- Primary Key --
    Id INT Identity(1,1) PRIMARY KEY,



    -- PriorityCode
    PriorityCode NVARCHAR(100) NOT NULL,

    -- PriorityName
    PriorityName NVARCHAR(100) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */



/*

INSERT INTO dbo.TaskPriorities
(
    PriorityCode,
    PriorityName,
    IsActive,
    SortOrder
)
VALUES
    ('LOW',       'Low',        1, 1),
    ('MEDIUM',    'Medium',     1, 2),
    ('HIGH',      'High',       1, 3),
    ('URGENT',    'Urgent',     1, 4),
    ('CRITICAL',  'Critical',   1, 5);

*/


