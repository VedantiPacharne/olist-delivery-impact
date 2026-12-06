## Data Quality Notes

1. **Duplicate reviews:** 547 orders have more than one review. I will keep only the latest review per order for analysis.


2. **Order status:** I will exclude non-delivered orders when calculating delivery performance because their actual delivery dates are unavailable.

### Data Limitations

- **Multiple sellers per order:** Some orders contain products from multiple sellers. In the `fact_orders` table, `MIN(seller_id)` selects only one seller ID for each order. Therefore, the assigned seller may not represent all sellers involved in that order.
