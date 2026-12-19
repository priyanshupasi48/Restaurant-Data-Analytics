
-- ============================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- TASK : CITY ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
-- ============================================================

USE restaurant_db;


-- QUERY 1: EXPLORE AVAILABLE CITIES

SELECT DISTINCT
    city
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
ORDER BY city;


-- QUERY 2: COUNT TOTAL RESTAURANTS IN EACH CITY

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_restaurants DESC;


-- QUERY 3: IDENTIFY CITY WITH HIGHEST NUMBER OF RESTAURANTS

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 1;


-- QUERY 4: FIND TOP 10 CITIES WITH MOST RESTAURANTS

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 10;


-- QUERY 5: CALCULATE AVERAGE RATING FOR EACH CITY

SELECT
    city,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY city
ORDER BY average_rating DESC;


-- QUERY 6: FIND CITY WITH HIGHEST AVERAGE RATING

SELECT
    city,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY city
ORDER BY average_rating DESC
LIMIT 1;


-- QUERY 7: TOP 10 CITIES BY AVERAGE RATING

SELECT
    city,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY city
ORDER BY average_rating DESC
LIMIT 10;


-- QUERY 8: FIND CITIES HAVING AT LEAST 10 RESTAURANTS
-- AND THEIR AVERAGE RATINGS

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants,
    ROUND(AVG(aggregate_rating), 2) AS average_rating
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY city
HAVING COUNT(DISTINCT `restaurant id`) >= 10
ORDER BY average_rating DESC;


-- QUERY 9: FIND TOP 10 CITIES WITH LOWEST AVERAGE RATINGS
-- CONSIDERING CITIES WITH AT LEAST 10 RESTAURANTS

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants,
    ROUND(AVG(aggregate_rating), 2) AS average_rating
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY city
HAVING COUNT(DISTINCT `restaurant id`) >= 10
ORDER BY average_rating ASC
LIMIT 10;


-- QUERY 10: CITY-WISE TOTAL VOTES

SELECT
    city,
    SUM(votes) AS total_votes,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_votes DESC
LIMIT 10;


-- QUERY 11: CITY-WISE AVERAGE COST FOR TWO

SELECT
    city,
    ROUND(AVG(average_cost_for_two), 2) AS average_cost,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND average_cost_for_two IS NOT NULL
GROUP BY city
ORDER BY average_cost DESC
LIMIT 10;


-- QUERY 12: CITY-WISE RATING DISTRIBUTION

SELECT
    city,
    rating_text,
    COUNT(*) AS restaurant_count
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city, rating_text
ORDER BY city, restaurant_count DESC;


-- QUERY 13: RANK CITIES BY RESTAURANT COUNT
-- USING WINDOW FUNCTION

WITH city_counts AS
(
    SELECT
        city,
        COUNT(DISTINCT `restaurant id`) AS total_restaurants
    FROM restaurant_data_cleaned
    WHERE city IS NOT NULL
    GROUP BY city
)

SELECT
    city,
    total_restaurants,
    DENSE_RANK() OVER (
        ORDER BY total_restaurants DESC
    ) AS city_rank
FROM city_counts
ORDER BY city_rank, city;


-- QUERY 14: RANK CITIES BY AVERAGE RATING
-- USING WINDOW FUNCTION

WITH city_ratings AS
(
    SELECT
        city,
        COUNT(DISTINCT `restaurant id`) AS total_restaurants,
        ROUND(AVG(aggregate_rating), 2) AS average_rating
    FROM restaurant_data_cleaned
    WHERE city IS NOT NULL
      AND aggregate_rating IS NOT NULL
    GROUP BY city
)

SELECT
    city,
    total_restaurants,
    average_rating,
    DENSE_RANK() OVER (
        ORDER BY average_rating DESC
    ) AS rating_rank
FROM city_ratings
ORDER BY rating_rank, city;


-- QUERY 15: FINAL CITY ANALYSIS SUMMARY

SELECT
    city,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    ROUND(AVG(average_cost_for_two), 2) AS average_cost,
    SUM(votes) AS total_votes
FROM restaurant_data_cleaned
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 10;


-- ============================================================
-- END OF CITY ANALYSIS
-- ============================================================
