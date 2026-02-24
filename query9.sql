-- Q9 (25 pts) — Creative Addition
--
-- WHAT THIS QUERY ACHIEVES:
-- This query ranks each artist's albums by track count and shows how each album
-- contributes to the artist's total catalog size — all in a single result set.
--
-- For every album, the query returns:
--   - The artist's name
--   - The album title
--   - How many tracks are on that album
--   - The artist's TOTAL track count across ALL their albums (window function)
--   - The album's rank within that artist's discography, from largest to smallest (window function)
--
-- WINDOW FUNCTIONS USED:
--   1. SUM(COUNT(t.TrackId)) OVER (PARTITION BY ar.ArtistId)
--      → Computes the total tracks per artist without collapsing per-album rows,
--        so each row still shows its individual album while also seeing the artist total.
--
--   2. RANK() OVER (PARTITION BY ar.ArtistId ORDER BY COUNT(t.TrackId) DESC)
--      → Ranks each album within its artist from most tracks (#1) to fewest.
--        If two albums tie in track count, they share the same rank.
--
-- WHAT THE RESULTS MEAN:
-- Each row is one album. You can immediately see which album is an artist's
-- "biggest" (most tracks), and how much of the artist's total output it represents.
-- For example, if Iron Maiden's rank-1 album has 25 tracks out of 164 total,
-- that album makes up ~15% of their entire catalog in this database.
-- This is useful for understanding catalog depth and album density per artist.

SELECT 
    ar.Name AS artist_name,
    al.Title AS album_title,
    COUNT(t.TrackId) AS tracks_in_album,
    SUM(COUNT(t.TrackId)) OVER (PARTITION BY ar.ArtistId) AS total_artist_tracks,
    RANK() OVER (PARTITION BY ar.ArtistId ORDER BY COUNT(t.TrackId) DESC) AS album_rank_by_size
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY ar.ArtistId, ar.Name, al.AlbumId, al.Title
ORDER BY ar.Name, album_rank_by_size;
