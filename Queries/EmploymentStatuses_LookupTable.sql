

-- EmploymentStatuses table

-- Look up table


-- /*

CREATE TABLE [dbo].[EmploymentStatuses] (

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

INSERT INTO dbo.EmploymentStatuses
(
    StatusCode,
    StatusName,
    IsActive,
    SortOrder
)
VALUES
    ('ACTIVE',        'Active',         1, 1),
    ('ON_LEAVE',      'On Leave',       1, 2),
    ('SUSPENDED',     'Suspended',      1, 3),
    ('RESIGNED',      'Resigned',       1, 4),
    ('RETIRED',       'Retired',        1, 5),
    ('TERMINATED',    'Terminated',     1, 6),
    ('CONTRACTOR',    'Contractor',     1, 7),
    ('INACTIVE',      'Inactive',       1, 8),
    ('ARCHIVED',      'Archived',       1, 9);

*/





