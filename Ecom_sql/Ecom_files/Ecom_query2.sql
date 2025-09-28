

SELECT
    DISTINCT product_name,
    category,
    unit_price
FROM
    ecommerce_dataset
-- Filter where the product price is greater than the overall average price
WHERE
    unit_price > (payment_method
        SELECT
            AVG(unit_price)
        FROM
            ecommerce_dataset
    )
ORDER BY
    unit_price DESC;