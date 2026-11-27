
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 04_sales_performance.sql
-- Section 4: Sales Agent Performance Analysis
-- =====================================================

USE crm_sales_opportunities;


-- 24. Identify the sales agent with the highest number of won opportunities.
SELECT
    sales_agent,
    COUNT(*) AS won_opportunities
FROM sales_pipeline
WHERE deal_stage = 'Won'
GROUP BY sales_agent
ORDER BY won_opportunities DESC
LIMIT 1;


-- 25. Calculate the success rate for each sales agent.
SELECT
    sales_agent,
    SUM(CASE
        WHEN deal_stage = 'Won' THEN 1
        ELSE 0
    END) AS won_opportunities,
    COUNT(*) AS total_opportunities,
    ROUND(
        SUM(CASE
            WHEN deal_stage = 'Won' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS success_rate
FROM sales_pipeline
GROUP BY sales_agent
ORDER BY success_rate DESC;


-- 30. Classify sales agents into high, medium, and low performance groups.
WITH Performance AS (
    SELECT
        sales_agent,
        SUM(close_value) AS total_won_value
    FROM sales_pipeline
    WHERE deal_stage = 'Won'
    GROUP BY sales_agent
),
Ranking AS (
    SELECT
        sales_agent,
        total_won_value,
        NTILE(3) OVER (ORDER BY total_won_value DESC) AS agent_rank
    FROM Performance
)
SELECT
    sales_agent,
    total_won_value,
    CASE
        WHEN agent_rank = 1 THEN 'High Performance'
        WHEN agent_rank = 2 THEN 'Medium Performance'
        ELSE 'Low Performance'
    END AS sales_performance
FROM Ranking
ORDER BY total_won_value DESC;
