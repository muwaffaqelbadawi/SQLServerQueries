

-- Lookup Table

-- Project Statuses Table

-- /*

CREATE TABLE [dbo].[ProjectStatuses] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- StatusCode
    StatusCode NVARCHAR(100) NOT NULL,


    -- StatusName
    StatusName NVARCHAR(100) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */


-- Drop this table

-- DROP TABLE ProjectStatusHistory




/*

INSERT INTO dbo.ProjectStatuses
(
    StatusCode,
    StatusName,
    IsActive,
    IsDeleted,
    SortOrder
)
VALUES
    ('PLANNING',     'Planning',      1, 0, 1),
    ('INITIATED',    'Initiated',     1, 0, 2),
    ('IN_PROGRESS',  'In Progress',   1, 0, 3),
    ('ON_HOLD',      'On Hold',       1, 0, 4),
    ('UNDER_REVIEW', 'Under Review',  1, 0, 5),
    ('COMPLETED',    'Completed',     1, 0, 6),
    ('CANCELLED',    'Cancelled',     1, 0, 7),
    ('ARCHIVED',     'Archived',      1, 0, 8);

*/


