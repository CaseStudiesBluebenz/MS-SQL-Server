--case study 7 problem 1--
CREATE PROCEDURE usp_UpdateProductPrice
    @ProductID INT,
    @NewListPrice DECIMAL(10,2)
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM products
        WHERE product_id = @ProductID
    )
    BEGIN
        UPDATE products
        SET list_price = @NewListPrice
        WHERE product_id = @ProductID;

        SELECT
            product_id AS 'Product ID',
            product_name AS 'Product Name',
            brand_id AS 'Brand ID',
            category_id AS 'Category ID',
            model_year AS 'Model Year',
            list_price AS 'Updated List Price'
        FROM products
        WHERE product_id = @ProductID;
    END
    ELSE
    BEGIN
        PRINT 'Product ID does not exist.';
    END
END;

--problm 2--

CREATE PROCEDURE usp_GetCustomerOrderDetails
    @customer_id INT,
    @order_status INT = NULL
AS
BEGIN

    SELECT
        c.customer_id AS 'Customer ID',
        CONCAT(c.first_name, ' ', c.last_name) AS 'Customer Name',
        c.email AS 'Customer Email',
        c.phone AS 'Customer Phone',

        o.order_id AS 'Order ID',
        o.order_date AS 'Order Date',
        o.required_date AS 'Required Date',
        o.shipped_date AS 'Shipped Date',
        o.order_status AS 'Order Status',

        s.store_name AS 'Store Name',
        s.city AS 'Store City',

        CONCAT(st.first_name, ' ', st.last_name) AS 'Staff Name',
        st.email AS 'Staff Email',

        p.product_name AS 'Product Name',
        oi.quantity AS 'Quantity',
        oi.list_price AS 'List Price',
        oi.discount AS 'Discount'

    FROM customers c

    INNER JOIN orders o
        ON c.customer_id = o.customer_id

    INNER JOIN stores s
        ON o.store_id = s.store_id

    INNER JOIN staffs st
        ON o.staff_id = st.staff_id

    INNER JOIN order_items oi
        ON o.order_id = oi.order_id

    INNER JOIN products p
        ON oi.product_id = p.product_id

    WHERE c.customer_id = @customer_id
      AND (@order_status IS NULL
           OR o.order_status = @order_status)

    ORDER BY o.order_date DESC;

END;

--call sp--
EXEC usp_GetCustomerOrderDetails
    @customer_id = 1,
    @order_status = 4;


--problem 3--

CREATE PROCEDURE usp_GetCustomerOrderSummary
    @customer_id INT,
    @total_orders INT OUTPUT,
    @completed_orders INT OUTPUT
AS
BEGIN

    -- Display customer information
    SELECT
        customer_id AS 'Customer ID',
        first_name AS 'First Name',
        last_name AS 'Last Name',
        email AS 'Email',
        phone AS 'Phone'
    FROM customers
    WHERE customer_id = @customer_id;


    SELECT
        @total_orders = COUNT(*),
        @completed_orders = COUNT(
            CASE
                WHEN order_status = 4 THEN 1
            END
        )
    FROM orders
    WHERE customer_id = @customer_id;

END;


--call sp--

DECLARE @total INT,
        @completed INT;

EXEC usp_GetCustomerOrderSummary
    @customer_id = 1,
    @total_orders = @total OUTPUT,
    @completed_orders = @completed OUTPUT;

-- Display output parameter values
SELECT
    @total AS 'Total Orders',
    @completed AS 'Completed Orders';

--problem4--

CREATE PROCEDURE usp_CreateCustomerOrder
@customer_id INT,
@order_status TINYINT,
@order_date DATE,
@required_date DATE,
@store_id INT,
@staff_id INT,
@product_id INT,
@quantity INT,
@list_price DECIMAL(10,2),
@discount DECIMAL(4,2)
AS
BEGIN
    BEGIN TRY

        BEGIN TRANSACTION

        INSERT INTO orders
        (customer_id, order_status, order_date,
         required_date, store_id, staff_id)
        VALUES
        (@customer_id, @order_status, @order_date,
         @required_date, @store_id, @staff_id)

        DECLARE @NewOrderId INT
        SET @NewOrderId = SCOPE_IDENTITY()

        INSERT INTO order_items
        (order_id, item_id, product_id, quantity,
         list_price, discount)
        VALUES
        (@NewOrderId, 1, @product_id, @quantity,
         @list_price, @discount)

        COMMIT TRANSACTION

        PRINT @NewOrderId

        SELECT * FROM orders
        WHERE order_id = @NewOrderId

        SELECT * FROM order_items
        WHERE order_id = @NewOrderId

    END TRY

    BEGIN CATCH

        ROLLBACK TRANSACTION

        SELECT
            ERROR_NUMBER() AS 'ERROR NUMBER',
            ERROR_MESSAGE() AS 'MESSAGE',
            ERROR_LINE() AS 'LINE NO',
            ERROR_PROCEDURE() AS 'PROCEDURE',
            ERROR_STATE() AS 'ERROR STATE'

    END CATCH
END


--call sp--

EXEC usp_CreateCustomerOrder
1, 1, '2026-12-10', '2026-12-20',
1, 1, 1, 2, 50000, 0.10
