

-- Permissions Table

-- Actions (Permissions catalog)


-- /*

CREATE TABLE [dbo].[Permissions] (

					-- Primary Key --
	Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


	-- PermissionCode
	PermissionCode NVARCHAR(100) NOT NULL,

	-- PermissionName
	PermissionName NVARCHAR(100) NOT NULL,

	-- IsDeleted
	IsDeleted BIT NOT NULL DEFAULT 0,

	-- IsActive
	IsActive BIT NOT NULL DEFAULT 1,

	-- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */






/*

INSERT INTO [dbo].[Permissions]
(
	PermissionCode,
	PermissionName,
	IsDeleted,
	IsActive,
	SortOrder
)
VALUES 
	('VIEW', 'View', 0, 1, 1),
	('CREATE', 'Create', 0, 1, 2),
	('EDIT', 'Edit', 0, 1, 3),
	('UPDATE', 'Update', 0, 1, 4),
	('DELETE', 'Delete', 0, 1, 5),
    ('SUBMIT', 'Submit', 0, 1, 6),
    ('REJECT', 'Reject', 0, 1, 7),
    ('APPROVE', 'Approve', 0, 1, 8),
	('ADDCOMMENT', 'AddComment', 0, 1, 9),
	('UDATESTATUS', 'UpdateStatus', 0, 1, 10),
	('RESOLVE', 'Resolve', 0, 1, 11),
	('CLOSE', 'Close', 0, 1, 12)
	
*/





-- Drop this table
-- DROP TABLE [dbo].[Permissions]



