CREATE DATABASE Egypt_Trains_2025
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE Egypt_Trains_2025;

CREATE TABLE raw_egypt_trains_2025 (
    Trip_ID VARCHAR(100),
    Date VARCHAR(100),
    Year VARCHAR(100),
    Train_Number VARCHAR(100),
    Train_Type VARCHAR(100),
    Route_Name VARCHAR(100),
    Carriages_Count VARCHAR(100),
    Seats_Per_Carriage VARCHAR(100),
    Train_Capacity VARCHAR(100),
    Station_Sequence VARCHAR(100),
    Station_Name VARCHAR(100),
    Governorate VARCHAR(100),
    Scheduled_Arrival VARCHAR(100),
    Actual_Arrival VARCHAR(100),
    Dwell_Time_Minutes VARCHAR(100),
    Scheduled_Departure VARCHAR(100),
    Actual_Departure VARCHAR(100),
    Distance_KM VARCHAR(100),
    Delay_Minutes VARCHAR(100),
    Delay_Reason VARCHAR(100),
    Is_Delayed VARCHAR(100),
    Weather VARCHAR(100),
    Passengers_Count VARCHAR(100),
    Ticket_Price_EGP VARCHAR(100),
    Fuel_Consumption_Liters VARCHAR(100)
);
select * from raw_egypt_trains_2025 ;
DESCRIBE raw_egypt_trains_2025;
-- ================================  overall check
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Trip_ID) AS Unique_Trips,
    COUNT(DISTINCT Date) AS Raw_Distinct_Dates
FROM raw_egypt_trains_2025;
-- ============================= New table for preprocessing
CREATE TABLE stg_egypt_trains_2025
LIKE raw_egypt_trains_2025;
INSERT INTO stg_egypt_trains_2025
SELECT *
FROM raw_egypt_trains_2025;

SELECT
    (SELECT COUNT(*) FROM raw_egypt_trains_2025) AS Raw_Rows,
    (SELECT COUNT(*) FROM stg_egypt_trains_2025) AS Staging_Rows;
