

-- Lookup Table

-- TaskStatuses table

-- /*

CREATE TABLE [dbo].[TaskStatuses] (

                    -- Primary Key --
    Id INT Identity(1,1) PRIMARY KEY,



    -- StatusCode
    StatusCode NVARCHAR(100) NOT NULL,

    -- StatusName
    StatusName NVARCHAR(100) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */





/*

INSERT INTO dbo.TaskStatuses
(
    StatusCode,
    StatusName,
    IsActive,
    SortOrder
)
VALUES
    ('TODO',         'To Do',          1, 1),
    ('IN_PROGRESS',  'In Progress',    1, 2),
    ('IN_REVIEW',    'In Review',      1, 3),
    ('BLOCKED',      'Blocked',        1, 4),
    ('ON_HOLD',      'On Hold',        1, 5),
    ('COMPLETED',    'Completed',      1, 6),
    ('CANCELLED',    'Cancelled',      1, 7);

*/





