-- ============================================================
-- Heart Disease Analysis - Database Setup Script
-- ============================================================

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS heart_disease_db;
USE heart_disease_db;

-- Step 2: Create the main heart disease table
CREATE TABLE IF NOT EXISTS heart_disease (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    age             INT,
    sex             VARCHAR(10),        -- 'Male' / 'Female'
    race            VARCHAR(50),        -- e.g. 'White', 'Black', 'Asian', etc.
    bmi             FLOAT,
    smoking         VARCHAR(5),         -- 'Yes' / 'No'
    alcohol         VARCHAR(5),         -- 'Yes' / 'No'
    stroke          VARCHAR(5),         -- 'Yes' / 'No'
    heart_disease   VARCHAR(5),         -- 'Yes' / 'No'
    physical_health INT,                -- Days of poor physical health in last 30 days
    mental_health   INT,                -- Days of poor mental health in last 30 days
    diff_walking    VARCHAR(5),         -- Difficulty walking: 'Yes' / 'No'
    diabetic        VARCHAR(20),        -- 'Yes', 'No', 'Borderline', 'Yes (during pregnancy)'
    physical_activity VARCHAR(5),       -- 'Yes' / 'No'
    gen_health      VARCHAR(20),        -- 'Excellent', 'Very good', 'Good', 'Fair', 'Poor'
    sleep_time      FLOAT,              -- Hours of sleep per day
    asthma          VARCHAR(5),         -- 'Yes' / 'No'
    kidney_disease  VARCHAR(5),         -- 'Yes' / 'No'
    skin_cancer     VARCHAR(5)          -- 'Yes' / 'No'
);

-- Step 3: (Optional) Load data from CSV if using MySQL local infile
-- LOAD DATA LOCAL INFILE '/path/to/heart_disease.csv'
-- INTO TABLE heart_disease
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- ============================================================
-- Step 4: Useful SQL queries for analysis / verification
-- ============================================================

-- Total record count
SELECT COUNT(*) AS total_records FROM heart_disease;

-- Heart disease prevalence by gender
SELECT sex,
       COUNT(*) AS total,
       SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) AS hd_count,
       ROUND(SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS hd_pct
FROM heart_disease
GROUP BY sex;

-- Heart disease by age group
SELECT
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 44 THEN '30–44'
        WHEN age BETWEEN 45 AND 59 THEN '45–59'
        WHEN age BETWEEN 60 AND 74 THEN '60–74'
        ELSE '75+'
    END AS age_group,
    COUNT(*) AS total,
    SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) AS hd_count
FROM heart_disease
GROUP BY age_group
ORDER BY age_group;

-- Smoking and alcohol impact on heart disease
SELECT smoking, alcohol,
       COUNT(*) AS total,
       SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) AS hd_count
FROM heart_disease
GROUP BY smoking, alcohol
ORDER BY hd_count DESC;

-- Diabetic vs Stroke
SELECT diabetic, stroke,
       COUNT(*) AS total
FROM heart_disease
GROUP BY diabetic, stroke
ORDER BY total DESC;

-- Race-wise heart disease
SELECT race,
       COUNT(*) AS total,
       SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) AS hd_count,
       ROUND(SUM(CASE WHEN heart_disease = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS hd_pct
FROM heart_disease
GROUP BY race
ORDER BY hd_pct DESC;

-- General health vs heart disease
SELECT gen_health, heart_disease, COUNT(*) AS total
FROM heart_disease
GROUP BY gen_health, heart_disease
ORDER BY gen_health;

-- Physical activity vs heart disease
SELECT physical_activity, heart_disease, COUNT(*) AS total
FROM heart_disease
GROUP BY physical_activity, heart_disease;

-- BMI and age vs diabetic
SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    diabetic,
    COUNT(*) AS total
FROM heart_disease
GROUP BY bmi_category, diabetic
ORDER BY bmi_category;

-- People with stroke who also have heart disease and diabetes
SELECT COUNT(*) AS count
FROM heart_disease
WHERE stroke = 'Yes' AND heart_disease = 'Yes' AND diabetic = 'Yes';

-- Other health diseases vs stroke
SELECT asthma, kidney_disease, skin_cancer, stroke, COUNT(*) AS total
FROM heart_disease
GROUP BY asthma, kidney_disease, skin_cancer, stroke
ORDER BY total DESC
LIMIT 20;
