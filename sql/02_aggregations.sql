
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 02_aggregations.sql
-- Section 2: Data Aggregation and Grouping
-- =====================================================

USE crm_sales_opportunities;


-- 11. Count the total number of sales opportunities.
SELECT
    COUNT(*) AS total_opportunities
FROM sales_pipeline;


-- 12. Count the number of distinct sales agents.
SELECT
    COUNT(DISTINCT sales_agent) AS total_sales_agents
FROM sales_pipeline;


-- 13. Calculate the average closing value of all opportunities.
SELECT
    ROUND(AVG(close_value), 2) AS average_closing_value
FROM sales_pipeline;


-- 14. Identify the highest and lowest opportunity values.
SELECT
    MAX(close_value) AS highest_value,
    MIN(close_value) AS lowest_value
FROM sales_pipeline;


-- 15. Calculate the total opportunity value for each sales agent.
SELECT
    sales_agent,
    SUM(close_value) AS total_opportunity_value
FROM sales_pipeline
GROUP BY sales_agent
ORDER BY total_opportunity_value DESC;


-- 16. Count the number of opportunities in each deal stage.
SELECT
    deal_stage,
    COUNT(*) AS total_opportunities
FROM sales_pipeline
GROUP BY deal_stage
ORDER BY total_opportunities DESC;


-- 17. Calculate the average opportunity value for each product.
SELECT
    product,
    ROUND(AVG(close_value), 2) AS average_opportunity_value
FROM sales_pipeline
GROUP BY product
ORDER BY average_opportunity_value DESC;


-- 18. Identify sales agents with more than 20 opportunities.
SELECT
    sales_agent,
    COUNT(*) AS total_opportunities
FROM sales_pipeline
GROUP BY sales_agent
HAVING COUNT(*) > 20
ORDER BY total_opportunities DESC;


-- 19. Calculate the average company revenue for each sector.
SELECT
    sector,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM accounts
GROUP BY sector
ORDER BY average_revenue DESC;


-- 20. Identify the top 5 products by total opportunity value.
SELECT
    product,
    SUM(close_value) AS total_opportunity_value
FROM sales_pipeline
GROUP BY product
ORDER BY total_opportunity_value DESC
LIMIT 5;
