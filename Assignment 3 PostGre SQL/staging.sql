DROP TABLE IF EXISTS movie_json;
DROP TABLE IF EXISTS tag_stage;
DROP TABLE IF EXISTS rating_stage;
DROP TABLE IF EXISTS movie_stage;
DROP TABLE IF EXISTS link_stage;

CREATE TABLE movie_stage (
    movie_id      INTEGER PRIMARY KEY,
    title         TEXT NOT NULL,
    release_year  INTEGER,
    genres_json   JSONB NOT NULL
);

CREATE TABLE rating_stage (
    user_id                INTEGER NOT NULL,
    movie_id               INTEGER NOT NULL,
    rating                 NUMERIC(2,1) NOT NULL CHECK (rating BETWEEN 0.5 AND 5.0),
    rating_timestamp_utc   TIMESTAMPTZ NOT NULL
);

CREATE TABLE tag_stage (
    user_id             INTEGER NOT NULL,
    movie_id            INTEGER NOT NULL,
    tag                 TEXT NOT NULL,
    tag_timestamp_utc   TIMESTAMPTZ NOT NULL
);

CREATE TABLE link_stage (
    movie_id  INTEGER PRIMARY KEY,
    imdb_id   TEXT,
    tmdb_id   TEXT
);
