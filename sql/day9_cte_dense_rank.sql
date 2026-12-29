WITH customer_total AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.segment,
        SUM(o.sales) AS total_sales
    FROM dbo.orders AS o
    INNER JOIN dbo.customers AS c
        ON o.customer_id = c.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name,
        c.segment
),
ranked_customers AS (
    SELECT
        customer_id,
        customer_name,
        segment,
        total_sales,
        DENSE_RANK() OVER (
            PARTITION BY segment
            ORDER BY total_sales DESC
        ) AS segment_rank
    FROM customer_total
)
SELECT
    customer_id,
    customer_name,
    segment,
    total_sales,
    segment_rank
FROM ranked_customers
WHERE segment_rank <= 2
ORDER BY segment, segment_rank, total_sales DESC;