-- ============================ Check Missing in all columns
SELECT 'Trip_ID' AS Column_Name,
       SUM(Trip_ID IS NULL OR TRIM(CAST(Trip_ID AS CHAR)) = '') AS Missing_Values
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Date',
       SUM(Date IS NULL OR TRIM(CAST(Date AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Year',
       SUM(Year IS NULL OR TRIM(CAST(Year AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Train_Number',
       SUM(Train_Number IS NULL OR TRIM(CAST(Train_Number AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Train_Type',
       SUM(Train_Type IS NULL OR TRIM(CAST(Train_Type AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Route_Name',
       SUM(Route_Name IS NULL OR TRIM(CAST(Route_Name AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Carriages_Count',
       SUM(Carriages_Count IS NULL OR TRIM(CAST(Carriages_Count AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Seats_Per_Carriage',
       SUM(Seats_Per_Carriage IS NULL OR TRIM(CAST(Seats_Per_Carriage AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Train_Capacity',
       SUM(Train_Capacity IS NULL OR TRIM(CAST(Train_Capacity AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Station_Sequence',
       SUM(Station_Sequence IS NULL OR TRIM(CAST(Station_Sequence AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Station_Name',
       SUM(Station_Name IS NULL OR TRIM(CAST(Station_Name AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Governorate',
       SUM(Governorate IS NULL OR TRIM(CAST(Governorate AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Scheduled_Arrival',
       SUM(Scheduled_Arrival IS NULL OR TRIM(CAST(Scheduled_Arrival AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Actual_Arrival',
       SUM(Actual_Arrival IS NULL OR TRIM(CAST(Actual_Arrival AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Dwell_Time_Minutes',
       SUM(Dwell_Time_Minutes IS NULL OR TRIM(CAST(Dwell_Time_Minutes AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Scheduled_Departure',
       SUM(Scheduled_Departure IS NULL OR TRIM(CAST(Scheduled_Departure AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Actual_Departure',
       SUM(Actual_Departure IS NULL OR TRIM(CAST(Actual_Departure AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Distance_KM',
       SUM(Distance_KM IS NULL OR TRIM(CAST(Distance_KM AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Delay_Minutes',
       SUM(Delay_Minutes IS NULL OR TRIM(CAST(Delay_Minutes AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Delay_Reason',
       SUM(Delay_Reason IS NULL OR TRIM(CAST(Delay_Reason AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Is_Delayed',
       SUM(Is_Delayed IS NULL OR TRIM(CAST(Is_Delayed AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Weather',
       SUM(Weather IS NULL OR TRIM(CAST(Weather AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Passengers_Count',
       SUM(Passengers_Count IS NULL OR TRIM(CAST(Passengers_Count AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Ticket_Price_EGP',
       SUM(Ticket_Price_EGP IS NULL OR TRIM(CAST(Ticket_Price_EGP AS CHAR)) = '')
FROM raw_egypt_trains_2025
UNION ALL
SELECT 'Fuel_Consumption_Liters',
       SUM(Fuel_Consumption_Liters IS NULL OR TRIM(CAST(Fuel_Consumption_Liters AS CHAR)) = '')
FROM raw_egypt_trains_2025;
-- =============================== Distinct Values for each column
SELECT
    COUNT(DISTINCT Trip_ID) AS Trip_ID_Distinct,
    COUNT(DISTINCT Date) AS Date_Distinct,
    COUNT(DISTINCT Year) AS Year_Distinct,
    COUNT(DISTINCT Train_Number) AS Train_Number_Distinct,
    COUNT(DISTINCT Train_Type) AS Train_Type_Distinct,
    COUNT(DISTINCT Route_Name) AS Route_Name_Distinct,
    COUNT(DISTINCT Carriages_Count) AS Carriages_Distinct,
    COUNT(DISTINCT Seats_Per_Carriage) AS Seats_Distinct,
    COUNT(DISTINCT Train_Capacity) AS Capacity_Distinct,
    COUNT(DISTINCT Station_Sequence) AS Sequence_Distinct,
    COUNT(DISTINCT Station_Name) AS Station_Distinct,
    COUNT(DISTINCT Governorate) AS Governorate_Distinct,
    COUNT(DISTINCT Scheduled_Arrival) AS Scheduled_Arrival_Distinct,
    COUNT(DISTINCT Actual_Arrival) AS Actual_Arrival_Distinct,
    COUNT(DISTINCT Dwell_Time_Minutes) AS Dwell_Distinct,
    COUNT(DISTINCT Scheduled_Departure) AS Scheduled_Departure_Distinct,
    COUNT(DISTINCT Actual_Departure) AS Actual_Departure_Distinct,
    COUNT(DISTINCT Distance_KM) AS Distance_Distinct,
    COUNT(DISTINCT Delay_Minutes) AS Delay_Distinct,
    COUNT(DISTINCT Delay_Reason) AS Delay_Reason_Distinct,
    COUNT(DISTINCT Is_Delayed) AS Is_Delayed_Distinct,
    COUNT(DISTINCT Weather) AS Weather_Distinct,
    COUNT(DISTINCT Passengers_Count) AS Passengers_Distinct,
    COUNT(DISTINCT Ticket_Price_EGP) AS Ticket_Price_Distinct,
    COUNT(DISTINCT Fuel_Consumption_Liters) AS Fuel_Distinct
FROM stg_egypt_trains_2025;
-- ======================================== Date Coulmn ================================ 1
-- ======= Check
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Date IS NULL OR TRIM(Date) = '') AS Missing_Values,
    SUM(TRIM(Date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$') AS YYYY_MM_DD,
    SUM(TRIM(Date) REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$') AS DD_MM_YYYY,
    SUM(CASE
            WHEN TRIM(Date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
                 AND DATE_FORMAT(
                     STR_TO_DATE(TRIM(Date), '%Y-%m-%d'),
                     '%Y-%m-%d') = TRIM(Date)
            THEN 0
            WHEN TRIM(Date) REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
                 AND DATE_FORMAT(
                     STR_TO_DATE(TRIM(Date), '%d/%m/%Y'),
                     '%d/%m/%Y') = TRIM(Date)
            THEN 0
            ELSE 1
        END) AS Invalid_Dates
FROM raw_egypt_trains_2025;
-- =============== Update 
UPDATE stg_egypt_trains_2025
SET Date = CASE
    WHEN TRIM(Date) REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
    THEN DATE_FORMAT(
        STR_TO_DATE(TRIM(Date), '%d/%m/%Y'),'%Y-%m-%d')
    ELSE TRIM(Date)
END
WHERE Date IS NOT NULL;
-- =================
select Date from stg_egypt_trains_2025;
select Date from raw_egypt_trains_2025;
-- =============================== Station_Name ======================================================= 2
-- ========== before
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Station_Name IS NULL OR TRIM(Station_Name) = '') AS Missing,
    ROUND(
        SUM(Station_Name IS NULL OR TRIM(Station_Name) = '') * 100.0 / COUNT(*), 2
    ) AS Missing_Percentage,
    SUM(Station_Name <> TRIM(Station_Name)) AS Extra_Spaces,
    SUM(TRIM(Station_Name) IN ('القاهره', 'الجيزه', 'اسيوط', 'الاسكندريه')) AS Inconsistent_Names,
    COUNT(DISTINCT TRIM(Station_Name)) AS Unique_Stations
FROM raw_egypt_trains_2025;
-- =========== Update 
UPDATE stg_egypt_trains_2025
SET Station_Name =
    CASE
        WHEN Station_Name IS NULL OR TRIM(Station_Name) = '' THEN
            CASE
                WHEN Route_Name = 'القاهرة - أسوان' THEN
                    CASE Station_Sequence
                        WHEN '1' THEN 'القاهرة'
                        WHEN '2' THEN 'الجيزة'
                        WHEN '3' THEN 'بني سويف'
                        WHEN '4' THEN 'المنيا'
                        WHEN '5' THEN 'أسيوط'
                        WHEN '6' THEN 'سوهاج'
                        WHEN '7' THEN 'قنا'
                        WHEN '8' THEN 'الأقصر'
                        WHEN '9' THEN 'أسوان'
                    END
                WHEN Route_Name = 'القاهرة - سوهاج' THEN
                    CASE Station_Sequence
                        WHEN '1' THEN 'القاهرة'
                        WHEN '2' THEN 'الجيزة'
                        WHEN '3' THEN 'بني سويف'
                        WHEN '4' THEN 'المنيا'
                        WHEN '5' THEN 'أسيوط'
                        WHEN '6' THEN 'سوهاج'
                    END
                WHEN Route_Name = 'القاهرة - الإسكندرية' THEN
                    CASE Station_Sequence
                        WHEN '1' THEN 'القاهرة'
                        WHEN '2' THEN 'بنها'
                        WHEN '3' THEN 'طنطا'
                        WHEN '4' THEN 'دمنهور'
                        WHEN '5' THEN 'سيدي جابر'
                        WHEN '6' THEN 'الإسكندرية'
                    END
            END
        WHEN TRIM(Station_Name) IN ('القاهره') THEN 'القاهرة'
        WHEN TRIM(Station_Name) IN ('الجيزه') THEN 'الجيزة'
        WHEN TRIM(Station_Name) IN ('اسيوط') THEN 'أسيوط'
        WHEN TRIM(Station_Name) IN ('الاسكندريه') THEN 'الإسكندرية'
        ELSE TRIM(Station_Name)
    END;
-- ============== After
SELECT
    SUM(Station_Name IS NULL OR TRIM(Station_Name) = '') AS Missing_Values,
    SUM(Station_Name <> TRIM(Station_Name)) AS Extra_Spaces,
    COUNT(DISTINCT Station_Name) AS Unique_Stations
FROM stg_egypt_trains_2025;
-- ===================================== Scheduled_Arrival ==============================
SELECT
    Scheduled_Arrival AS Before_Conversion,
    CAST(Scheduled_Arrival AS TIME) AS After_Conversion
FROM raw_egypt_trains_2025
LIMIT 20;
-- ===========
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Scheduled_Arrival TIME;
-- ===================================== Actual_Arrival MODIFY ========================
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Actual_Arrival TIME;
-- ============================== Actual_Departure MODIFY =============================
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Actual_Departure TIME;
-- ============================== Scheduled_Departure MODIFY ===========================
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Scheduled_Departure TIME;
-- ========================== Distance_KM coulmn
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Distance_KM INT;
-- ==============
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Distance_KM IS NULL) AS Missing_Values,
    SUM(Distance_KM < 0) AS Negative_Values,
    MIN(Distance_KM) AS Minimum_Distance,
    MAX(Distance_KM) AS Maximum_Distance,
    ROUND(AVG(Distance_KM),2) AS Average_Distance,
    ROUND(STDDEV(Distance_KM),2) AS Standard_Deviation
FROM stg_egypt_trains_2025;
-- ============================= Delay_Reason ================================================================== 3
-- =========== relation between Is_Delayed & Reason (Missing = 4468 = 3704(known) + 764 (unknown))
SELECT
    Is_Delayed,
    TRIM(Delay_Reason) AS Delay_Reason,
    COUNT(*) AS Records
FROM raw_egypt_trains_2025
GROUP BY Is_Delayed, TRIM(Delay_Reason)
ORDER BY Is_Delayed, Records DESC;
-- ========================= check other stations
SELECT
    s.Trip_ID,
    s.Station_Name AS Missing_Station,
    s.Delay_Minutes,
    r.Known_Reason,
    r.Known_Stations
FROM raw_egypt_trains_2025 s
JOIN (
    SELECT
        Trip_ID,
        MIN(TRIM(Delay_Reason)) AS Known_Reason,
        GROUP_CONCAT(
            DISTINCT Station_Name
            ORDER BY Station_Sequence
            SEPARATOR ', '
        ) AS Known_Stations
    FROM raw_egypt_trains_2025
    WHERE Delay_Reason IS NOT NULL
      AND TRIM(Delay_Reason) <> ''
    GROUP BY Trip_ID
    HAVING COUNT(DISTINCT TRIM(Delay_Reason)) = 1
) r ON s.Trip_ID = r.Trip_ID
WHERE s.Is_Delayed = 1
  AND (s.Delay_Reason IS NULL OR TRIM(s.Delay_Reason) = '');
-- ============== Update 
UPDATE stg_egypt_trains_2025 s
LEFT JOIN (
    SELECT
        Trip_ID,
        MIN(TRIM(Delay_Reason)) AS Known_Reason
    FROM raw_egypt_trains_2025
    WHERE Delay_Reason IS NOT NULL
      AND TRIM(Delay_Reason) <> ''
    GROUP BY Trip_ID
    HAVING COUNT(DISTINCT TRIM(Delay_Reason)) = 1
) r ON s.Trip_ID = r.Trip_ID
SET s.Delay_Reason = CASE
    WHEN TRIM(CAST(s.Is_Delayed AS CHAR)) = '0'
        THEN 'مواعيد منتظمة'
    ELSE r.Known_Reason
END
WHERE (s.Delay_Reason IS NULL OR TRIM(s.Delay_Reason) = '')
  AND (
      TRIM(CAST(s.Is_Delayed AS CHAR)) = '0'
      OR r.Known_Reason IS NOT NULL
  );
-- ===================== Check Missing After
SELECT
    COUNT(*) AS Remaining_Missing
FROM stg_egypt_trains_2025
WHERE Delay_Reason IS NULL
   OR TRIM(Delay_Reason) = '';
-- ==========================  Weather Coulmn ==========================================
-- ========= before
SELECT
    COUNT(*) AS Missing_Values
FROM raw_egypt_trains_2025
WHERE Weather IS NULL
   OR TRIM(Weather) = '';
-- =============== check other stations
SELECT
    s.Trip_ID,
    s.Station_Name AS Missing_Station,
    r.Known_Weather,
    r.Known_Stations
FROM raw_egypt_trains_2025 s
JOIN (
    SELECT
        Trip_ID,
        MIN(TRIM(Weather)) AS Known_Weather,
        GROUP_CONCAT(
            DISTINCT Station_Name
            ORDER BY Station_Sequence
            SEPARATOR ', '
        ) AS Known_Stations
    FROM raw_egypt_trains_2025
    WHERE Weather IS NOT NULL
      AND TRIM(Weather) <> ''
    GROUP BY Trip_ID
    HAVING COUNT(DISTINCT TRIM(Weather)) = 1
) r ON s.Trip_ID = r.Trip_ID
WHERE s.Weather IS NULL
   OR TRIM(s.Weather) = '';
-- ======================= update
UPDATE stg_egypt_trains_2025 s
JOIN (
    SELECT
        Trip_ID,
        MIN(TRIM(Weather)) AS Known_Weather
    FROM raw_egypt_trains_2025
    WHERE Weather IS NOT NULL
      AND TRIM(Weather) <> ''
    GROUP BY Trip_ID
    HAVING COUNT(DISTINCT TRIM(Weather)) = 1
) r ON s.Trip_ID = r.Trip_ID
SET s.Weather = r.Known_Weather
WHERE s.Weather IS NULL
   OR TRIM(s.Weather) = '';
-- ================== validation
SELECT
    COUNT(*) AS Remaining_Missing
FROM stg_egypt_trains_2025
WHERE Weather IS NULL
   OR TRIM(Weather) = '';
-- ========================= Passengers_Count =============================
ALTER TABLE stg_egypt_trains_2025
MODIFY COLUMN Passengers_Count INT;
-- ================  stable outlier with diff. capacities = 427
SELECT
    Trip_ID,
    Station_Name,
    Train_Capacity,
    Passengers_Count,
    Passengers_Count - Train_Capacity AS Excess_Passengers
FROM stg_egypt_trains_2025
WHERE Passengers_Count > Train_Capacity
ORDER BY Excess_Passengers DESC
LIMIT 20;
-- ===================== stable outlier = 427 ???
SELECT
    Passengers_Count - Train_Capacity AS Excess_Passengers,
    COUNT(*) AS Records_Count
FROM stg_egypt_trains_2025
WHERE Passengers_Count > Train_Capacity
GROUP BY Passengers_Count - Train_Capacity
ORDER BY Records_Count DESC;
-- ===========

-- ================================ Ticket_Price_EGP ===================================
-- ===================before
SELECT
    COUNT(*) AS Total_Records,
    SUM(
        Ticket_Price_EGP IS NULL
        OR TRIM(Ticket_Price_EGP) = ''
    ) AS Missing_Values,
    SUM(
        TRIM(Ticket_Price_EGP) <> ''
        AND CAST(Ticket_Price_EGP AS DECIMAL(10,2)) = 9999
    ) AS Suspicious_Prices,
    SUM(
        TRIM(Ticket_Price_EGP) <> ''
        AND CAST(Ticket_Price_EGP AS DECIMAL(10,2)) = 0
    ) AS Zero_Prices,
    MIN(CAST(NULLIF(TRIM(Ticket_Price_EGP), '') AS DECIMAL(10,2))) AS Min_Price,
    MAX(CAST(NULLIF(TRIM(Ticket_Price_EGP), '') AS DECIMAL(10,2))) AS Max_Price
FROM raw_egypt_trains_2025;
-- =========================== Update
UPDATE stg_egypt_trains_2025 s
JOIN (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        MAX(Ticket_Price_EGP) AS Expected_Price
    FROM stg_egypt_trains_2025
    WHERE Ticket_Price_EGP IS NOT NULL
      AND Ticket_Price_EGP NOT IN (0, 9999)
    GROUP BY
        Route_Name,
        Train_Type,
        Station_Sequence
    HAVING COUNT(DISTINCT Ticket_Price_EGP) = 1
) r
    ON s.Route_Name = r.Route_Name
    AND s.Train_Type = r.Train_Type
    AND s.Station_Sequence = r.Station_Sequence
SET s.Ticket_Price_EGP = r.Expected_Price
WHERE s.Ticket_Price_EGP IS NULL
   OR s.Ticket_Price_EGP = 9999;
-- ======================= After
SELECT
    COUNT(*) AS Total_Records,
    SUM(Ticket_Price_EGP IS NULL) AS Missing_Values,
    SUM(Ticket_Price_EGP = 9999) AS Suspicious_Prices,
    SUM(Ticket_Price_EGP = 0) AS Zero_Prices,
    MIN(Ticket_Price_EGP) AS Min_Price,
    MAX(Ticket_Price_EGP) AS Max_Price
FROM stg_egypt_trains_2025;
-- ========================= see 822
SELECT
    Trip_ID,
    Route_Name,
    Train_Type,
    Station_Sequence,
    Station_Name,
    Ticket_Price_EGP
FROM stg_egypt_trains_2025
WHERE Ticket_Price_EGP IS NULL
   OR Ticket_Price_EGP = 9999
ORDER BY Route_Name, Train_Type, Station_Sequence;
-- =============== Update 
UPDATE stg_egypt_trains_2025
SET Ticket_Price_EGP = 0
WHERE Station_Sequence = 1
  AND (
      Ticket_Price_EGP IS NULL
      OR Ticket_Price_EGP = 9999
  );
-- =============== Validation
SELECT
    COUNT(*) AS Remaining_Missing
FROM stg_egypt_trains_2025
WHERE Station_Sequence = 1
  AND (
      Ticket_Price_EGP IS NULL
      OR Ticket_Price_EGP = 9999
  );
-- =============================== Fuel_Consumption_Liters ========================================
-- =============== check
SELECT
    COUNT(*) AS Total_Records,
    SUM(Fuel_Consumption_Liters IS NULL) AS Missing_Values,
    COUNT(Fuel_Consumption_Liters) AS Available_Values,
    ROUND(
        SUM(Fuel_Consumption_Liters IS NULL) * 100.0 / COUNT(*), 2
    ) AS Missing_Percentage,
    SUM(Fuel_Consumption_Liters = 0) AS Zero_Values,
    SUM(Fuel_Consumption_Liters < 0) AS Negative_Values,
    MIN(Fuel_Consumption_Liters) AS Min_Fuel,
    MAX(Fuel_Consumption_Liters) AS Max_Fuel,
    ROUND(AVG(Fuel_Consumption_Liters), 2) AS Average_Fuel,
    ROUND(STDDEV(Fuel_Consumption_Liters), 2) AS Std_Deviation
FROM raw_egypt_trains_2025;
-- ===================== see the relations
WITH Ranked_Fuel AS (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM,
        Fuel_Consumption_Liters,
        ROW_NUMBER() OVER (
            PARTITION BY
                Route_Name,
                Train_Type,
                Station_Sequence,
                Distance_KM
            ORDER BY Fuel_Consumption_Liters
        ) AS Row_Num,
        COUNT(*) OVER (
            PARTITION BY
                Route_Name,
                Train_Type,
                Station_Sequence,
                Distance_KM
        ) AS Group_Count
    FROM raw_egypt_trains_2025
    WHERE Fuel_Consumption_Liters IS NOT NULL
),
Fuel_Medians AS (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM,
        MAX(Group_Count) AS Reference_Records,
        AVG(Fuel_Consumption_Liters) AS Expected_Median
    FROM Ranked_Fuel
    WHERE Row_Num IN (
        FLOOR((Group_Count + 1) / 2),
        FLOOR((Group_Count + 2) / 2)
    )
    GROUP BY
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM
),
Missing_Groups AS (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM,
        COUNT(*) AS Missing_Records
    FROM raw_egypt_trains_2025
    WHERE Fuel_Consumption_Liters IS NULL
    GROUP BY
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM
)
SELECT
    m.Route_Name,
    m.Train_Type,
    m.Station_Sequence,
    m.Distance_KM,
    m.Missing_Records,
    f.Reference_Records,
    ROUND(f.Expected_Median, 2) AS Expected_Median
FROM Missing_Groups m
LEFT JOIN Fuel_Medians f
    ON m.Route_Name = f.Route_Name
    AND m.Train_Type = f.Train_Type
    AND m.Station_Sequence = f.Station_Sequence
    AND m.Distance_KM = f.Distance_KM
ORDER BY
    m.Route_Name,
    m.Train_Type,
    m.Station_Sequence;
-- ============================= update
WITH Ranked_Fuel AS (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM,
        Fuel_Consumption_Liters,
        ROW_NUMBER() OVER (
            PARTITION BY
                Route_Name,
                Train_Type,
                Station_Sequence,
                Distance_KM
            ORDER BY Fuel_Consumption_Liters
        ) AS Row_Num,
        COUNT(*) OVER (
            PARTITION BY
                Route_Name,
                Train_Type,
                Station_Sequence,
                Distance_KM
        ) AS Group_Count
    FROM stg_egypt_trains_2025
    WHERE Fuel_Consumption_Liters IS NOT NULL
),
Fuel_Medians AS (
    SELECT
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM,
        AVG(Fuel_Consumption_Liters) AS Expected_Median
    FROM Ranked_Fuel
    WHERE Row_Num IN (
        FLOOR((Group_Count + 1) / 2),
        FLOOR((Group_Count + 2) / 2)
    )
    GROUP BY
        Route_Name,
        Train_Type,
        Station_Sequence,
        Distance_KM
)
UPDATE stg_egypt_trains_2025 s
JOIN Fuel_Medians m
    ON s.Route_Name = m.Route_Name
    AND s.Train_Type = m.Train_Type
    AND s.Station_Sequence = m.Station_Sequence
    AND s.Distance_KM = m.Distance_KM
SET s.Fuel_Consumption_Liters = m.Expected_Median
WHERE s.Fuel_Consumption_Liters IS NULL;
-- =============== validation
SELECT
    COUNT(*) AS Total_Records,
    SUM(Fuel_Consumption_Liters IS NULL) AS Remaining_Missing,
    SUM(Fuel_Consumption_Liters = 0) AS Zero_Values,
    SUM(Fuel_Consumption_Liters < 0) AS Negative_Values,
    MIN(Fuel_Consumption_Liters) AS Min_Fuel,
    MAX(Fuel_Consumption_Liters) AS Max_Fuel,
    ROUND(AVG(Fuel_Consumption_Liters), 2) AS Average_Fuel
FROM stg_egypt_trains_2025;
-- ======================= new table with distinct============================
CREATE TABLE stg_egypt_trains_2025_clean
LIKE stg_egypt_trains_2025;

INSERT INTO stg_egypt_trains_2025_clean
SELECT DISTINCT *
FROM stg_egypt_trains_2025;
-- ===============
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Trip_ID, Station_Sequence) AS Unique_Trip_Stations,
    COUNT(*) - COUNT(DISTINCT Trip_ID, Station_Sequence) AS Extra_Rows
FROM stg_egypt_trains_2025_clean;
-- =================================== Dims ====================================
-- ======== Dim Date =============
CREATE TABLE Dim_Date (
    Date_Key INT PRIMARY KEY,
    Full_Date DATE NOT NULL UNIQUE,
    Day_Number TINYINT,
    Month_Number TINYINT,
    Month_Name VARCHAR(20),
    Quarter_Number TINYINT,
    Year_Number SMALLINT
);
-- ============ insert
INSERT INTO Dim_Date (
    Date_Key,
    Full_Date,
    Day_Number,
    Month_Number,
    Month_Name,
    Quarter_Number,
    Year_Number
)
SELECT DISTINCT
    CAST(DATE_FORMAT(Date, '%Y%m%d') AS UNSIGNED),
    Date,
    DAY(Date),
    MONTH(Date),
    MONTHNAME(Date),
    QUARTER(Date),
    YEAR(Date)
FROM stg_egypt_trains_2025_clean
WHERE Date IS NOT NULL;
-- ================= validation
SELECT
    COUNT(*) AS Total_Dates,
    COUNT(DISTINCT Full_Date) AS Unique_Dates,
    MIN(Full_Date) AS First_Date,
    MAX(Full_Date) AS Last_Date
FROM Dim_Date;
-- =========== Dim Train =========
CREATE TABLE Dim_Train (
    Train_Key INT AUTO_INCREMENT PRIMARY KEY,
    Train_Number VARCHAR(100) NOT NULL,
    Train_Type VARCHAR(100),
    Carriages_Count SMALLINT,
    Seats_Per_Carriage SMALLINT,
    Train_Capacity SMALLINT,

    UNIQUE (
        Train_Number,
        Train_Type,
        Carriages_Count,
        Seats_Per_Carriage,
        Train_Capacity
    )
);
-- ================== insert
INSERT INTO Dim_Train (
    Train_Number,
    Train_Type,
    Carriages_Count,
    Seats_Per_Carriage,
    Train_Capacity
)
SELECT DISTINCT
    Train_Number,
    Train_Type,
    Carriages_Count,
    Seats_Per_Carriage,
    Train_Capacity
FROM stg_egypt_trains_2025_clean; 
-- ============= validation
SELECT
    COUNT(*) AS Total_Trains,
    COUNT(DISTINCT Train_Number) AS Unique_Train_Numbers
FROM Dim_Train;
-- ================= Dim Route
CREATE TABLE Dim_Route (
    Route_Key INT AUTO_INCREMENT PRIMARY KEY,
    Route_Name VARCHAR(100) NOT NULL UNIQUE
);
 -- ==================== insert
 INSERT INTO Dim_Route (Route_Name)
SELECT DISTINCT Route_Name
FROM stg_egypt_trains_2025_clean
WHERE Route_Name IS NOT NULL
  AND TRIM(Route_Name) <> '';
-- ========== validation 
SELECT * FROM Dim_Route;
-- ================= Dim Station ============
CREATE TABLE Dim_Station (
    Station_Key INT AUTO_INCREMENT PRIMARY KEY,
    Station_Name VARCHAR(100) NOT NULL,
    Governorate VARCHAR(100),

    UNIQUE (Station_Name, Governorate)
);
-- ======= insert
INSERT INTO Dim_Station (
    Station_Name,
    Governorate
)
SELECT DISTINCT
    Station_Name,
    Governorate
FROM stg_egypt_trains_2025_clean
WHERE Station_Name IS NOT NULL
  AND TRIM(Station_Name) <> '';
  -- ========== validation 
SELECT
    COUNT(*) AS Total_Stations,
    COUNT(DISTINCT Station_Name) AS Unique_Station_Names
FROM Dim_Station;
-- ======== Dim Weather ===========
CREATE TABLE Dim_Weather (
    Weather_Key INT AUTO_INCREMENT PRIMARY KEY,
    Weather_Condition VARCHAR(100) NOT NULL UNIQUE
);
-- ========== insert
INSERT INTO Dim_Weather (Weather_Condition)
SELECT DISTINCT Weather
FROM stg_egypt_trains_2025_clean
WHERE Weather IS NOT NULL
  AND TRIM(Weather) <> '';
-- ========== validation 
SELECT *FROM Dim_Weather;
-- ============== Dim_Delay_Reason ==============
CREATE TABLE Dim_Delay_Reason (
    Delay_Reason_Key INT AUTO_INCREMENT PRIMARY KEY,
    Delay_Reason VARCHAR(100) NOT NULL UNIQUE
);
-- ========== insert
INSERT INTO Dim_Delay_Reason (Delay_Reason)
SELECT DISTINCT Delay_Reason
FROM stg_egypt_trains_2025_clean
WHERE Delay_Reason IS NOT NULL
  AND TRIM(Delay_Reason) <> '';
  -- ========== validation 
SELECT *FROM Dim_Delay_Reason;
-- =================================== Fact ==========
CREATE TABLE Fact_Train_Operations (
    Trip_ID VARCHAR(100) NOT NULL,
    Station_Sequence SMALLINT NOT NULL,

    Date_Key INT NOT NULL,
    Train_Key INT NOT NULL,
    Route_Key INT NOT NULL,
    Station_Key INT NOT NULL,
    Weather_Key INT NOT NULL,
    Delay_Reason_Key INT NOT NULL,

    Scheduled_Arrival TIME,
    Actual_Arrival TIME,
    Scheduled_Departure TIME,
    Actual_Departure TIME,

    Dwell_Time_Minutes INT,
    Distance_KM INT,
    Delay_Minutes INT,
    Is_Delayed TINYINT,
    Passengers_Count INT,
    Ticket_Price_EGP DECIMAL(10,2),
    Fuel_Consumption_Liters DECIMAL(10,2),
    PRIMARY KEY (Trip_ID, Station_Sequence),

    FOREIGN KEY (Date_Key)
        REFERENCES Dim_Date(Date_Key),

    FOREIGN KEY (Train_Key)
        REFERENCES Dim_Train(Train_Key),

    FOREIGN KEY (Route_Key)
        REFERENCES Dim_Route(Route_Key),

    FOREIGN KEY (Station_Key)
        REFERENCES Dim_Station(Station_Key),

    FOREIGN KEY (Weather_Key)
        REFERENCES Dim_Weather(Weather_Key),

    FOREIGN KEY (Delay_Reason_Key)
        REFERENCES Dim_Delay_Reason(Delay_Reason_Key)
);
-- ============= insert
INSERT INTO Fact_Train_Operations (
    Trip_ID,
    Station_Sequence,
    Date_Key,
    Train_Key,
    Route_Key,
    Station_Key,
    Weather_Key,
    Delay_Reason_Key,
    Scheduled_Arrival,
    Actual_Arrival,
    Scheduled_Departure,
    Actual_Departure,
    Dwell_Time_Minutes,
    Distance_KM,
    Delay_Minutes,
    Is_Delayed,
    Passengers_Count,
    Ticket_Price_EGP,
    Fuel_Consumption_Liters
)

SELECT
    stg.Trip_ID,
    stg.Station_Sequence,
    d.Date_Key,
    t.Train_Key,
    r.Route_Key,
    s.Station_Key,
    w.Weather_Key,
    dr.Delay_Reason_Key,
    stg.Scheduled_Arrival,
    stg.Actual_Arrival,
    stg.Scheduled_Departure,
    stg.Actual_Departure,
    stg.Dwell_Time_Minutes,
    stg.Distance_KM,
    stg.Delay_Minutes,
    stg.Is_Delayed,
    stg.Passengers_Count,
    stg.Ticket_Price_EGP,
    stg.Fuel_Consumption_Liters

FROM stg_egypt_trains_2025_clean stg

JOIN Dim_Date d
    ON stg.Date = d.Full_Date

JOIN Dim_Train t
    ON stg.Train_Number = t.Train_Number
    AND stg.Train_Type = t.Train_Type
    AND stg.Carriages_Count = t.Carriages_Count
    AND stg.Seats_Per_Carriage = t.Seats_Per_Carriage
    AND stg.Train_Capacity = t.Train_Capacity

JOIN Dim_Route r
    ON stg.Route_Name = r.Route_Name

JOIN Dim_Station s
    ON stg.Station_Name = s.Station_Name
    AND stg.Governorate = s.Governorate

JOIN Dim_Weather w
    ON stg.Weather = w.Weather_Condition

JOIN Dim_Delay_Reason dr
    ON stg.Delay_Reason = dr.Delay_Reason;
-- ============ validation
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Trip_ID) AS Total_Trips,
    COUNT(DISTINCT Trip_ID, Station_Sequence) AS Unique_Trip_Stations
FROM Fact_Train_Operations;
-- ============================ Relations 
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'Egypt_Trains_2025'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;
-- ================================== Queries =============================
-- 1. Overall Performance in delayed
SELECT
    COUNT(*) AS Total_Trips,
    SUM(Is_Delayed = 0) AS On_Time_Trips,
    SUM(Is_Delayed = 1) AS Delayed_Trips,
    ROUND(
        SUM(Is_Delayed = 0) * 100.0 / COUNT(*), 2
    ) AS On_Time_Percentage,
    ROUND(
        SUM(Is_Delayed = 1) * 100.0 / COUNT(*), 2
    ) AS Delayed_Percentage,
    ROUND(AVG(Delay_Minutes), 2) AS Avg_Delay,
    ROUND(
        AVG(
            CASE
                WHEN Is_Delayed = 1
                THEN Delay_Minutes
            END), 2) AS Avg_Delay_Among_Delayed
FROM (
    SELECT
        Trip_ID,
        MAX(Is_Delayed) AS Is_Delayed,
        MAX(Delay_Minutes) AS Delay_Minutes
    FROM stg_egypt_trains_2025
    GROUP BY Trip_ID
) AS Trips;
-- 2. Weather & Train Delays
SELECT
    w.Weather_Condition,
    COUNT(*) AS Total_Records,
    SUM(f.Is_Delayed = 1) AS Delayed_Records,
    ROUND(
        SUM(f.Is_Delayed = 1) * 100.0 / COUNT(*), 2
    ) AS Delay_Rate_Percentage,
ROUND(
        AVG(
            CASE
                WHEN f.Is_Delayed = 1
                THEN f.Delay_Minutes
            END), 2) AS Avg_Delay_Minutes
FROM Fact_Train_Operations f
JOIN Dim_Weather w
    ON f.Weather_Key = w.Weather_Key
GROUP BY
    w.Weather_Condition
ORDER BY
    Delay_Rate_Percentage DESC;
-- 3. Weather & Railway Routes
SELECT 
    r.Route_Name,
    w.Weather_Condition,
    COUNT(*) AS Total_Records,
    SUM(f.Is_Delayed = 1) AS Delayed_Records,
    ROUND(SUM(f.Is_Delayed = 1) * 100.0 / COUNT(*),
            2) AS Delay_Rate_Percentage
FROM
    Fact_Train_Operations f
        JOIN
    Dim_Route r ON f.Route_Key = r.Route_Key
        JOIN
    Dim_Weather w ON f.Weather_Key = w.Weather_Key
GROUP BY r.Route_Name , w.Weather_Condition
ORDER BY r.Route_Name , Delay_Rate_Percentage DESC;
