

-- Lookup Table

-- TicketActionTypes Table





-- /*

CREATE TABLE [dbo].[TicketActionTypes] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- ActionCode
    ActionCode NVARCHAR(50) NOT NULL UNIQUE,

    -- ActionName
    ActionName NVARCHAR(200) NOT NULL UNIQUE,

     -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL,


    CONSTRAINT CK_TicketActionTypes_ActionCode_NotEmpty
    CHECK (LEN(LTRIM(RTRIM(ActionCode))) > 0),

    CONSTRAINT CK_TicketActionTypes_ActionName_NotEmpty
    CHECK (LEN(LTRIM(RTRIM(ActionName))) > 0)
)

-- */







/*

INSERT INTO [dbo].[TicketActionTypes]
(
    ActionCode,
    ActionName,
    IsActive,
    SortOrder
)
VALUES
('CREATED',   'Created',   1, 1),
('ASSIGNED',  'Assigned',  1, 2),
('REASSIGNED','Reassigned',1, 3),
('RECEIVED',  'Received',  1, 4),
('UPDATED',   'Updated',   1, 5),
('ESCALATED', 'Escalated', 1, 6),
('RESOLVED',  'Resolved',  1, 7),
('CLOSED',    'Closed',    1, 8),
('REOPENED',  'Reopened',  1, 9),
('COMMENTED', 'Commented', 1,10),
('ATTACHED',  'Attachment Added', 1,11);

-- */




