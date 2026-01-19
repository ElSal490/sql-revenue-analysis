-- Revenue & Growth Analysis Using SQL
-- Author: Eliano Manuel Ferreira Salgado
-- Description: This project analyzes revenue trends, top products,
-- and regional performance using SQL.
-- 1. Monthly Revenue
SELECT
  DATE_TRUNC('month', order_date) AS month,
  SUM(revenue) AS total_revenue
FROM sales_data
GROUP BY month
ORDER BY month;
-- 2. Top Products by Revenue
SELECT
  product,
  SUM(revenue) AS total_revenue
FROM sales_data
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 10;
