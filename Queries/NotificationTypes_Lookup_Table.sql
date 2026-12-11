

-- Lookup Table

-- NotificationTypes Table



-- /*

CREATE TABLE [dbo].[NotificationTypes] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    
    -- NotificationCode
    NotificationCode NVARCHAR(50) NOT NULL UNIQUE,

    -- NotificationName
    NotificationName NVARCHAR(100) NOT NULL UNIQUE,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,
);

-- */







/*

INSERT INTO dbo.NotificationTypes
(
    NotificationCode,
    NotificationName,
    IsActive,
    SortOrder
)
VALUES
    ('INFO',        'Information',     1, 1),
    ('SUCCESS',     'Success',         1, 2),
    ('WARNING',     'Warning',         1, 3),
    ('IMPORTANT',   'Important',       1, 4),
    ('ERROR',       'Error',           1, 5),
    ('REMINDER',    'Reminder',        1, 6),
    ('ASSIGNMENT',  'Assignment',      1, 7),
    ('APPROVAL',    'Approval',        1, 8),
    ('MEETING',     'Meeting',         1, 9),
    ('DEADLINE',    'Deadline Alert',  1, 10),
    ('SYSTEM',      'System Message',  1, 11);

*/



