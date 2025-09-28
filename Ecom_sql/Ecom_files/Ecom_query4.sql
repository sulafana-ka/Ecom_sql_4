

SELECT
   
    YEAR(order_date) AS Order_Year,
    COUNT(order_id) AS Total_Orders,
    -- COALESCE replaces NULL values in review_text with a default string
    COALESCE(review_text, 'No Review') AS Cleaned_Review_Text
FROM
    ecommerce_dataset
-- Use a WHERE clause to filter for a specific year's data
WHERE
    YEAR(order_date) = 2024 -- Adjust this year based on the data you see
GROUP BY
    Order_Year, Cleaned_Review_Text
ORDER BY
    Total_Orders DESC;