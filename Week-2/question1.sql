/*
---------------------------------------------------------
Q1. DENORMALIZATION OF A RETAIL SALES DATABASE
---------------------------------------------------------

In a retail database, information about products, categories,
stores, regions, and sales is generally stored in separate
normalized tables.

To improve reporting performance, I would create a
denormalized sales reporting table containing:

    - Sale ID
    - Product ID
    - Product Name
    - Product Category
    - Store ID
    - Region
    - Sale Date
    - Quantity Sold
    - Unit Price
    - Total Sales Amount

With this structure, reports can directly retrieve sales
information based on product category, region, or time period
without repeatedly joining several tables.

I would also consider creating a star schema, where the
Sales table acts as the central fact table and Product,
Store, and Date tables act as dimension tables.

*/
DROP TABLE IF EXISTS report;

CREATE TABLE report AS
SELECT
    p.category,
    q.region,
    s.sale_date,
    SUM(s.quantity) AS total_quantity,
    SUM(s.amount) AS total_sales
FROM q1_products p
JOIN q1_sales s
    ON s.product_id = p.product_id
JOIN q1_stores q
    ON s.store_id = q.store_id
GROUP BY
    p.category,
    q.region,
    s.sale_date;
    

