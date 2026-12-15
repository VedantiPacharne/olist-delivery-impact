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


### B. Delivered orders missing a delivery date (should be tiny)


**SQL Query:**
```sql
SELECT COUNT(*) FROM orders 
WHERE order_status='delivered' AND order_delivered_customer_date IS NULL;
```

**Observation:** [There were 8 such orders.]


### C. Orders with more than one review (needs dedupe)


**SQL Query:**
```sql
SELECT COUNT(*) FROM (SELECT order_id FROM reviews GROUP BY order_id HAVING COUNT(*) > 1) x;
```

**Observation:** [It identified 547 counts orders that have duplicate reviews
ie A total of 547 orders have more than one review, indicating potential duplicate review records that may require deduplication before analysis..]


### D. Date range


**SQL Query:**
```sql
SELECT MIN(order_purchase_timestamp), MAX(order_purchase_timestamp) FROM orders;
```

**Observation:** [Olist orders dataset covers purchases from 4 September 2016 to 17 October 2018, representing approximately two years of order history.]


### E. Orders with no review


**SQL Query:**
```sql
SELECT COUNT(*) FROM orders o LEFT JOIN reviews r ON r.order_id = o.order_id WHERE r.order_id IS NULL;

```

**Observation:** [A total of 768 orders have no matching customer review in the reviews table.]




5 Dec 2026


**SQL ANALYSIS**
**Q1 – Overall Late Rate**

- **Result:** Out of 96,203 delivered orders, 7,822 were late, giving an overall late delivery rate of 8.13%.
- **Manager takeaway:** Most orders were delivered on time, but around 8 out of every 100 were late. The operations team should investigate where these delays are concentrated.


**Q2 – Delivery Delay vs Customer Review Score**

- **Result:** Average review scores decrease from 4.29 for on-time orders to 1.70 for orders delayed by 8+ days. The 1-star review percentage increases from 6.60% to 69.81%.
- **Manager takeaway:** Longer delivery delays are strongly associated with lower customer satisfaction. The operations team should prioritise investigating orders with delays of 4 or more days.

**Q3 – Seller-wise Late Delivery Analysis**

- **Result:** The top-ranked seller has a late delivery rate of 34.88% across 43 orders, compared with the overall late delivery rate of 8.13%.
- **Manager takeaway:** Olist should investigate sellers with consistently high late delivery rates and identify whether their shipping processes need improvement.


**Q4 – Monthly Late Delivery Trend**

- **Result:** Late delivery rates fluctuated month by month, reaching a peak of 21.36% in March 2018. November 2017 also showed a sharp increase to 14.31%.
- **Manager takeaway:** The operations team should investigate the reasons for late delivery spikes, especially in November 2017 and February–March 2018. Higher order volumes may have contributed to delays, but this needs further investigation.



**Q5 – First Delivery Experience vs Repeat Purchase**

- **Result:** Customers whose first order arrived on time had a 3.05% repeat purchase rate, compared with 2.50% for customers whose first order was late.
- **Manager takeaway:** Late first deliveries are associated with a slightly lower repeat purchase rate, but the difference is small. Olist should focus on improving delivery experience while recognising that other factors may influence repeat purchases.



**1. Python Statistical Validation – your Mann-Whitney U test, p-value and effect size.**


**2. Power BI Dashboard Completion – the two dashboard pages you built and the key visuals.**
