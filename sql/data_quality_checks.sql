
-- =====================================================
-- RESTAURANT DATA ANALYSIS PROJECT
-- SQL FILE : DATABASE SETUP & DATA QUALITY CHECKS
-- Database: restaurant_db
-- Table: restaurant_data_cleaned
-- =====================================================


-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS restaurant_db;


-- 2. SELECT DATABASE
USE restaurant_db;


-- 3. CHECK AVAILABLE TABLES
SHOW TABLES;


-- 4. CHECK TABLE STRUCTURE
DESCRIBE restaurant_data_cleaned;


-- 5. DISPLAY FIRST 10 RECORDS
SELECT *
FROM restaurant_data_cleaned
LIMIT 10;


-- 6. COUNT TOTAL RESTAURANTS
SELECT
    COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned;


-- 7. CHECK DUPLICATE RESTAURANT IDS
SELECT
    `restaurant id`,
    COUNT(*) AS duplicate_count
FROM restaurant_data_cleaned
GROUP BY `restaurant id`
HAVING COUNT(*) > 1;


-- 8. CHECK NULL VALUES
SELECT
    COUNT(*) AS total_records,
    SUM(`restaurant id` IS NULL) AS null_restaurant_id,
    SUM(restaurant_name IS NULL) AS null_restaurant_name,
    SUM(city IS NULL) AS null_city,
    SUM(cuisines IS NULL) AS null_cuisines,
    SUM(aggregate_rating IS NULL) AS null_rating,
    SUM(votes IS NULL) AS null_votes,
    SUM(price_range IS NULL) AS null_price_range
FROM restaurant_data_cleaned;


-- 9. CHECK INVALID RATINGS
SELECT *
FROM restaurant_data_cleaned
WHERE aggregate_rating < 0
   OR aggregate_rating > 5;


-- 10. CHECK NEGATIVE VOTES
SELECT *
FROM restaurant_data_cleaned
WHERE votes < 0;


-- 11. CHECK INVALID PRICE RANGES
SELECT *
FROM restaurant_data_cleaned
WHERE price_range NOT BETWEEN 1 AND 4;


-- 12. CHECK ONLINE DELIVERY AVAILABILITY
SELECT
    has_online_delivery,
    COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned
GROUP BY has_online_delivery;


-- 13. CHECK TABLE BOOKING AVAILABILITY
SELECT
    has_table_booking,
    COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned
GROUP BY has_table_booking;


-- 14. CHECK UNIQUE COUNTRIES
SELECT DISTINCT country_code
FROM restaurant_data_cleaned
ORDER BY country_code;


-- 15. CHECK UNIQUE CITIES
SELECT DISTINCT city
FROM restaurant_data_cleaned
ORDER BY city;


-- 16. CHECK DUPLICATE RESTAURANT NAMES
SELECT
    restaurant_name,
    COUNT(*) AS restaurant_count
FROM restaurant_data_cleaned
GROUP BY restaurant_name
HAVING COUNT(*) > 1
ORDER BY restaurant_count DESC;


-- 17. CHECK UNIQUE CUISINES
SELECT DISTINCT cuisines
FROM restaurant_data_cleaned
ORDER BY cuisines;


-- 18. CHECK RATING DISTRIBUTION
SELECT
    rating_text,
    COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned
GROUP BY rating_text
ORDER BY total_restaurants DESC;


-- 19. CHECK PRICE RANGE DISTRIBUTION
SELECT
    price_range,
    COUNT(*) AS total_restaurants
FROM restaurant_data_cleaned
GROUP BY price_range
ORDER BY price_range;


-- 20. FINAL DATASET SUMMARY
SELECT
    COUNT(*) AS total_restaurants,
    COUNT(DISTINCT city) AS total_cities,
    COUNT(DISTINCT country_code) AS total_countries,
    ROUND(AVG(aggregate_rating), 2) AS average_rating,
    ROUND(AVG(average_cost_for_two), 2) AS average_cost,
    SUM(votes) AS total_votes
FROM restaurant_data_cleaned;


-- =====================================================
-- END OF SQL FILE 01
-- =====================================================
