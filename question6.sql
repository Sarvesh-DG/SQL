SELECT
    u.user_id,
    u.join_date,
    COUNT(o.order_id) AS total_orders
FROM question6_users u
LEFT JOIN question6_orders o
    ON u.user_id = o.buyer_id
    AND o.order_date >= '2019-01-01'
    AND o.order_date < '2020-01-01'
GROUP BY
    u.user_id,
    u.join_date;