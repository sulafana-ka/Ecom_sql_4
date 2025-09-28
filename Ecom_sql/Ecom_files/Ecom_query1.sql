use  ecom_data;
select * from ecommerce_dataset;

SELECT
    country,
    -- Total Sales (Revenue)
    SUM(quantity * unit_price) AS Total_Sales,
    -- ARPU = Total Sales / Total Unique Customers
    SUM(quantity * unit_price) / COUNT(DISTINCT customer_id) AS ARPU
FROM 
     ecommerce_dataset
    
-- Group by the country column to get aggregate results per country
GROUP BY
    country
ORDER BY
    Total_Sales DESC;