WITH customer_count AS (
    SELECT
        customer_id,
        COUNT(DISTINCT product_key) AS item_count
    FROM question5_customer
    GROUP BY customer_id
)
SELECT *
FROM customer_count
WHERE item_count = (
    SELECT COUNT(*)
    FROM question5_product
);