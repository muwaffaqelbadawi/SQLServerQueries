

-- Companies table

-- Lookup table



-- /*

CREATE TABLE [dbo].[Companies] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- CompanyCode
    CompanyCode NVARCHAR(20) NOT NULL UNIQUE,
    
    -- CompanyName
    CompanyName NVARCHAR(200) NOT NULL,

    -- LegalName
    LegalName NVARCHAR(250) NULL,

    -- CountryId
    CountryId INT NULL,

    -- CityId
    CityId INT NULL,

    -- Address
    CompanyAddress NVARCHAR(300) NULL,

    -- Phone
    Phone NVARCHAR(30) NULL,

    -- Email
    Email NVARCHAR(150) NULL,

    -- Website
    Website NVARCHAR(200) NULL,

    -- TaxNumber
    TaxNumber NVARCHAR(50) NULL,

    -- CreatedAt
    CreatedAt DATETIME2(2) NOT NULL DEFAULT SYSUTCDATETIME(),

    -- CreatedBy
    CreatedBy UNIQUEIDENTIFIER NULL,

    -- ModifiedAt
    ModifiedAt DATETIME2(2) NULL,

    -- ModifiedBy
    ModifiedBy UNIQUEIDENTIFIER NULL,

     -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- DeletedAt
    DeletedAt DATETIME2(2) NULL,

    -- DeletedBy
    DeletedBy UNIQUEIDENTIFIER NULL
);

-- */








/*

INSERT INTO [dbo].[Companies] (CompanyName)
VALUES
('Sirag Future Technology');

*/






 /*

ALTER TABLE [dbo].[Companies]
ADD


    -- CountryId
    CONSTRAINT FK_Companies_CountryId_Countries
    FOREIGN KEY (CountryId)
    REFERENCES [dbo].[Countries](Id),


    -- CityId
    CONSTRAINT FK_Companies_CityId_Cities
    FOREIGN KEY (CityId)
    REFERENCES [dbo].[Cities](Id);



    -- CompanyCode NVARCHAR(20) NOT NULL UNIQUE,
    -- CompanyName NVARCHAR(200) NOT NULL,
    -- LegalName NVARCHAR(250) NULL,
    -- CreatedAt DATETIME2(3) NULL,
    -- CountryId INT NULL,
    -- CityId INT NULL,
    -- Address NVARCHAR(300) NULL,
    -- Phone NVARCHAR(30) NULL,
    -- Email NVARCHAR(150) NULL,
    -- Website NVARCHAR(200) NULL,
    -- TaxNumber NVARCHAR(50) NULL,
    -- SortOrder INT NULL, -- NOT NULL
    -- IsActive BIT NOT NULL DEFAULT 1,
    -- IsDeleted BIT NOT NULL DEFAULT 0,
    -- DeletedAt DATETIME2(3) NULL,
    -- DeletedBy UNIQUEIDENTIFIER NULL


 */






