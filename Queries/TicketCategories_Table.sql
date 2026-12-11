

-- TicketCategories Table

-- look up table

-- What kind of issue is this?



/*

CREATE TABLE [dbo].[TicketCategories] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,





    -- CategoryCode
    CategoryCode NVARCHAR(50) NOT NULL UNIQUE,

    -- CategoryName
    CategoryName NVARCHAR(100) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

*/






-- /*

INSERT INTO [dbo].[TicketCategories]
(
    CategoryCode,
    CategoryName,
    IsActive,
    SortOrder
)
VALUES
('GENERAL',        'General Inquiry',        1, 1),
('SOFTWARE',       'Software Issue',         1, 2),
('HARDWARE',       'Hardware Issue',         1, 3),
('NETWORK',        'Network / Internet',     1, 4),
('ACCESS',         'Access Request',         1, 5),
('EMAIL',          'Email Issue',            1, 6),
('PRINTER',        'Printer Issue',          1, 7),
('HR',             'HR Request',             1, 8),
('PAYROLL',        'Payroll Issue',          1, 9),
('FACILITIES',     'Facilities Request',     1, 10);



-- */




 -- Drop this table
 -- DROP TABLE [dbo].[TicketCategories]




