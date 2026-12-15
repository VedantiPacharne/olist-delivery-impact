# Business Recommendations

Based on the analysis of the Olist e-commerce dataset, the following recommendations aim to improve delivery performance and customer satisfaction.

## 1. Prioritize High-Delay Regions

### Evidence from Analysis
The following states recorded the highest late delivery rates among the analysed states:

| State | Late Delivery Rate |
|---|---:|
| Alagoas (AL) | 23.99% |
| Maranhão (MA) | 19.64% |
| Piauí (PI) | 16.00% |
| São Paulo (SP) | 5.90% |

São Paulo had the highest order volume but a considerably lower late delivery rate.

### Recommendation
The logistics team should investigate delivery partner performance, route coverage, and estimated delivery times in high-delay states. Prioritize AL, MA, and PI for corrective action.

- **Owner:** Logistics Operations Manager
- **KPI:** Late Delivery % by state
- **Success Measure:** Reduce late delivery rates in the identified states.

## 2. Monitor Sellers with High Late Delivery Rates

### Evidence from Analysis
One seller recorded 43 orders, of which 15 were delivered late, resulting in a late delivery rate of **34.88%**.

### Recommendation
Introduce a seller performance monitoring process. Review dispatch delays, order handover practices, and coordination with logistics partners for sellers with elevated late delivery rates.

- **Owner:** Seller Operations Team
- **KPI:** Seller-wise Late Delivery %
- **Success Measure:** Reduce the percentage of late orders among monitored sellers.

**Data Limitation:** The Gold table assigns one seller to each order using `MIN(seller_id)`. Therefore, seller-level findings should be interpreted with this limitation in mind.

## 3. Reduce Delivery Delays to Improve Customer Satisfaction

### Evidence from Analysis

| Delivery Delay | Average Review Score |
|---|---:|
| On time / early | 4.29 |
| 1–3 days late | 3.29 |
| 4–7 days late | 2.10 |
| 8+ days late | 1.70 |

The analysis shows a clear decline in average customer review scores as delivery delays increase.

### Recommendation
Introduce proactive delivery monitoring. Flag orders at risk of missing their estimated delivery dates and notify customers about delays before complaints arise.

- **Owner:** Customer Experience and Logistics Teams
- **KPIs:** Late Delivery %, Average Review Score, One-Star Review %
- **Success Measure:** Reduce long delivery delays and improve customer review scores.

## Conclusion

The analysis indicates an association between delivery delays and lower customer satisfaction. However, this does not establish causation. Improving regional logistics performance, monitoring seller delivery practices, and proactively communicating delays can help the business address key delivery-related issues.
