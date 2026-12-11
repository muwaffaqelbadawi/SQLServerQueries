

-- MaritalStatuses table

-- Lookup table


-- /*

CREATE TABLE [dbo].[MaritalStatuses] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,

    


    -- MaritalStatusCode
    MaritalStatusCode NVARCHAR(20) UNIQUE,

    -- MaritalStatusName
    MaritalStatusName NVARCHAR(50) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL 
);

-- */









/*

INSERT INTO [dbo].[MaritalStatuses]
(
    MaritalStatusCode,
    MaritalStatusName,
    IsActive,
    SortOrder
)
VALUES
('SINGLE',    'Single',    1, 1),
('MARRIED',   'Married',   1, 2),
('DIVORCED',  'Divorced',  1, 3),
('WIDOWED',   'Widowed',   1, 4),
('SEPARATED', 'Separated', 1, 5);

*/






