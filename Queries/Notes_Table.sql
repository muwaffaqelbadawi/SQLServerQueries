

-- Notes Table

-- /*

CREATE TABLE [dbo].[Notes] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- NoteTitle
    NoteTitle NVARCHAR(200) NULL,

    -- Content
    Content NVARCHAR(MAX) NULL,

    -- GroupId
    GroupId INT NULL,

    -- CreatedById
    CreatedById INT NOT NULL, -- Employee

    -- CreatedAt
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    -- ModifiedById
    ModifiedById INT NULL, -- Employee

    -- ModifiedAt
    ModifiedAt DATETIME2 NULL,

    -- DeletedById
    DeletedById INT NULL, -- Employee

    -- DeletedAt
    DeletedAt DATETIME2 NULL,

    -- IsDeleted
    IsDeleted BIT DEFAULT 0
);

-- */





/*

INSERT INTO dbo.Notes
(
    NoteTitle,
    Content,
    GroupId, -- GroupNotes
    CreatedById, -- Employee
    CreatedAt,
    ModifiedById, -- Employee
    ModifiedAt,
    DeletedById, -- Employee
    DeletedAt,
    IsDeleted
)
VALUES

(
    'Project Kickoff Summary',
    'Initial project kickoff meeting completed successfully. Core requirements, timelines, and responsibilities were discussed with all stakeholders.',
    3, -- Project Notes
    3,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Authentication Module Reminder',
    'JWT token expiration handling still needs additional testing before production deployment.',
    8, -- Technical Notes
    4,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Meeting Action Items',
    '1. Prepare sprint backlog. 2. Review API integration tasks. 3. Finalize dashboard UI mockups.',
    2, -- Meeting Notes
    5,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Database Optimization Observation',
    'Large reporting queries may require additional indexing and pagination optimization.',
    8, -- Technical Notes
    4,
    GETDATE(),
    3,
    GETDATE(),
    NULL,
    NULL,
    0
),
(
    'Client Feedback Notes',
    'Client requested export-to-Excel support and better filtering in analytics reports.',
    9, -- Business Notes
    3,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Risk Follow-up',
    'The dependency on the authentication developer remains a high-priority project risk.',
    6, -- Risk Notes
    5,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Issue Investigation',
    'Login failures appear to be related to invalid token signature validation.',
    5, -- Issue Notes
    6,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
),
(
    'Requirement Clarification',
    'The mobile app must support offline access for cached ticket history.',
    7, -- Requirement Notes
    4,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    0
);

*/





