-- ==================================================================
-- Healthcare Quality and Provider Performance 
-- Creator: Saderia Ball
-- Dataset: 2025 Synthetic Healthcare Data
-- Tool: MySQL Workbench
-- Purpose: Analyze preventative care compliance, provider performance
-- ,and open care gaps.
-- ==================================================================
CREATE DATABASE IF NOT EXISTS healthcare_analytics;

USE healthcare_analytics;
-- Verify screening records
SELECT COUNT(*) AS Total_Records
FROM healthcare_analytics.screening_records;
-- Validate dataset and count patients, providers, and measures
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Patient_ID) AS Total_Patients,
    COUNT(DISTINCT Provider) AS Total_Providers,
    COUNT(DISTINCT Measure) AS Total_Measures
FROM screening_records;
-- Identify completed screenings and open care gaps
SELECT
    Year_End_Status,
    COUNT(*) AS Total
FROM screening_records
GROUP BY Year_End_Status;
-- Calculate overall screening compliance rate
SELECT
    COUNT(*) AS Total_Screenings,
    SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN Year_End_Status = 'Open'
        THEN 1 ELSE 0 END) AS Open_Gaps,
    ROUND(100.0 * SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS Compliance_Rate
FROM screening_records;
-- Evaluate and rank provider performance
SELECT
    Provider,
    COUNT(*) AS Total_Screenings,
    SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN Year_End_Status = 'Open'
        THEN 1 ELSE 0 END) AS Open_Gaps,
    ROUND(100.0 * SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS Compliance_Rate
FROM screening_records
GROUP BY Provider
ORDER BY Compliance_Rate ASC;
-- Analyze compliance by screening measure
SELECT
    Measure,
    COUNT(*) AS Total_Screenings,
    SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN Year_End_Status = 'Open'
        THEN 1 ELSE 0 END) AS Open_Gaps,
    ROUND(100.0 * SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS Compliance_Rate
FROM screening_records
GROUP BY Measure
ORDER BY Compliance_Rate ASC;
-- Analyze end of year completion rates by month due
SELECT
    MONTH(STR_TO_DATE(Due_Date, '%Y-%m-%d')) AS Month_Number,
    MONTHNAME(STR_TO_DATE(Due_Date, '%Y-%m-%d')) AS Month_Name,
    COUNT(*) AS Total_Screenings,
    SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN Year_End_Status = 'Open'
        THEN 1 ELSE 0 END) AS Open_Gaps,
    ROUND(100.0 * SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS Compliance_Rate
FROM screening_records
GROUP BY Month_Number, Month_Name
ORDER BY Month_Number ASC;
-- Identify patients requiring targeted outreach
SELECT
    Patient_ID,
    Provider,
    Age,
    Measure,
    Due_Date,
    Year_End_Status
FROM screening_records
WHERE Year_End_Status = 'Open'
ORDER BY Due_Date ASC;
-- Identifying high priority care gaps by provider and measure 
SELECT
    Provider,
    Measure,
    COUNT(*) AS Total_Screenings,
    SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN Year_End_Status = 'Open'
        THEN 1 ELSE 0 END) AS Open_Gaps,
    ROUND(100.0 * SUM(CASE WHEN Year_End_Status = 'Completed'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS Compliance_Rate
FROM screening_records
GROUP BY Provider, Measure
ORDER BY Open_Gaps DESC;
