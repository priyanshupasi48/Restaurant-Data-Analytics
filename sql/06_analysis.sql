
-- ============================================================
-- PROJECT: RESTAURANT ANALYTICS
-- TASK: CUISINE COMBINATION ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
--
-- OBJECTIVES:
-- 1. Identify the most common cuisine combinations.
-- 2. Calculate percentage of restaurants by combination.
-- 3. Analyze average ratings of cuisine combinations.
-- 4. Identify highest and lowest rated combinations.
-- 5. Compare cuisine combinations with overall ratings.
-- ============================================================


-- 01. SELECT DATABASE
USE restaurant_db;


-- 02. CHECK TOTAL RECORDS AND DATA
SELECT COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned;

DESCRIBE restaurant_data_cleaned;

SELECT Cuisines, Aggregate_rating
FROM restaurant_data_cleaned
LIMIT 10;


-- 03. IDENTIFY MOST COMMON CUISINE COMBINATIONS
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
GROUP BY TRIM(Cuisines)
ORDER BY restaurant_count DESC
LIMIT 20;


-- 04. PERCENTAGE OF RESTAURANTS BY CUISINE COMBINATION
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM restaurant_data_cleaned
         WHERE Cuisines IS NOT NULL
           AND TRIM(Cuisines) <> ''),
        2
    ) AS restaurant_percentage
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
GROUP BY TRIM(Cuisines)
ORDER BY restaurant_count DESC
LIMIT 20;


-- 05. AVERAGE RATINGS OF CUISINE COMBINATIONS
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(Aggregate_rating), 2) AS average_rating,
    ROUND(MIN(Aggregate_rating), 2) AS minimum_rating,
    ROUND(MAX(Aggregate_rating), 2) AS maximum_rating
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
  AND Aggregate_rating IS NOT NULL
GROUP BY TRIM(Cuisines)
HAVING COUNT(*) >= 5
ORDER BY average_rating DESC;


-- 06. TOP 20 HIGHEST-RATED CUISINE COMBINATIONS
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(Aggregate_rating), 2) AS average_rating
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
  AND Aggregate_rating IS NOT NULL
GROUP BY TRIM(Cuisines)
HAVING COUNT(*) >= 5
ORDER BY average_rating DESC
LIMIT 20;


-- 07. TOP 20 LOWEST-RATED CUISINE COMBINATIONS
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(Aggregate_rating), 2) AS average_rating
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
  AND Aggregate_rating IS NOT NULL
GROUP BY TRIM(Cuisines)
HAVING COUNT(*) >= 5
ORDER BY average_rating ASC
LIMIT 20;


-- 08. CLASSIFY CUISINE COMBINATIONS BY RATING CATEGORY
SELECT
    cuisine_combination,
    restaurant_count,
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
        TRIM(Cuisines) AS cuisine_combination,
        COUNT(*) AS restaurant_count,
        ROUND(AVG(Aggregate_rating), 2) AS average_rating
    FROM restaurant_data_cleaned
    WHERE Cuisines IS NOT NULL
      AND TRIM(Cuisines) <> ''
      AND Aggregate_rating IS NOT NULL
    GROUP BY TRIM(Cuisines)
    HAVING COUNT(*) >= 5
) AS cuisine_analysis
ORDER BY average_rating DESC;


-- 09. POPULAR CUISINE COMBINATIONS WITH HIGH RATINGS
SELECT
    TRIM(Cuisines) AS cuisine_combination,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(Aggregate_rating), 2) AS average_rating,
    ROUND(AVG(Votes), 0) AS average_votes
FROM restaurant_data_cleaned
WHERE Cuisines IS NOT NULL
  AND TRIM(Cuisines) <> ''
  AND Aggregate_rating IS NOT NULL
GROUP BY TRIM(Cuisines)
HAVING COUNT(*) >= 5
   AND AVG(Aggregate_rating) >= 4.0
ORDER BY restaurant_count DESC
LIMIT 20;


-- 10. OVERALL AVERAGE RESTAURANT RATING
SELECT
    ROUND(AVG(Aggregate_rating), 2) AS overall_average_rating
FROM restaurant_data_cleaned
WHERE Aggregate_rating IS NOT NULL;


-- 11. COMPARE CUISINE RATINGS WITH OVERALL AVERAGE
SELECT
    cuisine_combination,
    restaurant_count,
    average_rating,
    CASE
        WHEN average_rating > overall_average_rating
            THEN 'Above Overall Average'
        WHEN average_rating < overall_average_rating
            THEN 'Below Overall Average'
        ELSE 'Equal to Overall Average'
    END AS rating_comparison
FROM
(
    SELECT
        TRIM(Cuisines) AS cuisine_combination,
        COUNT(*) AS restaurant_count,
        ROUND(AVG(Aggregate_rating), 2) AS average_rating,
        (
            SELECT AVG(Aggregate_rating)
            FROM restaurant_data_cleaned
            WHERE Aggregate_rating IS NOT NULL
        ) AS overall_average_rating
    FROM restaurant_data_cleaned
    WHERE Cuisines IS NOT NULL
      AND TRIM(Cuisines) <> ''
      AND Aggregate_rating IS NOT NULL
    GROUP BY TRIM(Cuisines)
    HAVING COUNT(*) >= 5
) AS cuisine_summary
ORDER BY average_rating DESC;


-- ============================================================
-- END OF CUISINE COMBINATION ANALYSIS
-- ============================================================
