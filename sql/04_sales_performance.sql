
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
-- Win rate = Won opportunities / (Won + Lost opportunities).

SELECT
    sales_agent,

    SUM(CASE
        WHEN deal_stage = 'Won' THEN 1
        ELSE 0
    END) AS won_opportunities,

    SUM(CASE
        WHEN deal_stage = 'Lost' THEN 1
        ELSE 0
    END) AS lost_opportunities,

    ROUND(
        100.0 * SUM(CASE
            WHEN deal_stage = 'Won' THEN 1
            ELSE 0
        END)
        /
        NULLIF(
            SUM(CASE
                WHEN deal_stage IN ('Won', 'Lost') THEN 1
                ELSE 0
            END), 0
        ), 2
    ) AS win_rate_pct

FROM sales_pipeline
GROUP BY sales_agent
ORDER BY win_rate_pct DESC;



-- 30. Classify sales agents into high, medium, and low performance groups.
-- Includes agents with no recorded opportunities.

WITH agent_performance AS (
    SELECT
        st.sales_agent,
        COALESCE(
            SUM(
                CASE
                    WHEN sp.deal_stage = 'Won'
                    THEN sp.close_value
                    ELSE 0
                END
            ), 0
        ) AS total_won_value
    FROM sales_teams AS st
    LEFT JOIN sales_pipeline AS sp
        ON st.sales_agent = sp.sales_agent
    GROUP BY st.sales_agent
),

ranking AS (
    SELECT
        sales_agent,
        total_won_value,
        NTILE(3) OVER (
            ORDER BY total_won_value DESC
        ) AS agent_rank
    FROM agent_performance
)

SELECT
    sales_agent,
    total_won_value,
    CASE agent_rank
        WHEN 1 THEN 'High'
        WHEN 2 THEN 'Medium'
        ELSE 'Low'
    END AS sales_performance
FROM ranking
ORDER BY total_won_value DESC;


