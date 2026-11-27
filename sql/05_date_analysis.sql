
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 05_date_analysis.sql
-- Section 5: Date and Time Analysis
-- =====================================================

USE crm_sales_opportunities;


-- 26. Count the number of opportunities opened each month.
SELECT
    YEAR(engage_date) AS year,
    MONTH(engage_date) AS month,
    COUNT(*) AS total_opportunities
FROM sales_pipeline
GROUP BY
    YEAR(engage_date),
    MONTH(engage_date)
ORDER BY
    year,
    month;


-- 27. Calculate the average time between opportunity engagement and closing.
SELECT
    ROUND(
        AVG(DATEDIFF(close_date, engage_date)), 1
    ) AS average_conversion_time_days
FROM sales_pipeline
WHERE close_date IS NOT NULL;
