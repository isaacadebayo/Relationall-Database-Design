TRUNCATE TABLE movie_stage, rating_stage, tag_stage, link_stage;

COPY movie_stage (movie_id, title, genres_json, release_year)
FROM '/tmp/movielens_clean/movies_clean.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY rating_stage (user_id, movie_id, rating, rating_timestamp_utc)
FROM '/tmp/movielens_clean/ratings_clean.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY tag_stage (user_id, movie_id, tag, tag_timestamp_utc)
FROM '/tmp/movielens_clean/tags_clean.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY link_stage (movie_id, imdb_id, tmdb_id)
FROM '/tmp/movielens_clean/links_clean.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
