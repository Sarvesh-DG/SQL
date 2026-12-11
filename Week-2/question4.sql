/*
---------------------------------------------------------
Q4. IMPLEMENTING SLOWLY CHANGING DIMENSION (SCD) TYPE 2
---------------------------------------------------------

In a data warehouse, customer information such as email
address, city, or contact details may change over time.

If we directly update the existing customer record,
the previous information will be lost.

To avoid this, I would implement Slowly Changing Dimension
Type 2 (SCD Type 2).

This technique maintains the complete history of changes
by inserting a new record whenever a tracked customer
attribute changes instead of overwriting the existing
record.

*/
DROP TABLE IF EXISTS q4_customer_dimension;

CREATE TABLE q4_customer_dimension (
    customer_version_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    effective_from DATETIME NOT NULL,
    effective_to DATETIME NULL,
    is_current BOOLEAN NOT NULL DEFAULT TRUE
);



INSERT INTO q4_customer_dimension (
    customer_id,
    name,
    email,
    city,
    effective_from,
    effective_to,
    is_current
)

WITH ordered_updates AS (

    SELECT
        u.update_id,
        u.customer_id,
        c.name,
        u.email,
        u.city,
        u.updated_at,

        ROW_NUMBER() OVER (
            PARTITION BY u.customer_id
            ORDER BY u.updated_at, u.update_id
        ) AS row_num,

        LAG(u.email) OVER (
            PARTITION BY u.customer_id
            ORDER BY u.updated_at, u.update_id
        ) AS previous_email,

        LAG(u.city) OVER (
            PARTITION BY u.customer_id
            ORDER BY u.updated_at, u.update_id
        ) AS previous_city

    FROM q4_customer_updates u
    JOIN q4_customers c
        ON u.customer_id = c.customer_id
),



changed_updates AS (

    SELECT *
    FROM ordered_updates

    WHERE row_num = 1
       OR NOT (email <=> previous_email)
       OR NOT (city <=> previous_city)
),


versioned_updates AS (

    SELECT
        customer_id,
        name,
        email,
        city,
        updated_at AS effective_from,

        LEAD(updated_at) OVER (
            PARTITION BY customer_id
            ORDER BY updated_at, update_id
        ) AS effective_to

    FROM changed_updates
)



SELECT
    customer_id,
    name,
    email,
    city,
    effective_from,
    effective_to,

    CASE
        WHEN effective_to IS NULL THEN TRUE
        ELSE FALSE
    END AS is_current

FROM versioned_updates;



ALTER TABLE q4_customer_dimension

ADD COLUMN current_customer_id INT
GENERATED ALWAYS AS (
    CASE
        WHEN is_current = TRUE THEN customer_id
        ELSE NULL
    END
) STORED;




CREATE UNIQUE INDEX uq_q4_customer_current
ON q4_customer_dimension(current_customer_id);




SELECT
    customer_version_id,
    customer_id,
    name,
    email,
    city,
    effective_from,
    effective_to,
    is_current
FROM q4_customer_dimension
ORDER BY customer_id, effective_from;




SELECT
    COUNT(*) AS total_versions,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(is_current = TRUE) AS current_records
FROM q4_customer_dimension;


SELECT *
FROM q4_customer_dimension
WHERE is_current = TRUE
ORDER BY customer_id;
