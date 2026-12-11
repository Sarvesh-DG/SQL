/*
---------------------------------------------------------
Q2. CREATING A VIEW TO CALCULATE TOTAL ORDER VALUE
FOR EACH CUSTOMER
---------------------------------------------------------

In a data warehouse, customer information and order
information are generally stored in separate tables.

If we frequently need to calculate the total amount spent
by each customer, writing the same JOIN and aggregation
query repeatedly can become inconvenient.

To simplify this process, I would create a SQL VIEW that
combines customer and order information and calculates
the total order value for each customer.

The view would use a JOIN between the Customers and Orders
tables based on the customer ID.

The SUM() aggregate function would calculate the total
order value for each customer, while GROUP BY would group
the results based on the customer.

I would use a LEFT JOIN instead of an INNER JOIN so that
customers who have not placed any orders are also included.

The COALESCE() function can be used to display zero instead
of NULL for customers without orders.

*/
CREATE OR REPLACE VIEW total_order_value AS
SELECT
    c.customer_id,
    c.name,
    COALESCE(SUM(o.amount), 0) AS total_value
FROM q2_customers c
LEFT JOIN q2_orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name;

select * from total_order_value;