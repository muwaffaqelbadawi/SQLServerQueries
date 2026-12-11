

-- Notes Table

-- /*

CREATE TABLE [dbo].[RiskMitigationActions] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- RiskId
    RiskId INT NOT NULL,

    -- MitigationAction
    MitigationAction NVARCHAR(200),

    -- AssignedTo
    AssignedTo UNIQUEIDENTIFIER NOT NULL,

    -- DueDate
    DueDate Date NULL,

    -- Status

);

-- */






/*

INSERT INTO dbo.RiskMitigationActions
(
    RiskId,
    ActionTitle,
    AssignedToId,
    AssignedAt,
    DueDate,
    CreatedById,
    CreatedAt,
    DeletedById,
    DeletedAt,
    IsDeleted,
    IsActive,
    SortOrder
)
VALUES
(
    2,
    'Document authentication module architecture',
    3,
    GETDATE(),
    '2026-06-01',
    3,
    GETDATE(),
    NULL,
    NULL,
    0,
    1,
    1
),
(
    2,
    'Prepare backup developer onboarding guide',
    4,
    GETDATE(),
    '2026-06-05',
    4,
    GETDATE(),
    NULL,
    NULL,
    0,
    1,
    2
),
(
    3,
    'Optimize dashboard SQL queries',
    5,
    GETDATE(),
    '2026-05-28',
    5,
    GETDATE(),
    NULL,
    NULL,
    0,
    1,
    1
),
(
    4,
    'Implement API fallback retry mechanism',
    6,
    GETDATE(),
    '2026-06-10',
    6,
    GETDATE(),
    NULL,
    NULL,
    0,
    1,
    1
),
(
    5,
    'Review SMTP configuration and monitoring',
    7,
    GETDATE(),
    '2026-05-25',
    4,
    GETDATE(),
    NULL,
    NULL,
    0,
    1,
    1
);

*/




