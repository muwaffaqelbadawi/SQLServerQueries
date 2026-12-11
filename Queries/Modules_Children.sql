

-- Declare and set the parent node


-- Settings module

DECLARE @SettingsId INT;

SELECT @SettingsId = Id
FROM [dbo].[Modules]
WHERE EnglishName = 'Settings';


-- Insert safely because there's a UNIQUE constraint between ParentId and EnglishName
-- UNIQUE (ParentId, EnglishName)




/*

INSERT INTO Modules (ArabicName, EnglishName, ItemUrl, ParentId, SortOrder, IsActive)
VALUES 
-- (N'المستخدمون', 'Users', '/settings/users', @SettingsId, 1, 1),
-- (N'الأدوار', 'Roles', '/settings/roles', @SettingsId, 2, 1),
-- (N'الصلاحيات', 'Permissions', '/settings/permissions', @SettingsId, 3, 1),
-- (N'الأقسام', 'Departments', '/settings/departments', @SettingsId, 4, 1),
-- (N'التصنيفات', 'Categories', '/settings/departments', @SettingsId, 5, 1),
-- (N'سير العمل', 'Workflows', '/settings/departments', @SettingsId, 6, 1);
-- (N'اتفاقيات مستوى الخدمة', 'SLA', '/settings/sla', @SettingsId, 7, 1);

*/







