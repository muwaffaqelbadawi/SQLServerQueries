

-- SLA: Service Level Agreement

-- Ticket SLA time


CREATE TABLE [dbo].[TicketSLA] (

                    -- Primary Key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),






    -- TicketId (Ticket)
    TicketId UNIQUEIDENTIFIER NOT NULL,


    -- SLAId (SLA)
    SLAId UNIQUEIDENTIFIER NOT NULL,


    -- DueDate (Determined by the user)
    DueDate DATE NULL,


    -- IsBreached
    IsBreached BIT NOT NULL DEFAULT 0, -- default 0





                    -- This table Foreign Keys References --

    -- TicketId (Ticket)
    CONSTRAINT FK_Tickets_TicketId_TicketCategories
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id),

    -- SLAId (SLA)
    CONSTRAINT FK_Tickets_SLAId_TicketCategories
    FOREIGN KEY (SLAId)
    REFERENCES [dbo].[SLA](Id),
);




-- Drop this table
-- DROP TABLE [dbo].[TicketSLA]
