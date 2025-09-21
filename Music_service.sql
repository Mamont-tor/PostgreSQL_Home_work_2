CREATE TABLE IF NOT EXISTS genre (
	id SERIAL PRIMARY KEY,
	name VARCHAR(120) NOT NULL
);

CREATE TABLE IF NOT EXISTS artists (
	id SERIAL PRIMARY KEY,
	name VARCHAR(120) NOT NULL
);

CREATE TABLE IF NOT EXISTS artists_genre (
	artists_id INTEGER REFERENCES artists(id),
	genre_id INTEGER REFERENCES genre(id),
	CONSTRAINT ek PRIMARY KEY (artists_id, genre_id)
);

CREATE TABLE IF NOT EXISTS albums (
	id SERIAL PRIMARY KEY,
	name VARCHAR(120) NOT NULL,
	year INTEGER NOT null
);

CREATE TABLE IF NOT EXISTS artists_albums (
	artists_id INTEGER REFERENCES artists(id),
	albums_id INTEGER REFERENCES albums(id),
	CONSTRAINT aa PRIMARY KEY (artists_id, albums_id)
);

CREATE TABLE IF NOT EXISTS tracks (
	id SERIAL PRIMARY KEY,
	name VARCHAR(120) NOT NULL,
	lenght FLOAT NOT null,
	albums_id INTEGER NOT NULL REFERENCES albums(id)
);

CREATE TABLE IF NOT EXISTS mus_collection (
	id SERIAL PRIMARY KEY,
	name VARCHAR(120) NOT NULL,
	year INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS collection_tracks (
	tracks_id INTEGER REFERENCES tracks(id),
	collection_id INTEGER REFERENCES mus_collection(id),
	CONSTRAINT ct PRIMARY KEY (tracks_id, collection_id)
);

CREATE 