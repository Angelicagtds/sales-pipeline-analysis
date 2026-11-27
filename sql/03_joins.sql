
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 03_joins.sql
-- Section 3: Joining Relational Tables
-- =====================================================

USE crm_sales_opportunities;


-- 21. Display each sales opportunity with its corresponding company sector.
SELECT
    sp.opportunity_id,
    sp.account,
    a.sector
FROM sales_pipeline AS sp
INNER JOIN accounts AS a
    ON sp.account = a.account;


-- 22. Identify opportunities without a matching company in the accounts table.
SELECT
    sp.opportunity_id,
    sp.account
FROM sales_pipeline AS sp
LEFT JOIN accounts AS a
    ON sp.account = a.account
WHERE a.account IS NULL;


-- 23. Calculate the total opportunity value by company sector.
SELECT
    a.sector,
    SUM(sp.close_value) AS total_opportunity_value
FROM accounts AS a
INNER JOIN sales_pipeline AS sp
    ON a.account = sp.account
GROUP BY a.sector
ORDER BY total_opportunity_value DESC;
