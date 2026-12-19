
-- ============================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- TASK : RESTAURANT RATINGS ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
-- ============================================================

USE restaurant_db;


-- QUERY 1: EXPLORE AGGREGATE RATINGS

SELECT DISTINCT
    aggregate_rating
FROM restaurant_data_cleaned
WHERE aggregate_rating IS NOT NULL
ORDER BY aggregate_rating;


-- QUERY 2: BASIC RATING STATISTICS

SELECT
    COUNT(*) AS total_restaurants,
    COUNT(aggregate_rating) AS rated_restaurants,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    ROUND(MIN(aggregate_rating), 2) AS minimum_rating,
    ROUND(MAX(aggregate_rating), 2) AS maximum_rating
FROM restaurant_data_cleaned;


-- QUERY 3: DISTRIBUTION OF INDIVIDUAL RATINGS

SELECT
    aggregate_rating,
    COUNT(*) AS restaurant_count,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM restaurant_data_cleaned
WHERE aggregate_rating IS NOT NULL
GROUP BY aggregate_rating
ORDER BY aggregate_rating DESC;


-- QUERY 4: CREATE RATING RANGES

SELECT
    CASE
        WHEN aggregate_rating = 0 THEN 'Not Rated'
        WHEN aggregate_rating BETWEEN 1.0 AND 1.9 THEN '1.0 - 1.9'
        WHEN aggregate_rating BETWEEN 2.0 AND 2.9 THEN '2.0 - 2.9'
        WHEN aggregate_rating BETWEEN 3.0 AND 3.9 THEN '3.0 - 3.9'
        WHEN aggregate_rating BETWEEN 4.0 AND 4.9 THEN '4.0 - 4.9'
        WHEN aggregate_rating = 5.0 THEN '5.0'
        ELSE 'Other'
    END AS rating_range,

    COUNT(*) AS restaurant_count

FROM restaurant_data_cleaned
WHERE aggregate_rating IS NOT NULL

GROUP BY rating_range
ORDER BY
    CASE rating_range
        WHEN 'Not Rated' THEN 0
        WHEN '1.0 - 1.9' THEN 1
        WHEN '2.0 - 2.9' THEN 2
        WHEN '3.0 - 3.9' THEN 3
        WHEN '4.0 - 4.9' THEN 4
        WHEN '5.0' THEN 5
        ELSE 6
    END;


-- QUERY 5: CALCULATE PERCENTAGE OF RESTAURANTS
-- IN EACH RATING RANGE

WITH rating_distribution AS
(
    SELECT
        CASE
            WHEN aggregate_rating = 0 THEN 'Not Rated'
            WHEN aggregate_rating BETWEEN 1.0 AND 1.9 THEN '1.0 - 1.9'
            WHEN aggregate_rating BETWEEN 2.0 AND 2.9 THEN '2.0 - 2.9'
            WHEN aggregate_rating BETWEEN 3.0 AND 3.9 THEN '3.0 - 3.9'
            WHEN aggregate_rating BETWEEN 4.0 AND 4.9 THEN '4.0 - 4.9'
            WHEN aggregate_rating = 5.0 THEN '5.0'
            ELSE 'Other'
        END AS rating_range
    FROM restaurant_data_cleaned
    WHERE aggregate_rating IS NOT NULL
)

SELECT
    rating_range,
    COUNT(*) AS restaurant_count,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM rating_distribution
GROUP BY rating_range
ORDER BY restaurant_count DESC;


-- QUERY 6: FIND THE MOST COMMON RATING RANGE

SELECT
    CASE
        WHEN aggregate_rating = 0 THEN 'Not Rated'
        WHEN aggregate_rating BETWEEN 1.0 AND 1.9 THEN '1.0 - 1.9'
        WHEN aggregate_rating BETWEEN 2.0 AND 2.9 THEN '2.0 - 2.9'
        WHEN aggregate_rating BETWEEN 3.0 AND 3.9 THEN '3.0 - 3.9'
        WHEN aggregate_rating BETWEEN 4.0 AND 4.9 THEN '4.0 - 4.9'
        WHEN aggregate_rating = 5.0 THEN '5.0'
        ELSE 'Other'
    END AS rating_range,

    COUNT(*) AS restaurant_count

