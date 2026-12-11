

-- Lookup Table

-- RootHistoryActionTypes Table

-- /*

CREATE TABLE [dbo].[RootHistoryActionTypes] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- ActionCode
    ActionCode NVARCHAR(100) NOT NULL UNIQUE,

    -- ActionName
    ActionName NVARCHAR(100) NOT NULL UNIQUE,

     -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL,
   
)

-- */






/*

INSERT INTO [dbo].[RootHistoryActionTypes]
(
    ActionCode,
    ActionName,
    IsActive,
    SortOrder
)
VALUES
-- Core DB operations
('INSERT',     'Insert',     1, 1),
('UPDATE',     'Update',     1, 2),
('DELETE',     'Delete',     1, 3),
('SOFT_DELETE','Soft Delete',1, 4),
('RESTORE',    'Restore',    1, 5),

-- Authentication / session events
('LOGIN',      'Login',      1, 10),
('LOGOUT',     'Logout',     1, 11),
('LOGIN_FAIL', 'Failed Login',1, 12),

-- Security / access changes
('ACCESS_GRANTED', 'Access Granted', 1, 20),
('ACCESS_REVOKED', 'Access Revoked', 1, 21),
('ROLE_ASSIGNED',  'Role Assigned',  1, 22),
('ROLE_REMOVED',   'Role Removed',   1, 23),

-- System / admin actions
('CONFIG_CHANGED', 'Configuration Changed', 1, 30),
('SETTINGS_UPDATED','Settings Updated',     1, 31),

-- Data corrections
('BULK_UPDATE', 'Bulk Update', 1, 40),
('IMPORT',      'Data Import', 1, 41),
('EXPORT',      'Data Export', 1, 42),

-- Optional future-proofing
('SYSTEM_EVENT', 'System Event', 1, 50),
('API_CALL',     'API Call',     1, 51);

*/








-- Drop this table
-- DROP TABLE [dbo].[RootHistoryActionTypes]


