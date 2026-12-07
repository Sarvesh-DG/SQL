SELECT 
    p.id,
    COUNT(*) AS num
FROM (
    SELECT requester_id AS id FROM question3
    UNION
    SELECT accepter_id AS id FROM question3
) p
JOIN question3 q
    ON p.id = q.requester_id
    OR p.id = q.accepter_id
GROUP BY p.id
ORDER BY num DESC
LIMIT 1;