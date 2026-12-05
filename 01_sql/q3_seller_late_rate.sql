WITH seller_orders AS (
  SELECT oi.seller_id, o.order_id,
         MAX(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END) AS is_late
  FROM order_items oi JOIN orders o ON o.order_id = oi.order_id
  WHERE o.order_status='delivered' AND o.order_delivered_customer_date IS NOT NULL
  GROUP BY oi.seller_id, o.order_id
)
SELECT TOP 20 seller_id, COUNT(*) AS orders, SUM(is_late) AS late_orders,
       CAST(100.0*SUM(is_late)/COUNT(*) AS DECIMAL(5,2)) AS late_pct,
       RANK() OVER (ORDER BY 100.0*SUM(is_late)/COUNT(*) DESC) AS late_rank
FROM seller_orders
GROUP BY seller_id
HAVING COUNT(*) >= 30
ORDER BY late_pct DESC;
