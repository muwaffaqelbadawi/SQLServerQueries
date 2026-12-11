

-- Issues Table



-- /*

CREATE TABLE [dbo].[Issues] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- ProjectId
    ProjectId INT NOT NULL,

    -- IssueTitle
    IssueTitle NVARCHAR(200) NULL,

    -- IssueDescription
    IssueDescription NVARCHAR(MAX) NULL,

    -- TypeId
    TypeId INT NULL,

    -- StatusId
    StatusId INT NOT NULL,

    -- PeriorityId
    PeriorityId INT NULL,

    -- Content
    Content NVARCHAR(MAX) NULL,

    -- CreatedById
    CreatedById UNIQUEIDENTIFIER NOT NULL,

    -- CreatedAt
    CreatedAt DATETIME2 NOT NULL
);

-- */




-- Insert some issues

INSERT INTO dbo.Issues
(
    ProjectId,
    IssueTitle,
    IssueDescription,
    TypeId,
    StatusId,
    PeriorityId,
    Content,
    CreatedById, -- Employee
    CreatedAt,
    ModifiedById,
    ModifiedAt,
    DeletedById,
    DeletedAt,
    IsDeleted
)
VALUES
(
    1,
    'Login API returns 500 error',
    'Users are unable to log into the system.',
    1, -- Bug
    1, -- Open
    4, -- Critical
    'Internal server exception occurs when validating JWT token.',
    1,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    1,
    'Dashboard loading slowly',
    'Project dashboard takes more than 10 seconds to load.',
    2, -- Performance
    2, -- In Progress
    3, -- High
    'Possible issue with unoptimized SQL joins and missing indexes.',
    2,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    2,
    'Add export to Excel feature',
    'Managers requested exporting reports to Excel format.',
    3, -- Feature Request
    1, -- Open
    2, -- Medium
    'Export should support filters and date ranges.',
    3,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    2,
    'Meeting notification not sent',
    'Participants are not receiving meeting reminder notifications.',
    1, -- Bug
    3, -- Resolved
    3, -- High
    'SMTP configuration issue identified and fixed.',
    1,
    GETDATE(),
    2,
    GETDATE(),
    NULL,
    NULL,
    0
),
(
    3,
    'Dark mode UI enhancement',
    'Improve dark mode readability and contrast.',
    4, -- Enhancement
    1, -- Open
    1, -- Low
    'Some text colors are difficult to read in low-light environments.',
    4,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
);



