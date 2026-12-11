

-- TicketStatuses table

-- Lookup table



/*

CREATE TABLE [dbo].[TicketStatuses] (

                    -- Peimary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,




    -- StatusCode
    StatusCode NVARCHAR(50) NOT NULL UNIQUE,

    -- StatusName
    StatusName NVARCHAR(200) NOT NULL,

    -- IsFinal (final stage)
    IsFinal BIT NOT NULL DEFAULT 0,

    -- IsLocked (cannot be opened again)
    IsLocked BIT NOT NULL DEFAULT 0,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

*/





 /*
 
 ALTER TABLE [dbo].[TicketStatuses]
 ADD
    IsFinal BIT NOT NULL DEFAULT 0,
    IsLocked BIT NOT NULL DEFAULT 0

*/






-- /*

INSERT INTO [dbo].[TicketStatuses]
(
    StatusCode,
    StatusName,
    IsFinal,
    IsLocked,
    IsActive,
    SortOrder
)
VALUES
('OPEN',        'Open',              0, 0, 1, 1),
('ASSIGNED',    'Assigned',          0, 0, 1, 2),
('IN_PROGRESS', 'In Progress',       0, 0, 1, 3),
('PENDING',     'Pending Response',  0, 0, 1, 4),
('RESOLVED',    'Resolved',          1, 0, 1, 5),
('CLOSED',      'Closed',            1, 1, 1, 6),
('CANCELLED',   'Cancelled',         1, 1, 1, 7);

 -- */




 -- Drop this table
 -- DROP TABLE [dbo].[TicketStatuses]






