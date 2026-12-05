WITH m AS (
  SELECT DATEFROMPARTS(YEAR(order_purchase_timestamp), MONTH(order_purchase_timestamp), 1) AS month_start,
         COUNT(*) AS delivered_orders,
         100.0*SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END)/COUNT(*) AS late_pct
  FROM orders
  WHERE order_status='delivered' AND order_delivered_customer_date IS NOT NULL
    AND order_purchase_timestamp >= '2017-01-01' AND order_purchase_timestamp < '2018-09-01'
  GROUP BY DATEFROMPARTS(YEAR(order_purchase_timestamp), MONTH(order_purchase_timestamp), 1)
)
SELECT month_start, delivered_orders, CAST(late_pct AS DECIMAL(5,2)) AS late_pct,
       CAST(late_pct - LAG(late_pct) OVER (ORDER BY month_start) AS DECIMAL(5,2)) AS change_pts
FROM m ORDER BY month_start;
