
-- ============================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- TASK : ONLINE DELIVERY ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
-- ============================================================

USE restaurant_db;


-- QUERY 1: EXPLORE ONLINE DELIVERY VALUES

SELECT DISTINCT
    has_online_delivery
FROM restaurant_data_cleaned;


-- QUERY 2: COUNT RESTAURANTS WITH AND WITHOUT ONLINE DELIVERY

SELECT
    has_online_delivery,
    COUNT(DISTINCT `restaurant id`) AS total_restaurants
FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL
GROUP BY has_online_delivery
ORDER BY has_online_delivery;


-- QUERY 3: CALCULATE PERCENTAGE OF RESTAURANTS
-- OFFERING ONLINE DELIVERY

SELECT
    has_online_delivery,
    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        (
            SELECT COUNT(DISTINCT `restaurant id`)
            FROM restaurant_data_cleaned
            WHERE has_online_delivery IS NOT NULL
        ),
        2
    ) AS percentage

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL
GROUP BY has_online_delivery;


-- QUERY 4: CALCULATE OVERALL ONLINE DELIVERY PERCENTAGE

SELECT
    COUNT(DISTINCT CASE
        WHEN has_online_delivery = 'Yes'
        THEN `restaurant id`
    END) AS delivery_restaurants,

    COUNT(DISTINCT `restaurant id`) AS total_restaurants,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN has_online_delivery = 'Yes'
            THEN `restaurant id`
        END) * 100.0 /
        COUNT(DISTINCT `restaurant id`),
        2
    ) AS online_delivery_percentage

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL;


-- QUERY 5: CALCULATE AVERAGE RATING
-- WITH AND WITHOUT ONLINE DELIVERY

SELECT
    has_online_delivery,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL
  AND aggregate_rating IS NOT NULL
GROUP BY has_online_delivery
ORDER BY has_online_delivery;


-- QUERY 6: COMPARE ONLINE DELIVERY AND
-- NON-DELIVERY RESTAURANT RATINGS

SELECT
    ROUND(AVG(
        CASE
            WHEN has_online_delivery = 'Yes'
            THEN aggregate_rating
        END
    ), 2) AS delivery_average_rating,

    ROUND(AVG(
        CASE
            WHEN has_online_delivery = 'No'
            THEN aggregate_rating
        END
    ), 2) AS non_delivery_average_rating,

    ROUND(
        AVG(CASE
            WHEN has_online_delivery = 'Yes'
            THEN aggregate_rating
        END)
        -
        AVG(CASE
            WHEN has_online_delivery = 'No'
            THEN aggregate_rating
        END),
        2
    ) AS rating_difference

FROM restaurant_data_cleaned
WHERE aggregate_rating IS NOT NULL;


-- QUERY 7: COMPARE TOTAL VOTES
-- BETWEEN DELIVERY AND NON-DELIVERY RESTAURANTS

SELECT
    has_online_delivery,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    SUM(votes) AS total_votes,

    ROUND(AVG(votes), 2) AS average_votes

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL
GROUP BY has_online_delivery
ORDER BY total_votes DESC;


-- QUERY 8: ONLINE DELIVERY AVAILABILITY
-- ACROSS DIFFERENT PRICE RANGES

SELECT
    price_range,
    has_online_delivery,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        SUM(COUNT(DISTINCT `restaurant id`)) OVER (
            PARTITION BY price_range
        ),
        2
    ) AS percentage

FROM restaurant_data_cleaned
WHERE price_range IS NOT NULL
  AND has_online_delivery IS NOT NULL

GROUP BY price_range, has_online_delivery
ORDER BY price_range, has_online_delivery;


-- QUERY 9: ONLINE DELIVERY AVAILABILITY BY CITY

SELECT
    city,

    COUNT(DISTINCT `restaurant id`) AS total_restaurants,

    COUNT(DISTINCT CASE
        WHEN has_online_delivery = 'Yes'
        THEN `restaurant id`
    END) AS delivery_restaurants,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN has_online_delivery = 'Yes'
            THEN `restaurant id`
        END) * 100.0 /
        COUNT(DISTINCT `restaurant id`),
        2
    ) AS delivery_percentage

FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND has_online_delivery IS NOT NULL

GROUP BY city
HAVING COUNT(DISTINCT `restaurant id`) >= 10
ORDER BY delivery_percentage DESC;


-- QUERY 10: FIND TOP 10 CITIES
-- WITH HIGHEST ONLINE DELIVERY AVAILABILITY

SELECT
    city,

    COUNT(DISTINCT CASE
        WHEN has_online_delivery = 'Yes'
        THEN `restaurant id`
    END) AS delivery_restaurants,

    COUNT(DISTINCT `restaurant id`) AS total_restaurants,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN has_online_delivery = 'Yes'
            THEN `restaurant id`
        END) * 100.0 /
        COUNT(DISTINCT `restaurant id`),
        2
    ) AS delivery_percentage

FROM restaurant_data_cleaned
WHERE city IS NOT NULL
  AND has_online_delivery IS NOT NULL

GROUP BY city
HAVING COUNT(DISTINCT `restaurant id`) >= 10
ORDER BY delivery_percentage DESC
LIMIT 10;


-- QUERY 11: ONLINE DELIVERY VS RATING CATEGORY

SELECT
    has_online_delivery,
    rating_text,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL
  AND rating_text IS NOT NULL

GROUP BY has_online_delivery, rating_text
ORDER BY has_online_delivery, restaurant_count DESC;


-- QUERY 12: RANK DELIVERY STATUS
-- BY AVERAGE RESTAURANT RATING

WITH delivery_analysis AS
(
    SELECT
        has_online_delivery,

        COUNT(DISTINCT `restaurant id`) AS restaurant_count,

        ROUND(AVG(aggregate_rating), 2) AS average_rating

    FROM restaurant_data_cleaned
    WHERE has_online_delivery IS NOT NULL
      AND aggregate_rating IS NOT NULL

    GROUP BY has_online_delivery
)

SELECT
    has_online_delivery,
    restaurant_count,
    average_rating,

    DENSE_RANK() OVER (
        ORDER BY average_rating DESC
    ) AS rating_rank

FROM delivery_analysis
ORDER BY rating_rank;


-- QUERY 13: CHECK MISSING ONLINE DELIVERY VALUES

SELECT
    COUNT(*) AS total_records,

    SUM(has_online_delivery IS NULL) AS missing_delivery_values,

    SUM(has_online_delivery IS NOT NULL) AS available_delivery_values

FROM restaurant_data_cleaned;


-- QUERY 14: FINAL ONLINE DELIVERY SUMMARY

SELECT
    has_online_delivery,

    COUNT(DISTINCT `restaurant id`) AS restaurant_count,

    ROUND(
        COUNT(DISTINCT `restaurant id`) * 100.0 /
        (
            SELECT COUNT(DISTINCT `restaurant id`)
            FROM restaurant_data_cleaned
            WHERE has_online_delivery IS NOT NULL
        ),
        2
    ) AS delivery_percentage,

    ROUND(AVG(aggregate_rating), 2) AS average_rating,

    ROUND(AVG(votes), 2) AS average_votes

FROM restaurant_data_cleaned
WHERE has_online_delivery IS NOT NULL

GROUP BY has_online_delivery
ORDER BY has_online_delivery;


-- ============================================================
-- END OF ONLINE DELIVERY ANALYSIS
-- ============================================================
