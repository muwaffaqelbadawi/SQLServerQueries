

-- Sponsors table

-- Lookup table

-- /*

CREATE TABLE [dbo].[Sponsors] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,

    

    -- SponsorCode
    SponsorCode NVARCHAR(50) NOT NULL,
    
    -- SponsorName
    SponsorName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL
);

-- */






/*

INSERT INTO [dbo].[Sponsors]
(
    SponsorCode,
    SponsorName,
    IsActive,
    SortOrder
)
VALUES
('COMP', 'Company Direct', 1, 1),
('PARN', 'Parent Company', 1, 2),
('SUBS', 'Subsidiary Company', 1, 3),
('GOV',  'Government Entity',  1, 4),
('CONT', 'Contractor Sponsor', 1, 5),
('AGNT', 'Recruitment Agency', 1, 6),
('PART', 'Business Partner', 1, 7),
('EXT',  'External Sponsor', 1, 8),
('SELF', 'Self Sponsored', 1, 9),
('OTH',  'Other', 1, 10);

*/


-- Drop This table
-- DROP Table dbo.Sponsors

