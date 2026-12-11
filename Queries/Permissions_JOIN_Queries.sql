
-- Show Role x Module x permission metrix


SELECT
    R.[Name] AS [RoleName],
    M.[Name] AS [ModuleName],
    P.[Name] AS [PermissionName]
    
FROM [HelpDeskDB].[Auth].[RolePermissionModules] AS RPM

INNER JOIN [HelpDeskDB].[Auth].[Roles] AS R
    ON RPM.[RoleId] = R.[Id]

INNER JOIN [HelpDeskDB].[Auth].[Modules] AS M
    ON RPM.[ModuleId] = M.[Id]

INNER JOIN [HelpDeskDB].[Auth].[Permissions] AS P
    ON RPM.[PermissionId] = P.[Id]

ORDER BY
    R.[Name],
    M.[Name],
    P.[Name];