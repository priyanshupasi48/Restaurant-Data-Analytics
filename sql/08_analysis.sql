
-- ============================================================
-- PROJECT: RESTAURANT ANALYTICS
-- TASK: RESTAURANT CHAINS ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
--
-- OBJECTIVES:
-- 1. Identify restaurant chains.
-- 2. Find chains with the highest number of outlets.
-- 3. Analyze average ratings of restaurant chains.
-- 4. Analyze popularity using customer votes.
-- 5. Identify highest and lowest rated chains.
-- 6. Analyze chain presence across cities.
-- 7. Compare chain ratings and popularity.
--
-- COMPATIBLE WITH:
-- MySQL 8.0+ AND ONLY_FULL_GROUP_BY
-- ============================================================


-- 01. SELECT DATABASE

USE restaurant_db;


-- 02. CHECK RESTAURANT DATA

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    locality,
    aggregate_rating,
    votes
FROM restaurant_data_cleaned
LIMIT 10;


-- 03. IDENTIFY RESTAURANT NAMES
-- APPEARING MULTIPLE TIMES

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,
    COUNT(*) AS outlet_count

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''

GROUP BY LOWER(TRIM(restaurant_name))

ORDER BY outlet_count DESC

LIMIT 30;


-- 04. IDENTIFY RESTAURANT CHAINS
-- HAVING AT LEAST 2 OUTLETS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,
    COUNT(*) AS total_outlets

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY total_outlets DESC;


-- 05. TOP 20 RESTAURANT CHAINS
-- BASED ON NUMBER OF OUTLETS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,
    COUNT(*) AS total_outlets

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY total_outlets DESC

LIMIT 20;


-- 06. ANALYZE AVERAGE RATINGS
-- OF RESTAURANT CHAINS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    ROUND(AVG(aggregate_rating), 2) AS average_rating,

    ROUND(MIN(aggregate_rating), 2) AS minimum_rating,

    ROUND(MAX(aggregate_rating), 2) AS maximum_rating

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''
  AND aggregate_rating IS NOT NULL

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY average_rating DESC;


-- 07. TOP 20 HIGHEST-RATED RESTAURANT CHAINS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''
  AND aggregate_rating IS NOT NULL

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY average_rating DESC

LIMIT 20;


-- 08. TOP 20 LOWEST-RATED RESTAURANT CHAINS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''
  AND aggregate_rating IS NOT NULL

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY average_rating ASC

LIMIT 20;


-- 09. ANALYZE POPULARITY BASED ON TOTAL VOTES

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    SUM(votes) AS total_votes,

    ROUND(AVG(votes), 0) AS average_votes,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY total_votes DESC

LIMIT 20;


-- 10. IDENTIFY CHAINS WITH HIGHEST
-- AVERAGE VOTES PER OUTLET

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    ROUND(AVG(votes), 0) AS average_votes,

    SUM(votes) AS total_votes

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY average_votes DESC

LIMIT 20;


-- 11. ANALYZE RESTAURANT CHAINS
-- ACROSS DIFFERENT CITIES

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(DISTINCT city) AS cities_present,

    COUNT(*) AS total_outlets,

    GROUP_CONCAT(
        DISTINCT city
        ORDER BY city
        SEPARATOR ', '
    ) AS cities

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''
  AND city IS NOT NULL

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2

ORDER BY cities_present DESC, total_outlets DESC

LIMIT 30;


-- 12. CLASSIFY RESTAURANT CHAINS
-- BY THEIR AVERAGE RATINGS

SELECT
    restaurant_chain,
    total_outlets,
    average_rating,

    CASE
        WHEN average_rating >= 4.5 THEN 'Excellent'
        WHEN average_rating >= 4.0 THEN 'Very Good'
        WHEN average_rating >= 3.5 THEN 'Good'
        WHEN average_rating >= 2.5 THEN 'Average'
        WHEN average_rating > 0 THEN 'Poor'
        ELSE 'Not Rated'
    END AS rating_category

FROM
(
    SELECT
        MIN(TRIM(restaurant_name)) AS restaurant_chain,

        COUNT(*) AS total_outlets,

        ROUND(AVG(aggregate_rating), 2) AS average_rating

    FROM restaurant_data_cleaned

    WHERE restaurant_name IS NOT NULL
      AND TRIM(restaurant_name) <> ''
      AND aggregate_rating IS NOT NULL

    GROUP BY LOWER(TRIM(restaurant_name))

    HAVING COUNT(*) >= 2

) AS chain_analysis

ORDER BY average_rating DESC;


-- 13. COMPARE CHAIN RATINGS
-- WITH OVERALL DATASET AVERAGE

SELECT
    restaurant_chain,
    total_outlets,
    average_rating,

    CASE
        WHEN average_rating > overall_average_rating
            THEN 'Above Overall Average'

        WHEN average_rating < overall_average_rating
            THEN 'Below Overall Average'

        ELSE 'Equal to Overall Average'
    END AS performance_comparison

FROM
(
    SELECT
        MIN(TRIM(restaurant_name)) AS restaurant_chain,

        COUNT(*) AS total_outlets,

        ROUND(AVG(aggregate_rating), 2) AS average_rating,

        (
            SELECT AVG(aggregate_rating)
            FROM restaurant_data_cleaned
            WHERE aggregate_rating IS NOT NULL
        ) AS overall_average_rating

    FROM restaurant_data_cleaned

    WHERE restaurant_name IS NOT NULL
      AND TRIM(restaurant_name) <> ''
      AND aggregate_rating IS NOT NULL

    GROUP BY LOWER(TRIM(restaurant_name))

    HAVING COUNT(*) >= 2

) AS chain_comparison

ORDER BY average_rating DESC;


-- 14. FIND HIGHLY RATED AND POPULAR CHAINS

SELECT
    MIN(TRIM(restaurant_name)) AS restaurant_chain,

    COUNT(*) AS total_outlets,

    ROUND(AVG(aggregate_rating), 2) AS average_rating,

    SUM(votes) AS total_votes,

    ROUND(AVG(votes), 0) AS average_votes

FROM restaurant_data_cleaned

WHERE restaurant_name IS NOT NULL
  AND TRIM(restaurant_name) <> ''
  AND aggregate_rating IS NOT NULL

GROUP BY LOWER(TRIM(restaurant_name))

HAVING COUNT(*) >= 2
   AND AVG(aggregate_rating) >= 4.0

ORDER BY total_votes DESC

LIMIT 20;


-- 15. FIND TOTAL NUMBER OF IDENTIFIED CHAINS

SELECT
    COUNT(*) AS total_unique_restaurant_chains

FROM
(
    SELECT
        LOWER(TRIM(restaurant_name)) AS chain_name

    FROM restaurant_data_cleaned

    WHERE restaurant_name IS NOT NULL
      AND TRIM(restaurant_name) <> ''

    GROUP BY LOWER(TRIM(restaurant_name))

    HAVING COUNT(*) >= 2

) AS identified_chains;


-- ============================================================
-- END OF RESTAURANT CHAINS ANALYSIS
-- ============================================================
