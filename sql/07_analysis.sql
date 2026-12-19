
-- ============================================================
-- PROJECT: RESTAURANT ANALYTICS
-- TASK: GEOGRAPHIC ANALYSIS
-- DATABASE: restaurant_db
-- TABLE: restaurant_data_cleaned
--
-- OBJECTIVES:
-- 1. Analyze restaurant locations.
-- 2. Identify cities with the highest restaurant concentration.
-- 3. Identify geographic clusters.
-- 4. Analyze ratings by geographic area.
-- 5. Identify high-rated and low-rated locations.
-- 6. Calculate distance from geographic center.
-- ============================================================


-- 01. SELECT DATABASE

USE restaurant_db;


-- 02. CHECK TOTAL RECORDS

SELECT COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned;


-- 03. PREVIEW RESTAURANT LOCATION DATA

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    locality,
    latitude,
    longitude,
    aggregate_rating
FROM restaurant_data_cleaned
LIMIT 10;


-- 04. CHECK MISSING AND INVALID COORDINATES

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN latitude IS NULL
              OR longitude IS NULL
            THEN 1 ELSE 0
        END
    ) AS missing_coordinates,

    SUM(
        CASE
            WHEN latitude NOT BETWEEN -90 AND 90
              OR longitude NOT BETWEEN -180 AND 180
            THEN 1 ELSE 0
        END
    ) AS invalid_coordinates,

    SUM(
        CASE
            WHEN latitude = 0
              OR longitude = 0
            THEN 1 ELSE 0
        END
    ) AS zero_coordinates

FROM restaurant_data_cleaned;


-- 05. GET RESTAURANT LOCATIONS FOR MAP VISUALIZATION

SELECT
    `restaurant id`,
    restaurant_name,
    city,
    locality,
    latitude,
    longitude,
    aggregate_rating,
    votes

FROM restaurant_data_cleaned

WHERE latitude IS NOT NULL
  AND longitude IS NOT NULL
  AND latitude BETWEEN -90 AND 90
  AND longitude BETWEEN -180 AND 180
  AND latitude <> 0
  AND longitude <> 0;


-- 06. IDENTIFY CITIES WITH HIGHEST NUMBER
-- OF RESTAURANTS

SELECT
    city,

    COUNT(*) AS restaurant_count,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE city IS NOT NULL
  AND TRIM(city) <> ''

GROUP BY city

ORDER BY restaurant_count DESC

LIMIT 20;


-- 07. IDENTIFY LOCALITIES WITH HIGHEST
-- RESTAURANT CONCENTRATION

SELECT
    city,
    locality,

    COUNT(*) AS restaurant_count,

    ROUND(AVG(latitude), 6) AS average_latitude,

    ROUND(AVG(longitude), 6) AS average_longitude

FROM restaurant_data_cleaned

WHERE locality IS NOT NULL
  AND TRIM(locality) <> ''
  AND latitude IS NOT NULL
  AND longitude IS NOT NULL
  AND latitude BETWEEN -90 AND 90
  AND longitude BETWEEN -180 AND 180
  AND latitude <> 0
  AND longitude <> 0

GROUP BY city, locality

ORDER BY restaurant_count DESC

LIMIT 20;


-- 08. IDENTIFY GEOGRAPHIC CLUSTERS
-- USING LATITUDE AND LONGITUDE

SELECT
    ROUND(latitude, 2) AS latitude_cluster,

    ROUND(longitude, 2) AS longitude_cluster,

    COUNT(*) AS restaurant_count,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE latitude IS NOT NULL
  AND longitude IS NOT NULL
  AND latitude BETWEEN -90 AND 90
  AND longitude BETWEEN -180 AND 180
  AND latitude <> 0
  AND longitude <> 0

GROUP BY
    ROUND(latitude, 2),
    ROUND(longitude, 2)

HAVING COUNT(*) >= 5

ORDER BY restaurant_count DESC

LIMIT 30;


-- 09. RESTAURANT DISTRIBUTION BY CITY
-- AND LOCALITY

SELECT
    city,
    locality,

    COUNT(*) AS total_restaurants,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY city),
        2
    ) AS locality_percentage

FROM restaurant_data_cleaned

WHERE city IS NOT NULL
  AND locality IS NOT NULL

GROUP BY city, locality

ORDER BY total_restaurants DESC

LIMIT 30;


-- 10. IDENTIFY HIGH-RATED GEOGRAPHIC AREAS

SELECT
    city,
    locality,

    COUNT(*) AS restaurant_count,

    ROUND(AVG(aggregate_rating), 2) AS average_rating,

    ROUND(AVG(votes), 0) AS average_votes

FROM restaurant_data_cleaned

WHERE city IS NOT NULL
  AND locality IS NOT NULL
  AND aggregate_rating IS NOT NULL

GROUP BY city, locality

HAVING COUNT(*) >= 5

ORDER BY average_rating DESC

LIMIT 20;


-- 11. IDENTIFY LOW-RATED GEOGRAPHIC AREAS

SELECT
    city,
    locality,

    COUNT(*) AS restaurant_count,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE city IS NOT NULL
  AND locality IS NOT NULL
  AND aggregate_rating IS NOT NULL

GROUP BY city, locality

HAVING COUNT(*) >= 5

ORDER BY average_rating ASC

LIMIT 20;


-- 12. ANALYZE RESTAURANTS BY RATING CATEGORY
-- AND CITY

SELECT
    city,

    COUNT(*) AS total_restaurants,

    SUM(
        CASE
            WHEN aggregate_rating >= 4.0
            THEN 1 ELSE 0
        END
    ) AS highly_rated_restaurants,

    SUM(
        CASE
            WHEN aggregate_rating < 2.5
             AND aggregate_rating > 0
            THEN 1 ELSE 0
        END
    ) AS low_rated_restaurants,

    ROUND(AVG(aggregate_rating), 2) AS average_rating

FROM restaurant_data_cleaned

WHERE city IS NOT NULL
  AND aggregate_rating IS NOT NULL

GROUP BY city

ORDER BY total_restaurants DESC;


-- 13. CALCULATE GEOGRAPHIC CENTER AND
-- FIND NEAREST RESTAURANTS TO THAT CENTER

WITH geographic_center AS
(
    SELECT
        AVG(latitude) AS center_latitude,
        AVG(longitude) AS center_longitude

    FROM restaurant_data_cleaned

    WHERE latitude IS NOT NULL
      AND longitude IS NOT NULL
      AND latitude BETWEEN -90 AND 90
      AND longitude BETWEEN -180 AND 180
      AND latitude <> 0
      AND longitude <> 0
)

SELECT
    r.`restaurant id`,
    r.restaurant_name,
    r.city,
    r.locality,
    r.latitude,
    r.longitude,

    ROUND(
        ST_Distance_Sphere(
            POINT(r.longitude, r.latitude),
            POINT(
                g.center_longitude,
                g.center_latitude
            )
        ),
        2
    ) AS distance_from_center_meters

FROM restaurant_data_cleaned r

CROSS JOIN geographic_center g

WHERE r.latitude IS NOT NULL
  AND r.longitude IS NOT NULL
  AND r.latitude BETWEEN -90 AND 90
  AND r.longitude BETWEEN -180 AND 180
  AND r.latitude <> 0
  AND r.longitude <> 0

ORDER BY distance_from_center_meters ASC

LIMIT 20;


-- ============================================================
-- END OF GEOGRAPHIC ANALYSIS
-- ============================================================
