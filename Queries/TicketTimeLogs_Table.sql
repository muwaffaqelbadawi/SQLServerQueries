
-- TicketTimeLogs table

-- Transaction / audit table




CREATE TABLE [dbo].[TicketTimeLogs] (

                    -- Primary key --
    Id UNIQUEIDENTIFIER PRIMARY KEY NOT NULL DEFAULT NEWSEQUENTIALID(),




    -- UserId (User)
    UserId UNIQUEIDENTIFIER NOT NULL,

    -- TicketId (Ticket)
    TicketId UNIQUEIDENTIFIER NOT NULL,

    -- TimeSpent
    TimeSpent TimeStamp NOT NULL,

    -- WorkDescription
    WorkDescription NVARCHAR(MAX) NULL,





                    -- This table Foreign Keys References --

    -- UserId (user)
    CONSTRAINT FK_Tickets_UserId_Users 
    FOREIGN KEY (UserId)
    REFERENCES [dbo].[Users](Id),

    -- TicketId (Ticket)
    CONSTRAINT FK_Tickets_TicketId_Tickets
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id),
);


-- Drop this table
-- DROP TABLE [dbo].[TicketTimeLogs]




