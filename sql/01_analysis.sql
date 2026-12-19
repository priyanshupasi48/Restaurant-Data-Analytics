
-- ============================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- TASK: TOP 3 MOST COMMON CUISINES
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
-- ============================================================

USE restaurant_db;


-- QUERY 1: EXPLORE CUISINE DATA

SELECT
    cuisines
FROM restaurant_data_cleaned
WHERE cuisines IS NOT NULL
LIMIT 20;


-- QUERY 2: COUNT TOTAL RESTAURANTS

SELECT
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned;


-- QUERY 3: SPLIT CUISINES INTO INDIVIDUAL CUISINES
-- AND COUNT EACH CUISINE

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
)

SELECT
    cuisine,
    COUNT(DISTINCT restaurant_id) AS restaurant_count
FROM cuisine_split
WHERE cuisine <> ''
GROUP BY cuisine
ORDER BY restaurant_count DESC;


-- QUERY 4: FIND TOP 3 MOST COMMON CUISINES

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
)

SELECT
    cuisine,
    COUNT(DISTINCT restaurant_id) AS restaurant_count
FROM cuisine_split
WHERE cuisine <> ''
GROUP BY cuisine
ORDER BY restaurant_count DESC
LIMIT 3;


-- QUERY 5: CALCULATE TOP 3 CUISINES PERCENTAGE

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
),

cuisine_counts AS
(
    SELECT
        cuisine,
        COUNT(DISTINCT restaurant_id) AS restaurant_count
    FROM cuisine_split
    WHERE cuisine <> ''
    GROUP BY cuisine
),

total_count AS
(
    SELECT COUNT(DISTINCT `restaurant id`) AS total_restaurants
    FROM restaurant_data_cleaned
)

SELECT
    c.cuisine AS Cuisine,
    c.restaurant_count AS `Restaurant Count`,
    ROUND(
        c.restaurant_count * 100.0 / t.total_restaurants,
        2
    ) AS `Percentage (%)`
FROM cuisine_counts c
CROSS JOIN total_count t
ORDER BY c.restaurant_count DESC
LIMIT 3;


-- QUERY 6: RANK ALL CUISINES USING WINDOW FUNCTION

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
),

cuisine_counts AS
(
    SELECT
        cuisine,
        COUNT(DISTINCT restaurant_id) AS restaurant_count
    FROM cuisine_split
    WHERE cuisine <> ''
    GROUP BY cuisine
)

SELECT
    cuisine,
    restaurant_count,
    DENSE_RANK() OVER (
        ORDER BY restaurant_count DESC
    ) AS cuisine_rank
FROM cuisine_counts
ORDER BY cuisine_rank;


-- QUERY 7: FIND THE TOP 3 CUISINES WITH THE HIGHEST
-- NUMBER OF RESTAURANTS USING RANKING

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
),

cuisine_counts AS
(
    SELECT
        cuisine,
        COUNT(DISTINCT restaurant_id) AS restaurant_count
    FROM cuisine_split
    WHERE cuisine <> ''
    GROUP BY cuisine
),

ranked_cuisines AS
(
    SELECT
        cuisine,
        restaurant_count,
        DENSE_RANK() OVER (
            ORDER BY restaurant_count DESC
        ) AS cuisine_rank
    FROM cuisine_counts
)

SELECT *
FROM ranked_cuisines
WHERE cuisine_rank <= 3
ORDER BY cuisine_rank;


-- QUERY 8: ANALYZE AVERAGE RATING OF TOP 3 CUISINES

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
),

top_cuisines AS
(
    SELECT
        cuisine,
        COUNT(DISTINCT restaurant_id) AS restaurant_count
    FROM cuisine_split
    WHERE cuisine <> ''
    GROUP BY cuisine
    ORDER BY restaurant_count DESC
    LIMIT 3
)

SELECT
    tc.cuisine,
    COUNT(DISTINCT r.`restaurant id`) AS restaurant_count,
    ROUND(AVG(r.aggregate_rating), 2) AS average_rating,
    SUM(r.votes) AS total_votes
FROM top_cuisines tc
JOIN cuisine_split cs
    ON tc.cuisine = cs.cuisine
JOIN restaurant_data_cleaned r
    ON cs.restaurant_id = r.`restaurant id`
GROUP BY tc.cuisine
ORDER BY restaurant_count DESC;


-- QUERY 9: FIND MOST POPULAR CUISINE BY TOTAL VOTES

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
)

SELECT
    cs.cuisine,
    COUNT(DISTINCT r.`restaurant id`) AS restaurant_count,
    SUM(r.votes) AS total_votes,
    ROUND(AVG(r.aggregate_rating), 2) AS average_rating
FROM cuisine_split cs
JOIN restaurant_data_cleaned r
    ON cs.restaurant_id = r.`restaurant id`
WHERE cs.cuisine <> ''
GROUP BY cs.cuisine
ORDER BY total_votes DESC
LIMIT 10;


-- QUERY 10: FINAL TOP 3 CUISINE SUMMARY

WITH RECURSIVE cuisine_split AS
(
    SELECT
        `restaurant id` AS restaurant_id,
        TRIM(SUBSTRING_INDEX(cuisines, ',', 1)) AS cuisine,
        CASE
            WHEN cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(cuisines, LOCATE(',', cuisines) + 1))
            ELSE NULL
        END AS remaining_cuisines
    FROM restaurant_data_cleaned
    WHERE cuisines IS NOT NULL
      AND TRIM(cuisines) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining_cuisines, ',', 1)),
        CASE
            WHEN remaining_cuisines LIKE '%,%'
            THEN TRIM(SUBSTRING(
                remaining_cuisines,
                LOCATE(',', remaining_cuisines) + 1
            ))
            ELSE NULL
        END
    FROM cuisine_split
    WHERE remaining_cuisines IS NOT NULL
      AND remaining_cuisines <> ''
),

cuisine_counts AS
(
    SELECT
        cuisine,
        COUNT(DISTINCT restaurant_id) AS restaurant_count
    FROM cuisine_split
    WHERE cuisine <> ''
    GROUP BY cuisine
)

SELECT
    cuisine AS `Top Cuisine`,
    restaurant_count AS `Restaurant Count`
FROM cuisine_counts
ORDER BY restaurant_count DESC
LIMIT 3;


-- ============================================================
-- END OF TOP CUISINES SQL ANALYSIS
-- ============================================================
