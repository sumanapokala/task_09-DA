SELECT 
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS month_year,   -- YYYY-MM format
    SUM(Quantity * UnitPrice) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS order_count
FROM online_sales
WHERE YEAR(InvoiceDate) = 2020
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY total_revenue DESC
LIMIT 5;

