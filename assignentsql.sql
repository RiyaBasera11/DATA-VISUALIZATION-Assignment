create database temp;
use temp;
#🗂 Table 1: Date Table
CREATE TABLE Date_Info (
    date_id INT PRIMARY KEY AUTO_INCREMENT,
    formatted_date DATETIME
);

#🌡 Table 2: Temperature Table

CREATE TABLE Temperature_Info (
    temp_id INT PRIMARY KEY AUTO_INCREMENT,
    date_id INT,
    temperature FLOAT,
    apparent_temperature FLOAT,
    FOREIGN KEY (date_id) REFERENCES Date_Info(date_id)
);
#🌡 Table 2: Temperature Table
CREATE TABLE Weather_Condition (
    weather_id INT PRIMARY KEY AUTO_INCREMENT,
    date_id INT,
    summary VARCHAR(100),
    precip_type VARCHAR(50),
    daily_summary TEXT,
    FOREIGN KEY (date_id) REFERENCES Date_Info(date_id)
);
#🌧 Table 3: Weather Condition Table

CREATE TABLE Wind_Info (
    wind_id INT PRIMARY KEY AUTO_INCREMENT,
    date_id INT,
    wind_speed FLOAT,
    wind_bearing FLOAT,
    FOREIGN KEY (date_id) REFERENCES Date_Info(date_id)
);

SELECT COUNT(*) FROM Date_Info;
SELECT COUNT(*) FROM Temperature_Info;
SELECT COUNT(*) FROM Weather_Condition;
SELECT COUNT(*) FROM Wind_Info;
#✅ STEP 2: Tables Join 
SELECT 
    d.formatted_date,
    t.temperature,
    t.apparent_temperature,
    w.summary,
    w.precip_type,
    wi.wind_speed,
    wi.wind_bearing
FROM Date_Info d
JOIN Temperature_Info t ON d.date_id = t.date_id
JOIN Weather_Condition w ON d.date_id = w.date_id
JOIN Wind_Info wi ON d.date_id = wi.date_id;
#view
CREATE OR REPLACE VIEW Final_Weather_Report AS
SELECT 
    d.formatted_date,
    t.temperature,
    t.apparent_temperature,
    w.summary,
    w.precip_type,
    wi.wind_speed,
    wi.wind_bearing
FROM Date_Info d
JOIN Temperature_Info t ON d.date_id = t.date_id
JOIN Weather_Condition w ON d.date_id = w.date_id
JOIN Wind_Info wi ON d.date_id = wi.date_id;
#highest temperature
SELECT * FROM Final_Weather_Report LIMIT 10;
#lowest temperature
SELECT formatted_date, temperature
FROM Final_Weather_Report
ORDER BY temperature DESC
LIMIT 1;
#🌧 Rainy Days
SELECT COUNT(*) 
FROM Final_Weather_Report
WHERE precip_type = 'rain';
#💨 Top 5 Wind Speed

SELECT formatted_date, wind_speed
FROM Final_Weather_Report
WHERE precip_type='rain'
ORDER BY wind_speed DESC
LIMIT 5;

SELECT DISTINCT precip_type FROM final_weather_report WHERE UPPER(precip_type)='RAIN';

SELECT*FROM Final_Weather_Report LIMIT 10;
SELECT formatted_date,wind_speed FROM Final_Weather_Report WHERE precip_type='rain';
SELECT COUNT(*) FROM final_weather_report WHERE precip_type = 'rain';

SELECT formatted_date, wind_speed
FROM Final_Weather_Report
WHERE UPPER(precip_type) = 'RAIN'
ORDER BY wind_speed DESC
LIMIT 5;

-- Get distinct precipitation types where type is 'rain' (case insensitive)
SELECT DISTINCT precip_type 
FROM final_weather_report 
WHERE UPPER(precip_type) = 'RAIN';

-- Get all rain records, limit 10
SELECT * 
FROM Final_Weather_Report 
WHERE precip_type = 'rain' 
LIMIT 10;

-- Count total rain records
SELECT COUNT(*) 
FROM final_weather_report 
WHERE precip_type = 'rain';
SHOW FULL tABLES where TABLE_type="VIEW";
SHOW tables;

select* FROM information_schema.tables

WHERE table_type="VIEW" AND table_schema = 'temp'; 

