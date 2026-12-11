

-- UserStatuses table

-- Lookup table

-- /*

CREATE TABLE [dbo].[UserStatuses] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- StatusCode
    StatusCode NVARCHAR(50) NOT NULL,
    
    -- StatusName
    StatusName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */








/*

INSERT INTO dbo.UserStatuses
(
    StatusCode,
    StatusName,
    IsActive,
    SortOrder
)
VALUES
-- Core account lifecycle statuses
('ACTIVE',             N'Active',                 1, 1),
('INACTIVE',           N'Inactive',               1, 2),
('LOCKED',             N'Locked',                 1, 3),
('SUSPENDED',          N'Suspended',              1, 4),
('PENDING_APPROVAL',   N'Pending Approval',       1, 5),

-- Authentication / access related
('PASSWORD_EXPIRED',   N'Password Expired',       1, 6),
('MFA_REQUIRED',       N'MFA Required',           1, 7),

-- Employment / organizational states
('ON_LEAVE',           N'On Leave',               1, 8),
('TERMINATED',         N'Terminated',             1, 9),
('RETIRED',            N'Retired',                1, 10),

-- Technical / integration states
('SYSTEM_ACCOUNT',     N'System Account',         1, 11),
('API_ACCOUNT',        N'API Account',            1, 12),

-- Legacy / disabled statuses
('ARCHIVED',           N'Archived',               0, 13),
('DEPRECATED',         N'Deprecated',             0, 14);

*/








