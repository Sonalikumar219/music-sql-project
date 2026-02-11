-- Top 3 most played songs
SELECT s.song_name, COUNT(*) AS play_count
FROM listening_history l
JOIN songs s ON l.song_id = s.song_id
GROUP BY s.song_name
ORDER BY play_count DESC
LIMIT 3;

-- Total songs per artist
SELECT a.artist_name, COUNT(s.song_id) AS total_songs
FROM artists a
JOIN albums al ON a.artist_id = al.artist_id
JOIN songs s ON al.album_id = s.album_id
GROUP BY a.artist_name;

-- Most popular genre
SELECT s.genre, COUNT(*) AS total_plays
FROM listening_history l
JOIN songs s ON l.song_id = s.song_id
GROUP BY s.genre
ORDER BY total_plays DESC;

-- Users with more than 1 playlist
SELECT u.user_name, COUNT(p.playlist_id) AS playlist_count
FROM users u
JOIN playlists p ON u.user_id = p.user_id
GROUP BY u.user_name
HAVING COUNT(p.playlist_id) > 1;

-- Songs never played
SELECT song_name
FROM songs
WHERE song_id NOT IN (
    SELECT song_id FROM listening_history
);
