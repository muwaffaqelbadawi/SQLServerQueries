

-- Lookup Table

-- IssueStatuses Table


-- /*

CREATE TABLE [dbo].[IssueStatuses] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,

    -- IssueCode
    IssueCode NVARCHAR(100) NOT NULL UNIQUE,

    -- IssueName
    IssueName NVARCHAR(100) NOT NULL UNIQUE,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */





/*

INSERT INTO dbo.IssueStatuses
(
    IssueCode,
    IssueName,
    IsActive,
    SortOrder
)
VALUES
    ('OPEN',         'Open',         0, 1),
    ('IN_PROGRESS',  'In Progress',  0, 2),
    ('RESOLVED',     'Resolved',     0, 3),
    ('CLOSED',       'Closed',       0, 4),
    ('REOPENED',     'Reopened',     0, 5),
    ('ON_HOLD',      'On Hold',      0, 6),
    ('CANCELLED',    'Cancelled',    0, 7);

    */




