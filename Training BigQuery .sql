---> Training Query Bigquery <---


---> Fungsi Select 
SELECT * FROM `bigquery_training.fitness_trackers`


---> Fungsi SQL From
SELECT id, brand_name, color, selling_price
FROM `bigquery_training.fitness_trackers`


---> Fungsi SQL Where
SELECT * FROM `bigquery_training.fitness_trackers`
WHERE rating > 3

SELECT * FROM `bigquery_training.fitness_trackers`
WHERE color = 'Blue'


---> Fungsi SQL And
SELECT id, brand_name, model_name, color, rating
FROM `bigquery_training.fitness_trackers`
WHERE rating > 3 AND color = 'Blue'


---> Fungsi SQL Or
SELECT id, brand_name, model_name, color, rating 
FROM `bigquery_training.fitness_trackers`
WHERE rating > 3 OR color = 'Blue'


---> Fungsi SQL Between
SELECT * FROM `bigquery_training.fitness_trackers`
WHERE id BETWEEN 10 AND 50

SELECT * FROM `bigquery_training.fitness_trackers`
WHERE selling_price BETWEEN 5000 AND 11000


---> Fungsi SQL In
SELECT brand_name, model_name, color
FROM `bigquery_training.fitness_trackers`
WHERE color IN ('Red', 'Green', 'Blue')


---> Fungsi SQL Like
SELECT * FROM `bigquery_training.fitness_trackers`
WHERE brand_name LIKE 'SAM%'

SELECT * FROM `bigquery_training.fitness_trackers`
WHERE brand_name LIKE 'G%'


---> Fungsi SQL Group By
SELECT brand_name, model_name, AVG(selling_price) AS avg_selling_price
FROM `bigquery_training.fitness_trackers`
WHERE brand_name = 'GARMIN'
GROUP BY brand_name, model_name


---> Fungsi SQL Having
SELECT brand_name, model_name, AVG(selling_price) AS avg_selling_price
FROM `bigquery_training.fitness_trackers`
WHERE brand_name = 'APPLE'
GROUP BY brand_name, model_name
HAVING AVG(selling_price) > 30000


---> Fungsi SQL Order By
SELECT brand_name, model_name, AVG(selling_price) AS avg_selling_price
FROM `bigquery_training.fitness_trackers`
WHERE brand_name = 'APPLE'
GROUP BY brand_name, model_name
HAVING AVG(selling_price) > 30000
ORDER BY avg_selling_price DESC


---> Fungsi SQL Aggregate
SELECT SUM(selling_price) AS total_price
FROM `bigquery_training.fitness_trackers`

SELECT MIN(selling_price) AS min_price
FROM `bigquery_training.fitness_trackers`

SELECT MAX(selling_price) AS max_price
FROM `bigquery_training.fitness_trackers`

SELECT AVG(selling_price) AS avg_price
FROM `bigquery_training.fitness_trackers`

SELECT AVG(original_price) AS avg_original_price
FROM `bigquery_training.fitness_trackers`


---> Fungsi SQL Distinct
SELECT DISTINCT brand_name
FROM `bigquery_training.fitness_trackers`

SELECT COUNT(DISTINCT brand_name) AS total_brands
FROM `bigquery_training.fitness_trackers`


---> Fungsi SQL Case When
SELECT brand_name, model_name, average_battery_life_days,
       CASE
            WHEN average_battery_life_days >= 30 THEN 'daya kuat'
            WHEN average_battery_life_days >= 20 THEN 'daya sedang'
            WHEN average_battery_life_days >= 10 THEN 'daya kurang'
            WHEN average_battery_life_days >= 0  THEN 'daya lemah'
       END AS battere_status
FROM `bigquery_training.fitness_trackers`


---> Fungsi SQL Join
SELECT ft.brand_name, ft.model_name, fd.sold
FROM `bigquery_training.fitness_trackers` ft
JOIN `bigquery_training.trackers_detail` fd
ON ft.id = fd.id_model
ORDER BY fd.sold


---> Fungsi SQL Sub Query
SELECT id_model, brand_name, color, sold
FROM `bigquery_training.trackers_detail`
WHERE sold > (
    SELECT AVG(sold)
    FROM `bigquery_training.trackers_detail`
)
ORDER BY sold

SELECT brand_name, model_name, original_price, color
FROM `bigquery_training.fitness_trackers`
WHERE selling_price > (
    SELECT AVG(selling_price)
    FROM `bigquery_training.fitness_trackers`
)
ORDER BY selling_price


---> Fungsi SQL CTE
WITH cte_1 AS (
    SELECT ft.id, ft.brand_name, ft.model_name, ft.color, td.sold
    FROM `bigquery_training.fitness_trackers` ft
    JOIN `bigquery_training.trackers_detail` td
    ON ft.id = td.id_model
)
SELECT brand_name, model_name, sold AS total_sales
FROM cte_1
ORDER BY total_sales DESC


---> Fungsi SQL Windows Function
SELECT brand_name, model_name, sold,
       SUM(sold) OVER (PARTITION BY brand_name) AS as_sum
FROM `bigquery_training.trackers_detail`

SELECT brand_name, model_name, sold,
       RANK() OVER (PARTITION BY brand_name ORDER BY sold DESC) AS ranking
FROM `bigquery_training.trackers_detail`

WITH sales_rank AS (
    SELECT brand_name, model_name, sold,
           DENSE_RANK() OVER (PARTITION BY brand_name ORDER BY sold DESC) AS ranking
    FROM `bigquery_training.trackers_detail`
)
SELECT * FROM sales_rank
WHERE ranking = 1


---> Cara membuat view pada Dbeaver
CREATE OR REPLACE VIEW `bigquery_training.v_tracker_sales_summary` AS
SELECT ft.id, ft.brand_name, ft.model_name, ft.original_price, td.sold
FROM `bigquery_training.fitness_trackers` ft
JOIN `bigquery_training.trackers_detail` td
ON ft.id = td.id_model

