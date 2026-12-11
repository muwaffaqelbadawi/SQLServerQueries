

-- Risks Table


-- /*

CREATE TABLE [dbo].[Risks] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- ProjectId
    ProjectId INT NOT NULL,

    -- RiskTitle
    RiskTitle NVARCHAR(200) NOT NULL,

    -- RiskDescription
    RiskDescription NVARCHAR(MAX) NULL,

    -- ImpactLevelId
    ImpactLevelId INT NOT NULL,

    -- Probability
    Probability DECIMAL(5,2) NULL,

    -- RiskStatusId
    RiskStatusId INT NOT NULL,
    
    -- CreatedById
    CreatedById INT NOT NULL,
    
    -- CreatedAt
    CreatedAt DATETIME2(7) NOT NULL,
    
    -- MitigationPlan
    MitigationPlan NVARCHAR(MAX),

    -- OwnerId
    OwnerId INT NOT NULL
);

-- */






-- Seed Data

/*

INSERT INTO dbo.Risks
(
    ProjectId,
    RiskTitle,
    RiskDescription,
    ImpactLevelId,
    Probability,
    RiskStatusId,
    MitigationPlan,
    OwnerId
)
VALUES

-- ERP Help Desk System
(
    2,
    'Key developer dependency',
    'The authentication module is heavily dependent on a single developer.',
    4,          -- Critical
    85.00,
    1,          -- Open
    'Document critical modules and conduct knowledge transfer sessions.',
    1
),
(
    2,
    'High ticket load after launch',
    'Support requests may exceed operational handling capacity after deployment.',
    3,          -- High
    70.00,
    2,          -- Monitoring
    'Prepare additional support staff and monitoring dashboards.',
    2
),

-- HR Portal
(
    3,
    'Delayed approval workflow integration',
    'Integration with HR approval APIs may take longer than expected.',
    2,          -- Medium
    45.00,
    1,          -- Open
    'Coordinate early testing sessions with HR integration team.',
    3
),

-- Inventory Management System
(
    4,
    'Database performance degradation',
    'Large inventory operations may negatively affect SQL performance.',
    3,          -- High
    65.00,
    2,          -- Monitoring
    'Optimize indexes and review heavy reporting queries.',
    2
),

-- Mobile App
(
    5,
    'Push notification delivery failure',
    'Third-party push notification services may become unavailable.',
    2,          -- Medium
    40.00,
    3,          -- Mitigated
    'Implement retry logic and fallback notification providers.',
    4
),

-- BI Dashboard
(
    6,
    'Inaccurate analytics reporting',
    'Incorrect aggregation logic may generate misleading KPIs.',
    4,          -- Critical
    60.00,
    1,          -- Open
    'Add query validation and automated reporting tests.',
    1
),
(
    6,
    'Large report export timeout',
    'Exporting large datasets may exceed API timeout limits.',
    2,          -- Medium
    35.00,
    2,          -- Monitoring
    'Implement background processing and export queue system.',
    3
);

*/





