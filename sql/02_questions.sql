-- Q1: Do late orders get lower review scores?
SELECT is_late,
       COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct,
       ROUND(AVG(score), 2) AS avg_score
FROM delivery
GROUP BY is_late
ORDER BY is_late;


-- Q2: Which states have the highest late rate?
SELECT state,
       COUNT(*) AS orders,
       SUM(is_late) AS late_orders,
       ROUND(100.0 * AVG(is_late), 1) AS late_pct,
       ROUND(AVG(score), 2) AS avg_score
FROM delivery
GROUP BY state
HAVING COUNT(*) >= 100
ORDER BY late_pct DESC;

-- Q3: Which months have the highest late rate?
SELECT month,
       COUNT(*) AS orders,
       ROUND(100.0 * AVG(is_late), 1) AS late_pct,
       ROUND(AVG(score), 2) AS avg_score
FROM delivery
GROUP BY month
HAVING COUNT(*) >= 100
ORDER BY month;

-- Q4: Where is the time lost: seller side or carrier?
SELECT d.is_late,
       ROUND(AVG(EXTRACT(EPOCH FROM o.order_delivered_carrier_date::timestamp
             - o.order_purchase_timestamp) / 86400), 1) AS days_to_carrier,
       ROUND(AVG(EXTRACT(EPOCH FROM o.order_delivered_customer_date
             - o.order_delivered_carrier_date::timestamp) / 86400), 1) AS days_with_carrier
FROM delivery d
JOIN orders o ON o.order_id = d.order_id
GROUP BY d.is_late
ORDER BY d.is_late;