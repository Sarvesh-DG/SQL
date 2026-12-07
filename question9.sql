WITH monthly_activity AS (
    SELECT
        DATE_FORMAT(t.trans_date, '%Y-%m') AS month,
        t.country,
        COUNT(*) AS approved_count,
        SUM(t.amount) AS approved_amount,
        0 AS chargeback_count,
        0 AS chargeback_amount
    FROM Transactions AS t
    WHERE t.state = 'approved'
    GROUP BY DATE_FORMAT(t.trans_date, '%Y-%m'), t.country

    UNION ALL

    SELECT
        DATE_FORMAT(c.trans_date, '%Y-%m') AS month,
        t.country,
        0 AS approved_count,
        0 AS approved_amount,
        COUNT(*) AS chargeback_count,
        SUM(t.amount) AS chargeback_amount
    FROM Chargebacks AS c
    INNER JOIN Transactions AS t
        ON t.id = c.trans_id
    GROUP BY DATE_FORMAT(c.trans_date, '%Y-%m'), t.country
)
SELECT
    month,
    country,
    SUM(approved_count) AS approved_count,
    SUM(approved_amount) AS approved_amount,
    SUM(chargeback_count) AS chargeback_count,
    SUM(chargeback_amount) AS chargeback_amount
FROM monthly_activity
GROUP BY month, country
ORDER BY month, country;
