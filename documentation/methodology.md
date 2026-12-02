# Project Methodology

## 1. Data Source

The analysis uses the Olist Brazilian E-Commerce Public Dataset from Kaggle.

The dataset contains historical information about customers, orders, payments, order items and reviews.

## 2. Data Preparation

- Imported the required CSV files into PostgreSQL.
- Used `order_id` and customer identifiers to connect related tables.
- Aggregated payment records at the order level.
- Aggregated review scores at the order level.
- Created SQL views to organise the analysis.

## 3. Customer Segmentation

Customers were grouped using their distinct order counts:

- One-Time Customer: exactly one order.
- Repeat Customer: more than one order.

The overall repeat purchase rate was calculated as:

Repeat Purchase Rate = (Repeat Customers / Total Unique Customers) × 100

## 4. Delivery Performance

Delivered orders with both actual and estimated delivery dates were classified using calendar dates:

- Early: actual delivery date was before the estimated date.
- On time: actual delivery date matched the estimated date.
- Late: actual delivery date was after the estimated date.

## 5. Customer Review Analysis

Review scores were aggregated by order.

- Negative review: average score of 2 or below.
- Positive review: average score of 4 or above.

Average review scores and negative review rates were compared across delivery categories.

## 6. 90-Day Repeat Purchase Analysis

For each customer, the first delivered order was identified.

Customers were included only when their first purchase occurred at least 90 days before the dataset's latest purchase timestamp.

A customer was classified as a repeat customer in this analysis if they made another delivered purchase strictly within the following 90 days.

Repeat purchase rates were compared across delivery performance categories.

## 7. Statistical Testing

A chi-square test of independence was used to examine whether 90-day repeat purchase status differed across delivery performance categories.

The significance level was set at 0.05.

The observed p-value was 0.5673, so the analysis did not find a statistically significant association.

## 8. Visualisation

Power BI was used to create an interactive dashboard showing:

- Customer retention KPIs
- Repeat purchase rates by delivery category
- Average review scores
- Negative review rates
- Customer purchase distribution
- Delivery performance distribution

## 9. Limitations

This is an observational analysis. The results identify patterns and associations but do not establish that delivery performance causes customers to make or avoid repeat purchases.</
