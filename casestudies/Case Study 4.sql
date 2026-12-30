--1

SELECT
    product_id,
    product_name,
    model_year,
    list_price,
    (SELECT AVG(list_price)
     FROM products) AS average_price
FROM products
WHERE list_price >
    (SELECT AVG(list_price)
     FROM products)
ORDER BY list_price DESC;

--2

