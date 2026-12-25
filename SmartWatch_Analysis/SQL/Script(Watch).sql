-- create database watch_database;

use watch_database;

select * from Smart_watch_health;

    -- Data Exporation
    -- Find total unique users

SELECT COUNT(DISTINCT `User ID`) AS total_users
FROM Smart_watch_health;
 
  -- Explore activity categories
SELECT DISTINCT `Activity Level`
FROM Smart_watch_health;  

  -- Explore sleep categories
SELECT dISTINCT `Sleep Category`
FROM Smart_watch_health;  

 -- Explore strees categories
 SELECT DISTINCT `Stress Category`
 FROM Smart_watch_health;

  -- Find minimum and maximum heart rate
 SELECT MIN(`Heart Rate (BPM)`) AS min_heart_rate,
	    MAX(`Heart Rate (BPM)`) AS max_heart_rate
 FROM Smart_watch_health;      

  -- Data Quality Vaildation
  -- Purpose: Verify that the data cleaned using python is suitable for analysis.
  
  -- Check missing values
  SELECT *
  FROM Smart_watch_health
  WHERE `Heart Rate (BPM)` IS NULL
  OR `Stress Level` IS NULL
  OR `Sleep Duration (hours)` IS NULL;
  
   -- Check repeated user IDs
SELECT `User ID`, COUNT(*) AS total
FROM Smart_watch_health
GROUP BY `User ID`
HAVING COUNT(*) > 1;

 -- Check unusual or invalid values
 SELECT *
FROM Smart_watch_health
WHERE `Step Count` < 0
OR `Blood Oxygen Level (%)` > 100
OR `Sleep Duration (hours)` > 24
OR `Sleep Duration (hours)` < 0;

  -- KPI Analysis
  -- Purpose: Calcualate the key performance indicators for your Power BI dashboard.
  
  -- 3. KPI ANALYSIS
SELECT
    COUNT(DISTINCT `User ID`) AS total_users,
    ROUND(AVG(`Heart Rate (BPM)`), 2) AS avg_heart_rate,
    ROUND(AVG(`Blood Oxygen Level (%)`), 2) AS avg_oxygen,
    ROUND(AVG(`Step Count`), 2) AS avg_steps,
	ROUND(AVG(`Sleep Duration (hours)`), 2) AS avg_sleep,
    ROUND(AVG(`Stress Level`), 2) AS avg_stress
FROM Smart_watch_health;

  -- Comparative and Relationship Analysis
-- Purpose: Identify relationships between different variables.

-- Relationship between sleep and stress

SELECT `Sleep Category`,
	AVG(`Stress Level`) AS avg_stress
FROM Smart_watch_health
GROUP BY `Sleep Category` ;

  -- Relationship between activity and heart rate
SELECT `Activity Level`,
AVG(`Heart Rate (BPM)`) AS avg_heart_rate
FROM Smart_watch_health
GROUP BY `Activity Level`;

-- Relationship between stress and sleep duration
SELECT `Stress Category`,
     AVG(`Sleep Duration (hours)`) AS avg_sleep
FROM Smart_watch_health
GROUP BY `Stress Category`;
  