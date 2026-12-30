use BBAutomobile

SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 1 OR o.order_status = 4
ORDER BY o.order_date DESC;


SELECT
    p.product_name,
    b.brand_name,
    c.category_name,
    p.model_year,
    p.list_price
FROM products p
INNER JOIN brands b
ON p.brand_id = b.brand_id
INNER JOIN categories c
ON p.category_id = c.category_id
WHERE p.list_price > 500
ORDER BY p.list_price ASC;


SELECT
s.store_name,
    SUM(
        oi.quantity * oi.list_price * (1 - oi.discount)
    ) AS total_sales
FROM stores s
INNER JOIN orders o
    ON s.store_id = o.store_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 4
GROUP BY s.store_name
ORDER BY total_sales DESC;


SELECT
    p.product_name,
    st.store_name,
    s.quantity AS available_stock,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold
FROM stocks s
INNER JOIN products p
    ON s.product_id = p.product_id
INNER JOIN stores st
    ON s.store_id = st.store_id
LEFT JOIN orders o
    ON s.store_id = o.store_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
    AND s.product_id = oi.product_id
GROUP BY
    p.product_name,
    st.store_name,
    s.quantity
ORDER BY p.product_name ASC;