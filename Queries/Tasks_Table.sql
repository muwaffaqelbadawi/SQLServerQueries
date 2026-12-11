

-- Tasks Table



-- /*


CREATE TABLE [dbo].[Tasks] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- ProjectId
    ProjectId INT NOT NULL,

    -- TaskTitle
    TaskTitle NVARCHAR(100) NULL,

    -- TaskDescription
    TaskDescription NVARCHAR(MAX) NULL,

    -- StatusId
    StatusId INT NULL,

    -- PriorityId
    PriorityId INT NOT NULL,

    -- StartDate
    StartDate DATE NOT NULL,

    -- DueDate
    DueDate DATE NULL,

    -- CreatedById
    CreatedById INT NOT NULL, -- Employee

    -- CreatedAt
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    -- AssignedToId
    AssignedToId INT NOT NULL, -- Employee

    -- AssignedAt
    AssignedAt DATETIME2 NOT NULL,

    -- ModifiedById
    ModifiedById INT NULL, -- Employee

    -- ModifiedAt
    ModifiedAt DATETIME2 NOT NULL,

    -- IsDone
    IsDone BIT NOT NULL DEFAULT 0,

    -- DoneAt
    DoneAt DATETIME2 NULL,

    -- DeletedById
    DeletedById INT NULL, -- Employee

    -- DeletedAt
    DeletedAt DATETIME2 NOT NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0
);

-- */







/*

INSERT INTO dbo.Tasks
(
    ProjectId,
    TaskTitle,
    TaskDescription,
    StatusId,
    PriorityId,
    StartDate,
    DueDate,
    CreatedById, -- Employee
    CreatedAt,
    AssignedToId, -- Employee
    AssignedAt,
    ModifiedById, -- Employee
    ModifiedAt,
    IsDone,
    DoneAt,
    DeletedById, -- Employee
    DeletedAt,
    IsDeleted
)
VALUES

-- ERP Help Desk System
(
    2,
    'Implement JWT Authentication',
    'Develop secure JWT authentication and authorization module.',
    2, -- In Progress
    5, -- Critical
    '2026-05-01',
    '2026-05-20',
    3,
    GETDATE(),
    4,
    GETDATE(),
    NULL,
    NULL,
    0,
    NULL,
    NULL,
    NULL,
    0
),

(
    3,
    'Design Ticket Dashboard',
    'Create dashboard UI and backend statistics endpoints.',
    1, -- To Do
    3, -- High
    '2026-05-05',
    '2026-05-25',
    4,
    GETDATE(),
    5,
    GETDATE(),
    NULL,
    NULL,
    0,
    NULL,
    NULL,
    NULL,
    0
),

-- HR Portal
(
    4,
    'Develop Leave Request API',
    'Build APIs for employee leave request submission.',
    2,
    4, -- Urgent
    '2026-05-03',
    '2026-05-18',
    5,
    GETDATE(),
    6,
    GETDATE(),
    NULL,
    NULL,
    0,
    NULL,
    NULL,
    NULL,
    0
),

-- Inventory Management
(
    5,
    'Optimize Inventory Queries',
    'Improve SQL query performance for inventory reports.',
    3, -- In Review
    3,
    '2026-04-28',
    '2026-05-15',
    6,
    GETDATE(),
    7,
    GETDATE(),
    3,
    GETDATE(),
    0,
    NULL,
    NULL,
    NULL,
    0
),

-- Mobile App
(
    6,
    'Integrate Push Notifications',
    'Connect Firebase push notification services.',
    6, -- Completed
    2,
    '2026-04-15',
    '2026-05-01',
    7,
    GETDATE(),
    4,
    GETDATE(),
    5,
    GETDATE(),
    1,
    GETDATE(),
    NULL,
    NULL,
    0
),

-- BI Dashboard
(
    2,
    'Build Analytics Export Feature',
    'Allow exporting dashboard reports to Excel and PDF.',
    4, -- Blocked
    4,
    '2026-05-02',
    '2026-05-22',
    7,
    GETDATE(),
    3,
    GETDATE(),
    NULL,
    NULL,
    0,
    NULL,
    NULL,
    NULL,
    0
);

*/





