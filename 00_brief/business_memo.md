# Business Memo: Improving Delivery Performance and Customer Satisfaction

**Project:** Olist E-Commerce Delivery Impact Analysis  
**Prepared for:** Business and Logistics Management Team  
**Subject:** Delivery delays and their impact on customer satisfaction

## 1. Executive Summary

This analysis examines delivery performance in the Olist e-commerce dataset to understand how late deliveries relate to customer satisfaction, identify high-delay regions and sellers, and recommend improvements.

The analysis identified an overall late delivery rate of **8.13%**, with clear differences in customer review scores across delivery delay categories.

## 2. Key Findings

- **Overall delivery performance:** Out of 96,203 delivered orders, 7,822 were delivered late.
- **Customer satisfaction:** Average review scores declined as delivery delays increased, from 4.29 for on-time or early deliveries to 1.70 for deliveries delayed by 8 or more days.
- **Regional performance:** Alagoas recorded a late delivery rate of 23.99%, followed by Maranhão at 19.64% and Piauí at 16.00%.
- **Seller performance:** One analysed seller recorded a 34.88% late delivery rate across 43 orders.
- **Repeat purchases:** Customers whose first delivered order was late had a lower repeat purchase rate (2.50%) than customers whose first delivered order was on time (3.05%).

## 3. Recommended Actions

1. **Improve regional logistics:** Investigate delivery routes and logistics partner performance in high-delay states, prioritizing AL, MA and PI.
2. **Strengthen seller monitoring:** Track seller-level dispatch and delivery performance and investigate consistently high late delivery rates.
3. **Introduce proactive delivery alerts:** Identify orders at risk of delay and communicate revised delivery expectations to customers.

## 4. Success Metrics

Management should monitor the following KPIs:

- Late Delivery %
- Late Delivery % by State
- Seller-wise Late Delivery %
- Average Review Score
- One-Star Review %
- Repeat Customer %

## 5. Conclusion

Delivery delays are strongly associated with lower customer review scores in the analysed dataset. Improving logistics coordination, monitoring seller performance, and communicating delivery delays proactively can help address the identified business problems.

**Analysis limitation:** The findings indicate associations, not proof of causation. Seller-level analysis also has a limitation because multi-seller orders are assigned to one seller in the Gold table using `MIN(seller_id)`.
