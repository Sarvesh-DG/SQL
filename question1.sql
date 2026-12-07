WITH co AS (
    SELECT
        o.id,
        o.name,
        COUNT(q.id) AS emp_count
    FROM question1 q
    JOIN question1 o
        ON q.managerId = o.id
    GROUP BY o.id, o.name
)
SELECT name
FROM co
WHERE emp_count >= 5;