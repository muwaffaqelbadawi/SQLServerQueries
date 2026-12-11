

-- This table is concerned by the side bar and the roles


-- /*

CREATE TABLE [dbo].[Modules] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,


    -- Url
    ItemUrl NVARCHAR(200) NULL,

    -- ModuleName
    ModuleName NVARCHAR(250) NOT NULL,

    -- ArabicName
    ArabicName NVARCHAR(250) NOT NULL,

    -- EnglishName
    EnglishName NVARCHAR(250) NOT NULL,

    -- ParentId
    ParentId INT NOT NULL,

    -- SortOrder
    SortOrder INT DEFAULT 0,

/*
    CONSTRAINT FK_Modules_Parent
    FOREIGN KEY (ParentId)
    REFERENCES [dbo].[Modules](Id)
*/

);

-- */






/*

ALTER TABLE [dbo].[Modules]
ADD
    -- Url NVARCHAR(200) NULL,

     SortOrder INT DEFAULT 0,
     IsActive BIT DEFAULT 1

  -- ParentId
    CONSTRAINT RolePermissions_ParentId_Modules
    FOREIGN KEY (ParentId)
    REFERENCES [dbo].[Modules] (Id)

*/




  -- Seed data for the Ticketing System

/*

INSERT INTO [dbo].[Modules]
(
    ArabicName,
    EnglishName,
    ItemUrl, ParentId,
    SortOrder,
    IsActive
)
VALUES 
(N'لوحة التحكم', 'Dashboard', '/dashboard', NULL, 1, 1),
(N'التذاكر', 'Tickets', '/tickets', NULL, 2, 1),
(N'التقارير', 'Reports', '/reports', NULL, 3, 1),
(N'الإعدادات', 'Settings', NULL, NULL, 4, 1);
(N'العملاء', 'Customers', '/customers', NULL, 5, 1),
(N'الأصول', 'Assets', '/assets', NULL, 6, 1),
(N'قاعدة المعرفة', 'KnowledgeBase', '/knowledge-base', NULL, 7, 1),
(N'الإشعارات', 'Notifications', '/notifications', NULL, 8, 1)
*/





-- Seed data for the PMS

/*

INSERT INTO [dbo].[Modules]
(
    ItemUrl,
    ModuleName,
    ArabicName,
    EnglishName,
    ParentId,
    IsActive,
    SortOrder
)
VALUES
(N'/dashboard',       N'Dashboard',          N'لوحة التحكم',          N'Dashboard',          NULL, 1, 1),
(N'/projects',        N'Projects',           N'المشاريع',             N'Projects',           NULL, 1, 2),
(N'/project-members', N'Project Members',    N'أعضاء المشروع',       N'Project Members',    NULL, 1, 3),
(N'/tasks',           N'Tasks',              N'المهام',               N'Tasks',              NULL, 1, 4),
(N'/taskboard',       N'Taskboard',          N'لوحة المهام',          N'Taskboard',          NULL, 1, 5),
(N'/meetings',        N'Meetings',           N'الاجتماعات',           N'Meetings',           NULL, 1, 6),
(N'/calendar',        N'Calendar',           N'التقويم',              N'Calendar',           NULL, 1, 7),
(N'/issues',          N'Issues',             N'المشكلات',             N'Issues',             NULL, 1, 8),
(N'/requirements',    N'Requirements',       N'المتطلبات',            N'Requirements',       NULL, 1, 9),
(N'/risks',           N'Risk Management',    N'إدارة المخاطر',        N'Risk Management',    NULL, 1, 10),
(N'/notifications',   N'Notifications',      N'الإشعارات',            N'Notifications',      NULL, 1, 11),
(N'/notes',           N'Notes',              N'الملاحظات',            N'Notes',              NULL, 1, 12),
(N'/reports',         N'Reports',            N'التقارير',             N'Reports',            NULL, 1, 13),
(N'/employees',       N'Employees',          N'الموظفون',             N'Employees',          NULL, 1, 14),
(N'/settings',        N'Settings',           N'الإعدادات',            N'Settings',           NULL, 1, 15);

*/




