

-- Lookup Table

-- IssueTypes Table


-- /*

CREATE TABLE [dbo].[IssueTypes] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,

    -- TypeCode
    TypeCode NVARCHAR(100) NOT NULL UNIQUE,

    -- TypeName
    TypeName NVARCHAR(100) NOT NULL UNIQUE,

    -- IsDeleted
    IsDeleted BIT NOT NULL,

    -- SortOrder
    SortOrder INT DEFAULT 0
);

-- */





/*

INSERT INTO dbo.IssueTypes
(
    TypeCode,
    TypeName,
    IsDeleted,
    SortOrder
)
VALUES
    ('BUG',              'Bug',               0, 1),
    ('FEATURE',          'Feature Request',   0, 2),
    ('ENHANCEMENT',      'Enhancement',       0, 3),
    ('PERFORMANCE',      'Performance Issue', 0, 4),
    ('SECURITY',         'Security Issue',    0, 5),
    ('UI_UX',            'UI/UX Issue',       0, 6),
    ('DOCUMENTATION',    'Documentation',     0, 7),
    ('TASK',             'Task',              0, 8),
    ('TECHNICAL_DEBT',   'Technical Debt',    0, 9);

/*


