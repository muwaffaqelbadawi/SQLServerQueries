

-- UserLogins Table



-- /*

CREATE TABLE [dbo].[UserLogins] (

                    -- Primary key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),

    LoginProvider NVARCHAR(256) NULL,

    ProviderKey NVARCHAR(256) NULL,

    ProviderDisplayName NVARCHAR(256) NULL,

    UserId UNIQUEIDENTIFIER NOT NULL

)