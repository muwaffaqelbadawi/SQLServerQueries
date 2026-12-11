

-- Get the Ticket from CommentId

SELECT
    tca.FileName,
    tc.Id AS CommentId,
    t.Id AS TicketId,
    t.TicketNumber
FROM dbo.TicketCommentAttachments tca
INNER JOIN dbo.TicketComments tc
    ON tc.Id = tca.CommentId
INNER JOIN dbo.Tickets t
    ON t.Id = tc.TicketId;