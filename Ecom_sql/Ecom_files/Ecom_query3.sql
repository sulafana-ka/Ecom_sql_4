

SELECT
    category,
    COUNT(DISTINCT order_id) AS Total_Delivered_Orders,
    AVG(rating) AS Average_Rating
FROM
    ecommerce_dataset
-- Use WHERE to filter only delivered orders
WHERE
    order_status = 'Delivered'
GROUP BY
    category
-- Use HAVING to filter the grouped results based on the aggregated average rating
HAVING
    AVG(rating) >= 3
ORDER BY
    Total_Delivered_Orders DESC;