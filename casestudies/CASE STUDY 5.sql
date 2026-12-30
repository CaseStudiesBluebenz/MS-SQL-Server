--1.
use BBAutomobile

CREATE VIEW vw_ProductCatalog AS
SELECT
    p.product_id,
    p.product_name,
    b.brand_name,
    c.category_name,
    p.model_year,
    p.list_price
FROM products p
INNER JOIN brands b
    ON p.brand_id = b.brand_id
INNER JOIN categories c
    ON p.category_id = c.category_id;


  SELECT *
FROM vw_ProductCatalog
ORDER BY product_name ASC;

SELECT *
FROM vw_ProductCatalog
WHERE brand_name = 'Electra'
ORDER BY product_name ASC;

SELECT *
FROM vw_ProductCatalog
WHERE list_price > 50000
ORDER BY product_name ASC;

    --2.---

CREATE VIEW vw_CustomerOrderSummaryy AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;


    --3


CREATE VIEW vw_StoreSalesPerformance AS

SELECT
    s.store_id,
    s.store_name,
    s.city AS store_city,

    st.staff_id,
    st.first_name,
    st.last_name,

    -- Total orders handled by each staff member
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.staff_id = st.staff_id
    ) AS total_orders_handled,

    -- Completed orders handled by each staff member
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.staff_id = st.staff_id
        AND o.order_status = 4
    ) AS completed_orders,

    -- Total products sold through completed orders
    ISNULL(
        (
            SELECT SUM(oi.quantity)
            FROM orders o
            INNER JOIN order_items oi
                ON o.order_id = oi.order_id
            WHERE o.staff_id = st.staff_id
            AND o.order_status = 4
        ), 0
    ) AS total_products_sold,

    -- Total revenue from completed orders
    ISNULL(
        (
            SELECT SUM(
                oi.quantity * oi.list_price *
                (1 - oi.discount / 100.0)
            )
            FROM orders o
            INNER JOIN order_items oi
                ON o.order_id = oi.order_id
            WHERE o.staff_id = st.staff_id
            AND o.order_status = 4
        ), 0
    ) AS total_sales_revenue

FROM stores s
INNER JOIN staffs st
    ON s.store_id = st.store_id;


