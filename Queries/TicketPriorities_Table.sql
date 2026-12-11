

-- Lookup Table

-- TicketPriorities

-- How urgent is this ticket?

-- /*

CREATE TABLE [dbo].[TicketPriorities] (

                        -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- PriorityCode
    PriorityCode NVARCHAR(50) NOT NULL UNIQUE,

    -- PriorityName
    PriorityName NVARCHAR(200) NOT NULL,


     -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

-- */







/*

INSERT INTO [dbo].[TicketPriorities]
(
    PriorityCode,
    PriorityName,
    IsActive,
    SortOrder
)
VALUES
('LOW',       'Low',        1, 1),
('MEDIUM',    'Medium',     1, 2),
('HIGH',      'High',       1, 3),
('URGENT',    'Urgent',     1, 4),
('CRITICAL',  'Critical',   1, 5);

*/



-- Drop this table
-- DROP TABLE [dbo].[TicketPriorities]








