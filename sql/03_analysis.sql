
-- ============================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- TASK : PRICE RANGE DISTRIBUTION
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
-- ============================================================

USE restaurant_db;


-- QUERY 1: EXPLORE PRICE RANGE DATA

SELECT DISTINCT
    price_range
FROM restaurant_data_cleaned
ORDER BY price_range;


-- QUERY 2: COUNT TOTAL RESTAURANTS

SELECT
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned;


-- QUERY 3: COUNT RESTAURANTS IN EACH PRICE RANGE

SELECT
    price_range,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- QUERY 4: CALCULATE PERCENTAGE OF RESTAURANTS
-- IN EACH PRICE RANGE

SELECT
    price_range,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count,
    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        (
            SELECT COUNT(DISTINCT `restaurant id`)
            FROM restaurant_data_cleaned
            WHERE price_range IS NOT NULL
        ),
        2
    ) AS percentage
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- QUERY 5: PRICE RANGE DISTRIBUTION WITH CATEGORY LABELS

SELECT
    price_range,
    CASE
        WHEN price_range = 1 THEN 'Low Cost'
        WHEN price_range = 2 THEN 'Medium Cost'
        WHEN price_range = 3 THEN 'High Cost'
        WHEN price_range = 4 THEN 'Luxury'
        ELSE 'Unknown'
    END AS price_category,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        (
            SELECT COUNT(DISTINCT `restaurant id`)
            FROM restaurant_data_cleaned
            WHERE price_range IS NOT NULL
        ),
        2
    ) AS percentage

FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- QUERY 6: IDENTIFY THE MOST COMMON PRICE RANGE

SELECT
    price_range,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY restaurant_count DESC
LIMIT 1;


-- QUERY 7: IDENTIFY THE LEAST COMMON PRICE RANGE

SELECT
    price_range,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY restaurant_count ASC
LIMIT 1;


-- QUERY 8: AVERAGE RESTAURANT RATING BY PRICE RANGE

SELECT
    price_range,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count,
    ROUND(AVG(aggregate_rating), 2) AS average_rating
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- QUERY 9: AVERAGE COST FOR TWO BY PRICE RANGE

SELECT
    price_range,
    ROUND(AVG(average_cost_for_two), 2) AS average_cost,
    MIN(average_cost_for_two) AS minimum_cost,
    MAX(average_cost_for_two) AS maximum_cost
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
  AND average_cost_for_two IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- QUERY 10: TOTAL VOTES BY PRICE RANGE

SELECT
    price_range,
    SUM(votes) AS total_votes,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY total_votes DESC;


-- QUERY 11: RANK PRICE RANGES BY RESTAURANT COUNT

WITH price_distribution AS
(
    SELECT
        price_range,
        COUNT(DISTINCT `restaurant id`) AS restaurant_count
    FROM restaurant_data_cleaned
    WHERE price_range IS NOT NULL
    GROUP BY price_range
)

SELECT
    price_range,
    restaurant_count,
    DENSE_RANK() OVER (
        ORDER BY restaurant_count DESC
    ) AS popularity_rank
FROM price_distribution
ORDER BY popularity_rank;


-- QUERY 12: PRICE RANGE AND RATING CATEGORY DISTRIBUTION

SELECT
    price_range,
    rating_text,
    COUNT(*) AS restaurant_count
FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range, rating_text
ORDER BY price_range, restaurant_count DESC;


-- QUERY 13: CHECK NULL PRICE RANGE VALUES

SELECT
    COUNT(*) AS total_records,
    SUM(price_range IS NULL) AS null_price_range,
    SUM(price_range IS NOT NULL) AS valid_price_range
FROM restaurant_data_cleaned;


-- QUERY 14: CHECK INVALID PRICE RANGE VALUES

SELECT *
FROM restaurant_data_cleaned
WHERE price_range NOT BETWEEN 1 AND 4
   OR price_range IS NULL;


-- QUERY 15: FINAL PRICE RANGE DISTRIBUTION SUMMARY

SELECT
    price_range,
    CASE
        WHEN price_range = 1 THEN 'Low Cost'
        WHEN price_range = 2 THEN 'Medium Cost'
        WHEN price_range = 3 THEN 'High Cost'
        WHEN price_range = 4 THEN 'Luxury'
        ELSE 'Unknown'
    END AS price_category,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        (
            SELECT COUNT(DISTINCT `restaurant id`)
            FROM restaurant_data_cleaned
            WHERE price_range IS NOT NULL
        ),
        2
    ) AS percentage,

    ROUND(AVG(aggregate_rating), 2) AS average_rating,

    ROUND(AVG(average_cost_for_two), 2) AS average_cost

FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
GROUP BY price_range
ORDER BY price_range;


-- ============================================================
-- END OF PRICE RANGE DISTRIBUTION ANALYSIS
-- ============================================================
