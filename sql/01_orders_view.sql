DROP VIEW IF EXISTS delivery;
CREATE VIEW delivery AS
WITH items AS (
  SELECT order_id, SUM(price) AS sales, SUM(freight_value) AS freight
  FROM order_items GROUP BY order_id
),
reviews AS (
  SELECT order_id, AVG(review_score) AS score
  FROM order_reviews GROUP BY order_id
)
SELECT o.order_id,
       c.customer_state AS state,
       to_char(o.order_purchase_timestamp, 'YYYY-MM') AS month,
       EXTRACT(EPOCH FROM o.order_delivered_customer_date
                        - o.order_purchase_timestamp) / 86400 AS delivery_days,
       CASE WHEN o.order_delivered_customer_date::date
               > o.order_estimated_delivery_date::date
            THEN 1 ELSE 0 END AS is_late,
       i.sales, i.freight, r.score
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN items i ON i.order_id = o.order_id
LEFT JOIN reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL;