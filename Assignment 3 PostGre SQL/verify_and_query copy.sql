-- ============================================================================
-- 04_verify_and_query.sql
-- Verifies all four staging tables plus movie_json, and runs the sample
-- JSONB queries referenced in Step 14 of the activity.
-- ============================================================================

-- ---- Row counts: all four staging tables ----
SELECT 'movie_stage'  AS table_name, COUNT(*) AS row_count FROM movie_stage
UNION ALL
SELECT 'rating_stage', COUNT(*) FROM rating_stage
UNION ALL
SELECT 'tag_stage',    COUNT(*) FROM tag_stage
UNION ALL
SELECT 'link_stage',   COUNT(*) FROM link_stage
UNION ALL
SELECT 'movie_json',   COUNT(*) FROM movie_json;

-- ---- Confirm movie_stage and movie_json row counts match ----
-- (movie_json is built FROM movie_stage in 03_build_jsonb_model.sql --
-- these two counts should always be identical)
SELECT
    (SELECT COUNT(*) FROM movie_stage) AS movie_stage_count,
    (SELECT COUNT(*) FROM movie_json)  AS movie_json_count,
    (SELECT COUNT(*) FROM movie_stage) = (SELECT COUNT(*) FROM movie_json) AS counts_match;

-- ---- Sanity check: ratings are all within the valid range ----
-- (should return 0 rows -- the cleaning script should have already
-- enforced this, and the CHECK constraint on rating_stage enforces it
-- again at the database level)
SELECT COUNT(*) AS out_of_range_ratings
FROM rating_stage
WHERE rating NOT BETWEEN 0.5 AND 5.0;

-- ---- Sample JSONB query A: view fields from the JSON document ----
SELECT
    movie_id,
    movie_data->>'title' AS title,
    movie_data->>'release_year' AS release_year,
    movie_data->'genres' AS genres
FROM movie_json
LIMIT 10;

-- ---- Sample JSONB query B: movies whose genre array contains Drama ----
SELECT
    movie_id,
    movie_data->>'title' AS title,
    movie_data->>'release_year' AS release_year
FROM movie_json
WHERE movie_data->'genres' @> '["Drama"]'::jsonb
ORDER BY movie_id
LIMIT 20;

-- ---- Sample JSONB query C: count of movies per genre ----
-- (a third example beyond what Step 14 shows, useful as an extra sanity
-- check that the genres array was built correctly for every movie)
SELECT
    genre,
    COUNT(*) AS movie_count
FROM movie_json,
     jsonb_array_elements_text(movie_data->'genres') AS genre
GROUP BY genre
ORDER BY movie_count DESC;
