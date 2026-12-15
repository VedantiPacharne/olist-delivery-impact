## Data Quality Notes

1. **Duplicate reviews:** 547 orders have more than one review. I will keep only the latest review per order for analysis.


2. **Order status:** I will exclude non-delivered orders when calculating delivery performance because their actual delivery dates are unavailable.

### Data Limitations

- **Multiple sellers per order:** Some orders contain products from multiple sellers. In the `fact_orders` table, `MIN(seller_id)` selects only one seller ID for each order. Therefore, the assigned seller may not represent all sellers involved in that order.



 ## Phase 4.2 — Statistical analysis
"After identifying the difference in average review scores using SQL, I used Python's SciPy library to perform a Mann-Whitney U test. The test showed a statistically significant difference between late and on-time orders. The effect size was approximately -0.55, indicating that late orders tended to receive substantially lower review scores."



# Olist E-Commerce Delivery Impact & Customer Satisfaction Analysis

## Project Overview

An end-to-end Business and Data Analytics project using the Brazilian Olist e-commerce dataset to investigate delivery performance, customer satisfaction, and repeat purchase behaviour.

The project uses SQL, Python, Microsoft Fabric, and Power BI to transform raw e-commerce data into actionable business insights.

## Business Problem

Late deliveries can negatively affect customer experience and business performance.

This project investigates:

- What percentage of orders are delivered late?
- How do delivery delays affect customer review scores?
- Which sellers and geographical regions experience higher late delivery rates?
- Are customers less likely to make repeat purchases when their first order is delayed?
- What actions can the business take to improve delivery performance?

## Tools & Technologies

- **SQL:** Data extraction, joins, aggregations, CTEs and business analysis.
- **Python:** Data analysis and statistical hypothesis testing using Pandas, NumPy and SciPy.
- **Microsoft Fabric:** Data ingestion, Lakehouse, notebooks and Gold table creation.
- **Power BI:** Interactive dashboards, DAX measures and business KPI reporting.
- **GitHub:** Project documentation and version control.

## Project Workflow

1. **Business Understanding:** Defined the business problem, stakeholders, KPIs and analytical questions.
2. **Data Ingestion & Quality:** Loaded nine source datasets and performed data quality checks.
3. **SQL Analysis:** Investigated delivery performance, customer reviews, seller performance, geographical trends and repeat purchases.
4. **Data Transformation:** Created Gold analytical tables for downstream analysis.
5. **Statistical Analysis:** Used the Mann-Whitney U test and effect size to examine differences in review scores between late and on-time deliveries.
6. **Dashboard Development:** Built a two-page Power BI dashboard for executive reporting and delivery/seller performance analysis.
7. **Business Recommendations:** Developed actionable recommendations and an improved delivery process.

## Key Findings

| Business Metric | Finding |
|---|---:|
| Delivered Orders | 96,203 |
| Late Orders | 7,822 |
| Late Delivery Rate | 8.13% |
| Average Review Score (on time/early) | 4.29 |
| Average Review Score (1–3 days late) | 3.29 |
| Average Review Score (4–7 days late) | 2.10 |
| Average Review Score (8+ days late) | 1.70 |

### Additional Insights

- Alagoas recorded a late delivery rate of 23.99% among the analysed states.
- One analysed seller recorded a 34.88% late delivery rate across 43 orders.
- Customers whose first delivered order was late had a 2.50% repeat purchase rate, compared with 3.05% for customers whose first delivered order was on time.
- Statistical testing indicated a substantial difference in review score distributions between late and on-time deliveries.

## Power BI Dashboard

The interactive dashboard contains two pages:

**Page 1 – Executive Summary**
- Key delivery and customer satisfaction KPIs.
- Monthly late delivery trends.
- Average review scores by delivery delay category.
- Date and state filters.

**Page 2 – Delivery & Seller Drilldown**
- Late delivery rates by customer state.
- Seller-level order and delivery performance.
- Conditional formatting to identify higher late delivery rates.

The exported two-page dashboard PDF is available in `05_outputs/`.

## Statistical Analysis

A Mann-Whitney U test was conducted to compare review score distributions between late and on-time delivered orders.

| Metric | Late Deliveries | On-Time Deliveries |
|---|---:|---:|
| Sample Size | 7,658 | 87,902 |
| Average Review Score | 2.57 | 4.29 |

- Mann-Whitney U statistic: 150,142,506.5
- p-value: Extremely small (reported as 0.0 by the computation)
- Effect size: -0.554

The results indicate a substantial difference in review score distributions. This is an association and does not establish causation.

## Repository Structure

```text
olist-delivery-impact/
│
├── 00_brief/
│   ├── business_recommendations.md
│   ├── to_be_process_flow.md
│   └── business_memo.md
│
├── 01_sql/
│
├── 02_notebooks/
│   ├── 01_ingest.ipynb
│   └── 02_gold_and_stats.ipynb
│
├── 03_powerbi/
│
├── 04_ai/
│
├── 05_outputs/
│   ├── fact_orders.csv
│   ├── dim_date.csv
│   └── olist_dashboard_report.pdf
│
├── README.md
└── analysis-log.md
```

## Limitations

- The analysis identifies associations between delivery delays and customer satisfaction, not causal relationships.
- Seller attribution in the Gold table uses `MIN(seller_id)` for multi-seller orders, which may affect seller-level findings.
- Some analytical measures use different population definitions and should not be compared without aligning their filters.
- The AI-based review classification layer was not implemented.

## Business Recommendations

1. Prioritize logistics improvements in high-delay geographical regions.
2. Monitor seller dispatch and delivery performance.
3. Introduce proactive delivery monitoring and customer notifications.

## Dataset

Source: Brazilian E-Commerce Public Dataset by Olist, available on Kaggle.

The project uses nine datasets covering orders, customers, order items, payments, reviews, products, sellers, geolocation and product category translation.

---

**Project Focus:** Business Analytics | Data Analytics | E-commerce | SQL | Python | Power BI
