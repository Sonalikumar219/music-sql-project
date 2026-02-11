INSERT INTO artists (artist_name, country) VALUES
('Arijit Singh', 'India'),
('Taylor Swift', 'USA'),
('A R Rahman', 'India');

INSERT INTO albums (album_name, artist_id, release_year) VALUES
('Love Anthems', 1, 2020),
('Midnights', 2, 2022),
('Roja', 3, 1992);

INSERT INTO songs (song_name, album_id, duration, genre) VALUES
('Kesariya', 1, 240, 'Romantic'),
('Channa Mereya', 1, 260, 'Sad'),
('Anti Hero', 2, 210, 'Pop'),
('Lavender Haze', 2, 200, 'Pop'),
('Chinna Chinna Aasai', 3, 230, 'Melody');

INSERT INTO users (user_name, city) VALUES
('Rahul', 'Delhi'),
('Neha', 'Mumbai'),
('Amit', 'Pune');

INSERT INTO playlists (user_id, playlist_name) VALUES
(1, 'Morning Vibes'),
(1, 'Sad Songs'),
(2, 'Workout Hits');

INSERT INTO playlist_songs VALUES
(1,1),(1,3),(2,2),(3,3),(3,4);

INSERT INTO listening_history (user_id, song_id, listen_date) VALUES
(1,1,'2026-02-01'),
(1,2,'2026-02-01'),
(2,3,'2026-02-02'),
(3,3,'2026-02-03'),
(2,4,'2026-02-03'),
(1,1,'2026-02-04');
