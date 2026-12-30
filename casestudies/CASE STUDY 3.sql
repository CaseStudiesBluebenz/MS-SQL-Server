--1
SELECT
    b.brand_name,
    COUNT(p.product_id) AS total_products
FROM brands b
INNER JOIN products p
    ON b.brand_id = p.brand_id
GROUP BY b.brand_name
HAVING COUNT(p.product_id) > 3
ORDER BY total_products DESC;

--2

SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products,
    CAST(AVG(p.list_price) AS DECIMAL(12,2)) AS average_price
FROM categories c
INNER JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_name
HAVING AVG(p.list_price) > 50000
ORDER BY average_price DESC;

--3

SELECT
    s.store_name,
    s.city,
    COUNT(o.order_id) AS total_orders
FROM stores s
INNER JOIN orders o
    ON s.store_id = o.store_id
GROUP BY
    s.store_name,
    s.city
HAVING COUNT(o.order_id) > 5
ORDER BY total_orders DESC;


--4


SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
HAVING COUNT(o.order_id) >= 3
ORDER BY total_orders DESC;


--5

SELECT
    b.brand_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(
        oi.quantity * oi.list_price *
        (1 - oi.discount / 100.0)
    ) AS total_revenue
FROM brands b
INNER JOIN products p
    ON b.brand_id = p.brand_id
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 4
GROUP BY b.brand_name
HAVING SUM(
    oi.quantity * oi.list_price *
    (1 - oi.discount / 100.0)
) > 500000
ORDER BY total_revenue DESC;


--L2 6

SELECT
    st.staff_id,
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,
    s.store_name,
    COUNT(o.order_id) AS total_orders,
    SUM(
        CASE
            WHEN o.order_status = 4 THEN 1
            ELSE 0
        END
    ) AS completed_orders
FROM staffs st
INNER JOIN stores s
    ON st.store_id = s.store_id
INNER JOIN orders o
    ON st.staff_id = o.staff_id
GROUP BY
    st.staff_id,
    st.first_name,
    st.last_name,
    s.store_name
HAVING SUM(
    CASE
        WHEN o.order_status = 4 THEN 1
        ELSE 0
    END
) >= 10
ORDER BY completed_orders DESC;


--7

SELECT
    s.store_id,
    s.store_name,
    s.city,
    SUM(
        oi.quantity * oi.list_price *
        (1 - oi.discount / 100.0)
    ) AS total_revenue,
    SUM(oi.quantity) AS total_quantity,
    COUNT(DISTINCT oi.product_id) AS unique_products
FROM stores s
INNER JOIN orders o
    ON s.store_id = o.store_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 4
GROUP BY
    s.store_id,
    s.store_name,
    s.city
HAVING
    SUM(
        oi.quantity * oi.list_price *
        (1 - oi.discount / 100.0)
    ) > 1000000
    AND COUNT(DISTINCT oi.product_id) >= 5
ORDER BY total_revenue DESC;


--8

SELECT
    b.brand_name,
    c.category_name,
    SUM(oi.quantity) AS total_quantity,
    SUM(
        oi.quantity * oi.list_price *
        (1 - oi.discount / 100.0)
    ) AS total_revenue
FROM brands b
INNER JOIN products p
    ON b.brand_id = p.brand_id
INNER JOIN categories c
    ON p.category_id = c.category_id
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 4
GROUP BY
    b.brand_name,
    c.category_name
HAVING
    SUM(
        oi.quantity * oi.list_price *
        (1 - oi.discount / 100.0)
    ) > 200000
    AND SUM(oi.quantity) > 10
ORDER BY total_revenue DESC;

