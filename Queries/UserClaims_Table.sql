

-- UserClaims Table

-- /*

CREATE TABLE [Auth].[UserClaims] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- UserId
    UserId UNIQUEIDENTIFIER NOT NULL,

    -- ClaimType
    ClaimType NVARCHAR(256) NULL,

    -- ClaimValue
    ClaimValue NVARCHAR(256) NULL
);



