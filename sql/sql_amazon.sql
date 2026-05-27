CREATE DATABASE AMAZON_SALES

USE AMAZON_SALES

SELECT* FROM AMAZON_CLEANED

-- TOP PRODUCTS BY REVENUE (RANK)
CREATE VIEW top_products AS
SELECT
    new_product_name,
    revenue,
    RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM amazon_cleaned;

SELECT* FROM top_products

--DENSE RANK INSIDE CATEGORY
CREATE VIEW dense_inside AS
SELECT
    main_category,
    new_product_name,
    revenue,

    DENSE_RANK() OVER (
        PARTITION BY main_category
        ORDER BY revenue DESC
    ) AS category_rank

FROM amazon_cleaned;

--RUNNING TOTAL OF REVENUE
CREATE VIEW running_revenue AS
SELECT
    new_product_name,
    revenue,

    SUM(revenue) OVER (
        ORDER BY revenue
    ) AS running_revenue

FROM amazon_cleaned;

--MOVING AVERAGE OF RATINGS
CREATE VIEW mov_avg AS
SELECT
    new_product_name,
    rating,

    AVG(rating) OVER (
        ORDER BY rating
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_rating

FROM amazon_cleaned;


--CATEGORY-WISE AVG REVENUE
CREATE VIEW cat_wise_avg AS
SELECT
    main_category,
    AVG(revenue) AS avg_revenue,
    AVG(profit) AS avg_profit,
    AVG(rating) AS avg_rating

FROM amazon_cleaned

GROUP BY main_category

ORDER BY avg_revenue DESC;

--PRODUCTS ABOVE CATEGORY AVERAGE
WITH category_avg AS (

    SELECT
        *,
        AVG(revenue) OVER (
            PARTITION BY main_category
        ) AS avg_category_revenue

    FROM amazon_cleaned
)

SELECT
    new_product_name,
    main_category,
    revenue,
    avg_category_revenue

FROM category_avg

WHERE revenue > avg_category_revenue;

--MOST PROFITABLE PRODUCT IN EACH CATEGORY
WITH ranked_products AS (

    SELECT
        main_category,
        new_product_name,
        profit,

        ROW_NUMBER() OVER (
            PARTITION BY main_category
            ORDER BY profit DESC
        ) AS rn

    FROM amazon_cleaned
)

SELECT *
FROM ranked_products
WHERE rn = 1;

--CUSTOMER SEGMENT ANALYSIS
CREATE VIEW customer_segment AS
SELECT
    customer_segment,

    COUNT(*) AS total_products,
    SUM(revenue) AS total_revenue,
    SUM(profit) AS total_profit,
    AVG(rating) AS avg_rating

FROM amazon_cleaned

GROUP BY customer_segment;

