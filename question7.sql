SELECT
    first_login AS login_date,
    COUNT(user_id) AS user_count
FROM (
    SELECT
        user_id,
        MIN(activity_date) AS first_login
    FROM traffic
    WHERE activity = 'login'
    GROUP BY user_id
) AS first_logins
WHERE first_login >= '2019-04-01'
  AND first_login <= '2019-06-30'
GROUP BY first_login
ORDER BY first_login;