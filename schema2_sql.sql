CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    artist_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE albums (
    album_id SERIAL PRIMARY KEY,
    album_name VARCHAR(100),
    artist_id INT REFERENCES artists(artist_id),
    release_year INT
);

CREATE TABLE songs (
    song_id SERIAL PRIMARY KEY,
    song_name VARCHAR(100),
    album_id INT REFERENCES albums(album_id),
    duration INT,
    genre VARCHAR(50)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    playlist_name VARCHAR(100)
);

CREATE TABLE playlist_songs (
    playlist_id INT REFERENCES playlists(playlist_id),
    song_id INT REFERENCES songs(song_id)
);

CREATE TABLE listening_history (
    history_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    song_id INT REFERENCES songs(song_id),
    listen_date DATE
);
