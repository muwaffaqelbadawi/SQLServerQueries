

-- LookupTable

-- RiskStatuses


-- /*

CREATE TABLE [dbo].[RiskStatuses] (

                    -- Primary Key --
    Id INT Identity(1,1) PRIMARY KEY,



    -- StatusCode
    StatusCode NVARCHAR(100) NOT NULL,

    -- StatusName
    StatusName NVARCHAR(100) NOT NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */





-- Seed Data

/*

INSERT INTO dbo.RiskStatuses
(
    StatusCode,
    StatusName,
    IsDeleted,
    IsActive,
    SortOrder
)
VALUES
    ('OPEN',        'Open',         0, 1, 1),
    ('MONITORING',  'Monitoring',   0, 1, 2),
    ('MITIGATED',   'Mitigated',    0, 1, 3),
    ('ON_HOLD',     'On Hold',      0, 1, 4),
    ('ACCEPTED',    'Accepted',     0, 1, 5),
    ('CLOSED',      'Closed',       0, 1, 6),
    ('REOPENED',    'Reopened',     0, 1, 7),
    ('CANCELLED',   'Cancelled',    0, 1, 8);

*/


