DROP TABLE IF EXISTS movie_json;

CREATE TABLE movie_json (
    movie_id    INTEGER PRIMARY KEY,
    movie_data  JSONB NOT NULL
);

INSERT INTO movie_json (movie_id, movie_data)
SELECT
    movie_id,
    jsonb_build_object(
        'movie_id', movie_id,
        'title', title,
        'genres', genres_json,
        'release_year', release_year
    )
FROM movie_stage;

CREATE INDEX idx_movie_json_gin
ON movie_json
USING GIN (movie_data);
