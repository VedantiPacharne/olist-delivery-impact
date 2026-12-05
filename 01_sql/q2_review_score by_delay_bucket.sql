WITH rev AS (
  SELECT order_id, review_score,
         ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answer_timestamp DESC) AS rn
  FROM reviews
), d AS (
  SELECT order_id,
         DATEDIFF(day, order_estimated_delivery_date, order_delivered_customer_date) AS days_vs_est
  FROM orders
  WHERE order_status='delivered' AND order_delivered_customer_date IS NOT NULL
    AND order_purchase_timestamp >= '2017-01-01' AND order_purchase_timestamp < '2018-09-01'
), b AS (
  SELECT d.order_id, r.review_score,
         CASE WHEN days_vs_est <= 0 THEN '1. On time or early'
              WHEN days_vs_est <= 3 THEN '2. 1-3 days late'
              WHEN days_vs_est <= 7 THEN '3. 4-7 days late'
              ELSE '4. 8+ days late' END AS bucket
  FROM d JOIN rev r ON r.order_id = d.order_id AND r.rn = 1
)
SELECT bucket, COUNT(*) AS orders,
       CAST(AVG(CAST(review_score AS FLOAT)) AS DECIMAL(4,2)) AS avg_score,
       CAST(100.0*SUM(CASE WHEN review_score=1 THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(5,2)) AS one_star_pct
FROM b GROUP BY bucket ORDER BY bucket;

