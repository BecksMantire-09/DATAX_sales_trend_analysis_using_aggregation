SELECT COUNT(DISTINCT order_id) As volume, SUM(revenue) AS total_revenue, strftime('%m', order_date) AS month, strftime('%Y', order_date) AS year
FROM sales
GROUP BY year, month
HAVING year = '2023'
ORDER BY revenue DESC
LIMIT 20;