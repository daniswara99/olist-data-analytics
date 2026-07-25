-- ============================================================
-- OLIST E-COMMERCE DATA ANALYTICS PROJECT
-- File        : 08_functions.sql
-- Database    : PostgreSQL
-- Description :
-- Collection of reusable SQL functions for business analysis.
-- ============================================================

-- ============================================================
-- Drop Existing Functions
-- ============================================================

DROP FUNCTION IF EXISTS fn_total_revenue();
DROP FUNCTION IF EXISTS fn_revenue_by_year(INT);
DROP FUNCTION IF EXISTS fn_top_sellers(INT);
DROP FUNCTION IF EXISTS fn_orders_by_state(VARCHAR);
DROP FUNCTION IF EXISTS fn_average_review_by_category(VARCHAR);



-- ============================================================
-- FUNCTION 1
-- Total Marketplace Revenue
-- ============================================================

CREATE OR REPLACE FUNCTION fn_total_revenue()

RETURNS NUMERIC(15,2)

LANGUAGE plpgsql

AS $$

BEGIN

    RETURN (

        SELECT ROUND(SUM(payment_value),2)

        FROM order_payments

    );

END;

$$;



-- ============================================================
-- FUNCTION 2
-- Revenue by Year
-- ============================================================

CREATE OR REPLACE FUNCTION fn_revenue_by_year(

    p_year INT

)

RETURNS NUMERIC(15,2)

LANGUAGE plpgsql

AS $$

BEGIN

    RETURN (

        SELECT ROUND(

            SUM(op.payment_value),

            2

        )

        FROM orders o

        JOIN order_payments op

        ON o.order_id = op.order_id

        WHERE EXTRACT(YEAR FROM o.order_purchase_timestamp) = p_year

    );

END;

$$;



-- ============================================================
-- FUNCTION 3
-- Top Sellers
-- ============================================================

CREATE OR REPLACE FUNCTION fn_top_sellers(

    p_limit INT

)

RETURNS TABLE (

    seller_id VARCHAR,

    total_orders BIGINT,

    total_revenue NUMERIC

)

LANGUAGE plpgsql

AS $$

BEGIN

    RETURN QUERY

    SELECT

        oi.seller_id,

        COUNT(DISTINCT oi.order_id),

        ROUND(SUM(oi.price),2)

    FROM order_items oi

    GROUP BY oi.seller_id

    ORDER BY SUM(oi.price) DESC

    LIMIT p_limit;

END;

$$;



-- ============================================================
-- FUNCTION 4
-- Orders by Customer State
-- ============================================================

CREATE OR REPLACE FUNCTION fn_orders_by_state(

    p_state VARCHAR

)

RETURNS BIGINT

LANGUAGE plpgsql

AS $$

BEGIN

    RETURN (

        SELECT COUNT(*)

        FROM orders o

        JOIN customers c

        ON o.customer_id = c.customer_id

        WHERE c.customer_state = p_state

    );

END;

$$;



-- ============================================================
-- FUNCTION 5
-- Average Review Score by Product Category
-- ============================================================

CREATE OR REPLACE FUNCTION fn_average_review_by_category(

    p_category VARCHAR

)

RETURNS NUMERIC(5,2)

LANGUAGE plpgsql

AS $$

BEGIN

    RETURN (

        SELECT ROUND(

            AVG(r.review_score),

            2

        )

        FROM order_reviews r

        JOIN orders o

        ON r.order_id = o.order_id

        JOIN order_items oi

        ON o.order_id = oi.order_id

        JOIN products p

        ON oi.product_id = p.product_id

        WHERE p.product_category_name = p_category

    );

END;

$$;