-- Verify row count for staging tables
SELECT 'movie_stage count:' AS table_name, COUNT(*) FROM movie_stage;

-- Check the JSONB data structure
SELECT * FROM movie_json LIMIT 5;

-- Sample JSONB query (adjust keys based on your actual data schema)
SELECT 
    movie_data->>'title' AS title, 
    movie_data->>'release_year' AS release_year
FROM movie_json
WHERE movie_data->'genres' @> '["Animation"]'
LIMIT 5;


