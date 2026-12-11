/*
---------------------------------------------------------
Q5. DENORMALIZATION FOR TRACKING DAILY ACTIVE USERS
IN A SOCIAL MEDIA COMPANY
---------------------------------------------------------

In a social media platform, users can log in multiple
times during a day, and the company may want to calculate
the number of daily active users.

In a normalized database, user information and login
activity are generally maintained in separate tables.

To calculate daily active users, the database may need
to join these tables, filter login records by date,
and count distinct users.


To maintain data integrity, I would define Activity Date
as a unique key, or use a composite key if the summary
is maintained separately for different regions or
platforms.

The ETL process would update the summary whenever new
login records arrive.

Recalculating the affected date's count can also help
handle late-arriving login events and avoid incorrect
totals.

I would keep the original Users and Login Activity
tables normalized as the source of truth and use the
daily summary table only for reporting purposes.


*/
CREATE TABLE if not EXISTS daily_active_users (
    login_date DATE PRIMARY KEY,
    active_users INT NOT NULL
);

INSERT INTO daily_active_users (login_date, active_users)
SELECT
    DATE(login_at),
    COUNT(DISTINCT user_id)
FROM q5_logins
GROUP BY DATE(login_at);

SELECT *
FROM daily_active_users
ORDER BY login_date;