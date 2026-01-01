
# CREATE DATABASE
CREATE DATABASE waste_management;
USE waste_management;

# CREATE TABLE

CREATE TABLE clean_waste_trips (
    trip_id INT AUTO_INCREMENT PRIMARY KEY,
    trip_date DATE,
    area VARCHAR(50),
    vehicle_id VARCHAR(20),
    scheduled_time TIME,
    actual_time TIME,
    delay_minutes INT,
    fuel_consumed DECIMAL(6,2),
    distance_km DECIMAL(6,2),
    on_time_flag TINYINT
);
SELECT COUNT(*) FROM clean_waste_trips;

SELECT * FROM clean_waste_trips LIMIT 5;

DESCRIBE clean_waste_trips;

SELECT COUNT(*) FROM clean_waste_trips;

# Total Trips
 SELECT COUNT(*) AS total_trips
 FROM clean_waste_trips;
 
 # Average Delay
 
SELECT ROUND(AVG(delay_minutes), 2) AS avg_delay
FROM clean_waste_trips;

# On-Time Performance %

SELECT
ROUND(
  SUM(CASE WHEN on_time_status = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
  2
) AS on_time_percentage
FROM clean_waste_trips;

SELECT DISTINCT on_time_status
FROM clean_waste_trips;
# ON-TIME PERCENTAGE QUERY
SELECT
ROUND(
  SUM(CASE WHEN on_time_status = 'ontime' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
  2
) AS on_time_percentage
FROM clean_waste_trips;

# Area-wise On-Time %

SELECT
area,
ROUND(
  SUM(CASE WHEN on_time_status = 'ontime' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
  2
) AS on_time_percentage
FROM clean_waste_trips
GROUP BY area;

# Average Delay by Area

SELECT
area,
ROUND(AVG(delay_minutes), 2) AS avg_delay
FROM clean_waste_trips
GROUP BY area;

# RANK AREAS BY DELAY

SELECT
area,
ROUND(AVG(delay_minutes), 2) AS avg_delay,
RANK() OVER (ORDER BY AVG(delay_minutes) DESC) AS delay_rank
FROM clean_waste_trips
GROUP BY area;

# DAILY PERFORMANCE TREND

SELECT
trip_date,
ROUND(AVG(delay_minutes), 2) AS avg_delay
FROM clean_waste_trips
GROUP BY trip_date
ORDER BY trip_date;

# IDENTIFY PROBLEM AREAS

SELECT
area,
ROUND(AVG(delay_minutes), 2) AS avg_delay
FROM clean_waste_trips
GROUP BY area
HAVING AVG(delay_minutes) > 10;