FROM restaurant_data_cleaned
WHERE aggregate_rating IS NOT NULL

GROUP BY rating_range
ORDER BY restaurant_count DESC
LIMIT 1;


-- QUERY 7: CALCULATE OVERALL AVERAGE NUMBER OF VOTES

SELECT
    ROUND(AVG(votes), 2) AS average_votes
FROM restaurant_data_cleaned
WHERE votes IS NOT NULL;


-- QUERY 8: CALCULATE TOTAL, MINIMUM AND MAXIMUM VOTES

SELECT
    COUNT(votes) AS restaurants_with_votes,
    SUM(votes) AS total_votes,
    ROUND(AVG(votes), 2) AS average_votes,
    MIN(votes) AS minimum_votes,
    MAX(votes) AS maximum_votes
FROM restaurant_data_cleaned
WHERE votes IS NOT NULL;


-- QUERY 9: FIND TOP 10 MOST VOTED RESTAURANTS

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    aggregate_rating,
    votes
FROM restaurant_data_cleaned
ORDER BY votes DESC
LIMIT 10;


-- QUERY 10: FIND TOP 10 LEAST VOTED RESTAURANTS

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    aggregate_rating,
    votes
FROM restaurant_data_cleaned
ORDER BY votes ASC
LIMIT 10;


-- QUERY 11: ANALYZE AVERAGE VOTES BY RATING RANGE

SELECT
    CASE
        WHEN aggregate_rating = 0 THEN 'Not Rated'
        WHEN aggregate_rating BETWEEN 1.0 AND 1.9 THEN '1.0 - 1.9'
        WHEN aggregate_rating BETWEEN 2.0 AND 2.9 THEN '2.0 - 2.9'
        WHEN aggregate_rating BETWEEN 3.0 AND 3.9 THEN '3.0 - 3.9'
        WHEN aggregate_rating BETWEEN 4.0 AND 4.9 THEN '4.0 - 4.9'
        WHEN aggregate_rating = 5.0 THEN '5.0'
        ELSE 'Other'
    END AS rating_range,

    COUNT(*) AS restaurant_count,
    ROUND(AVG(votes), 2) AS average_votes,
    SUM(votes) AS total_votes

FROM restaurant_data_cleaned

WHERE aggregate_rating IS NOT NULL
  AND votes IS NOT NULL

GROUP BY rating_range
ORDER BY average_votes DESC;


-- QUERY 12: COMPARE RATINGS WITH VOTE COUNTS

SELECT
    aggregate_rating,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(votes), 2) AS average_votes,
    SUM(votes) AS total_votes

FROM restaurant_data_cleaned

WHERE aggregate_rating IS NOT NULL
  AND votes IS NOT NULL

GROUP BY aggregate_rating
ORDER BY aggregate_rating DESC;


-- QUERY 13: RANK RESTAURANTS BY VOTES

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    aggregate_rating,
    votes,

    DENSE_RANK() OVER (
        ORDER BY votes DESC
    ) AS vote_rank

FROM restaurant_data_cleaned
ORDER BY vote_rank
LIMIT 20;


-- QUERY 14: CHECK MISSING RATINGS AND VOTES

SELECT
    COUNT(*) AS total_records,
    SUM(aggregate_rating IS NULL) AS missing_ratings,
    SUM(votes IS NULL) AS missing_votes,
    SUM(aggregate_rating = 0) AS unrated_restaurants
FROM restaurant_data_cleaned;


-- QUERY 15: FINAL RESTAURANT RATINGS SUMMARY

SELECT
    COUNT(*) AS total_restaurants,

    ROUND(AVG(aggregate_rating), 2) AS overall_average_rating,

    ROUND(AVG(votes), 2) AS average_votes,

    SUM(votes) AS total_votes,

    MAX(aggregate_rating) AS highest_rating,

    MIN(aggregate_rating) AS lowest_rating,

    MAX(votes) AS highest_votes

FROM restaurant_data_cleaned;


-- ============================================================
-- END OF RESTAURANT RATINGS ANALYSIS
-- ============================================================
