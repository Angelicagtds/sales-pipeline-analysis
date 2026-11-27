
-- =====================================================
-- SALES PIPELINE ANALYSIS
-- File: 01_basic_queries.sql
-- Section 1: Basic SQL Queries
-- =====================================================

USE crm_sales_opportunities;

-- 01. Retrieve all records from the sales pipeline table.
SELECT *
FROM sales_pipeline;


-- 02. Display selected columns from the sales pipeline.
SELECT
    opportunity_id,
    sales_agent,
    product
FROM sales_pipeline;


-- 03. Identify all distinct sales agents.
SELECT DISTINCT
    sales_agent
FROM sales_pipeline;


-- 04. Retrieve all opportunities with a Won deal stage.
SELECT *
FROM sales_pipeline
WHERE deal_stage = 'Won';


-- 05. Retrieve opportunities for the GTX Plus Basic product.
SELECT *
FROM sales_pipeline
WHERE product = 'GTX Plus Basic';


-- 06. Find opportunities with a closing value greater than 1,000.
SELECT *
FROM sales_pipeline
WHERE close_value > 1000;


-- 07. Identify companies located in Brazil.
SELECT *
FROM accounts
WHERE office_location = 'Brazil';


-- 08. Sort opportunities by closing value in descending order.
SELECT *
FROM sales_pipeline
ORDER BY close_value DESC;


-- 09. Retrieve the top 10 opportunities by closing value.
SELECT *
FROM sales_pipeline
ORDER BY close_value DESC
LIMIT 10;


-- 10. Identify companies established after the year 2000.
SELECT *
FROM accounts
WHERE year_established > 2000;
