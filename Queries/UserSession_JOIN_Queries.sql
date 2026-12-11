SELECT
us.CreatedAt,
u.username,
us.Browser
FROM Auth.Users u

INNER JOIN [HelpDeskDB].[Auth].[UserSession] us
	ON u.Id = us.UserId;