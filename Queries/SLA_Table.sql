

-- SLA: Service Level Agreement
-- SLA table


CREATE TABLE [dbo].[SLA] (

                    -- Primary Key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),




    -- ResponseTime
    ResponseTime DATETIME2(3) NOT NULL,


    -- ResolutionTime
    ResolutionTime DATETIME2(3) NOT NULL
);



-- Drop this table
-- DROP TABLE [dbo].[SLA]



