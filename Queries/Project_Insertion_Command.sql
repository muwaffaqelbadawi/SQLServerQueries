

-- Project Insertion Command



INSERT INTO dbo.Projects
(
    ProjectName,
    ProjectStatusHistoryId,
    StartDate,
    EndDate,
    CreatedById,
    CreatedAt
)
VALUES
-- Active project
(
    'ERP Help Desk System',
    1, -- e.g. Active
    '2026-01-01',
    NULL,
    1,
    SYSUTCDATETIME()
),

-- Completed project
(
    'HR Recruitment Automation',
    2, -- e.g. Completed
    '2025-06-01',
    '2025-12-15',
    1,
    SYSUTCDATETIME()
),

-- In-progress project
(
    'Internal Reporting Dashboard',
    1,
    '2026-02-10',
    NULL,
    2,
    SYSUTCDATETIME()
),

-- Planned project
(
    'Mobile App Integration',
    3, -- e.g. Planned
    '2026-06-01',
    NULL,
    3,
    SYSUTCDATETIME()
),

-- On-hold project
(
    'Legacy System Migration',
    4, -- e.g. On Hold
    '2025-09-01',
    NULL,
    2,
    SYSUTCDATETIME()
);





