26 November 2026  

MS Fabric Free Trial Days Left : 35

The project in one line: How much do late deliveries hurt customer reviews and repeat purchases on Olist (a Brazilian marketplace), which sellers and regions drive it, and what should the business fix first?

## Step 2.5: Data Quality Checks

### A. Order Status Mix

**SQL Query:**
```sql
SELECT order_status, COUNT(*) AS n
FROM orders
GROUP BY order_status
ORDER BY n DESC;
```

**Results:**

| order_status | n |
| :--- | ---: |
| delivered | 96478 |
| shipped | 1107 |
| canceled | 625 |
| unavailable | 609 |
| invoiced | 314 |
| processing | 301 |
| created | 5 |
| approved | 2 |

**Observation:** [The orders table contains 96,478 delivered orders, making delivery the dominant order status, while the remaining orders are distributed across shipped, canceled, unavailable, invoiced, processing, created, and approved statuses.]
