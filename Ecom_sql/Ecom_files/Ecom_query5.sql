

SELECT
    order_id,
    customer_id,
    payment_method,
    -- Calculate the total price for the order item
    (quantity * unit_price) AS Total_Price
FROM
    ecommerce_dataset
-- Filter by the specific payment method
WHERE
    payment_method = 'Credit Card'
-- Sort the results to find the most expensive ones first
ORDER BY
    Total_Price DESC
-- Limit the result set to the top 10
LIMIT 10;