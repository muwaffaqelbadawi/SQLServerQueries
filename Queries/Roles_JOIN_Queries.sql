

SELECT [r].[Name]
FROM [Auth].[UserRoles] AS [ur]
INNER JOIN [Auth].[Roles] AS [r]
ON [ur].[RoleId] = [r].[Id]
WHERE [ur].[RemovedAt] IS NULL
AND [ur].[UserId] = '6B5066AF-9CE8-4063-5246-08DEEBF84F9F'

