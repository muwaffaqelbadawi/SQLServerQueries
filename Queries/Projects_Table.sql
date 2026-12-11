

-- Projects Table

-- /*

CREATE TABLE [dbo].[Projects] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- ProjectName
    ProjectName NVARCHAR(200) NULL,

    -- StatusId
    StatusId INT NOT NULL,

    -- CreatedById
    CreatedById INT NOT NULL,

    -- CreatedAt
    CreatedAt DATETIME2 NOT NULL,

    -- ModifiededById
    ModifiededById INT NULL,

    -- ModifiededAt
    ModifiededAt DATETIME2 NULL,

     -- DeletedById
    DeletedById INT NULL,

    -- DeletedAt
    DeletedAt DATETIME2 NULL,

    -- StartDate
    StartDate DATETIME2 NOT NULL,

    -- EndDate
    EndDate DATETIME2 NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */


/*

ALTER TABLE dbo.Projects
ADD CONSTRAINT DF_Projects_Name
DEFAULT ('New Project') FOR ProjectName;

*/



/*

INSERT INTO dbo.Projects
(
    ProjectName,
    StatusId,
    CreatedById, -- Employee
    CreatedAt,
    ModifiedById,
    ModifiedAt,
    DeletedById,
    DeletedAt,
    StartDate,
    EndDate,
    IsDeleted,
    IsActive,
    SortOrder
)
VALUES
(
    'ERP Help Desk System',
    3, -- In Progress
    3, 
    GETDATE(), -- UTC.Now
    NULL,
    NULL,
    NULL,
    NULL,
    '2026-01-10',
    '2026-08-30',
    0,
    1,
    1
),
(
    'Human Resources Portal',
    2, -- Initiated
    4,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    '2026-02-01',
    '2026-10-15',
    0,
    1,
    2
),
(
    'Inventory Management System',
    1, -- Planning
    5,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    '2026-03-05',
    '2026-12-20',
    0,
    1,
    3
),
(
    'Customer Support Mobile App',
    5, -- Under Review
    6,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    '2026-01-20',
    '2026-07-10',
    0,
    1,
    4
),
(
    'Business Intelligence Dashboard',
    4, -- On Hold
    7,
    GETDATE(),
    NULL,
    NULL,
    NULL,
    NULL,
    '2026-04-01',
    '2026-11-30',
    0,
    1,
    5
);

*/




