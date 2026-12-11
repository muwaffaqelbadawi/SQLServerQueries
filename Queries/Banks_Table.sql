

-- Banks table

-- Lookup table


CREATE TABLE [dbo].[Banks] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,




    

    -- BankCode
    BankCode NVARCHAR(50) NOT NULL,
    
    -- BankName
    BankName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);



