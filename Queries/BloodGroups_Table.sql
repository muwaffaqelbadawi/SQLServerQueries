

-- BloodGroups table

-- Lookup table


-- /*

CREATE TABLE [dbo].[BloodGroups] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,

    


    -- BloodGroupCode
    BloodGroupCode NVARCHAR(20) NOT NULL,
    
    -- BloodGroupName
    BloodGroupName NVARCHAR(20) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL,
);

-- */





/*

UPDATE [dbo].[BloodGroups]
SET BloodGroupCode = BloodGroupName
WHERE BloodGroupCode IS NULL;

*/




/*

INSERT INTO [dbo].[BloodGroups] (BloodGroupName)
VALUES
('A+'),
('A-'),
('B+'),
('B-'),
('AB+'),
('AB-'),
('O+'),
('O-');

*/

/*

UPDATE [dbo].[BloodGroups]
SET
    SortOrder = CASE BloodGroupName
    WHEN 'A+' THEN 1
    WHEN 'A-' THEN 2
    WHEN 'B+' THEN 3
    WHEN 'B-' THEN 4
    WHEN 'AB+' THEN 5
    WHEN 'AB-' THEN 6
    WHEN 'O+' THEN 7
    WHEN 'O-' THEN 8

END

*/





