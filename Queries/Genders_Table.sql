

-- Lookup Table

-- Genders Table



-- /*

CREATE TABLE [dbo].[Genders] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,




    -- GenderCode
    GenderCode NVARCHAR(20) NOT NULL UNIQUE,

    -- GenderName
    GenderName NVARCHAR(50) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

-- */





/*

INSERT INTO [dbo].[Genders]
(
    GenderCode,
    GenderName,
    IsActive,
    SortOrder
)
VALUES
('MALE', 'Male', 1, 1),
('FEMALE', 'Female', 1, 2);

*/




