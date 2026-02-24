-- Q2 (5 pts)
-- What are the names of each album and the artist who created it?

SELECT al.Title, ar.Name
FROM albums al
JOIN artists ar ON al.ArtistId = ar.ArtistId
WHERE al.Title IS NOT NULL AND ar.Name IS NOT NULL;
