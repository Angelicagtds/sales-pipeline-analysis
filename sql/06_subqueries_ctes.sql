
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 06_subqueries_ctes.sql
-- Section 6: Subqueries and CTEs
-- =====================================================

USE crm_sales_opportunities;


-- 28. Identify companies with revenue above the average company revenue.
SELECT
    account,
    revenue
FROM accounts
WHERE revenue > (
    SELECT AVG(revenue)
    FROM accounts
)
ORDER BY revenue DESC;


-- 29. Identify sales agents whose total opportunity value is above the average
-- total opportunity value per sales agent.
WITH AgentTotals AS (
    SELECT
        sales_agent,
        SUM(close_value) AS total_opportunity_value
    FROM sales_pipeline
    GROUP BY sales_agent
)
SELECT
    sales_agent,
    total_opportunity_value
FROM AgentTotals
WHERE total_opportunity_value > (
    SELECT AVG(total_opportunity_value)
    FROM AgentTotals
)
ORDER BY total_opportunity_value DESC;
