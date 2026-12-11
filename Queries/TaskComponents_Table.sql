

-- TaskComponents Table

CREATE TABLE [dbo].[TaskComponents] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- TaskId
    TaskId INT NOT NULL,

    -- Content
    Content NVARCHAR(MAX) NULL,

    -- CreatedById
    CreatedById UNIQUEIDENTIFIER NOT NULL,

    -- CreatedAt
    CreatedAt DATETIME2 NOT NULL,
);