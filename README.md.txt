# Olist Customer Retention Analysis

An end-to-end data analytics project exploring customer retention, delivery performance, and customer satisfaction using the Olist Brazilian E-Commerce dataset.

## Project Overview

Why do some customers make another purchase while others never return?

This project investigates customer purchasing behaviour and explores how delivery performance and customer satisfaction relate to repeat purchases.

The project uses SQL for data analysis and Power BI for interactive visualisation.

## Research Questions

1. What percentage of customers make repeat purchases?
2. How does delivery performance relate to customer review scores?
3. Do customers receiving late deliveries have different 90-day repeat purchase rates?
4. How does customer revenue differ between one-time and repeat customers?

## Tools and Technologies

- PostgreSQL — data storage and SQL analysis
- pgAdmin — database management
- Power BI — dashboard and visualisation
- Git and GitHub — version control and project documentation

## Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset (Kaggle)

The analysis uses multiple related tables, including customers, orders, order items, order reviews, and order payments.

The dataset contains approximately 99,000 orders.

## Key Findings

- 96,096 unique customers were identified.
- 3.12% of customers made more than one purchase.
- Late-delivered orders had a 62.36% negative review rate, compared with 9.19% for early-delivered orders.
- The 90-day repeat purchase rate was 1.91% for early deliveries and 1.74% for late deliveries.
- The observed differences in 90-day repeat purchase rates were not statistically significant (p = 0.5673).

These findings describe associations in the dataset and do not establish causation.

## Project Structure

```text
Olist-Customer-Retention-Analysis/
│
├── data/
│
├── sql/
│   ├── 01_order_analysis.sql
│   ├── 02_order_revenue.sql
│   ├── 03_review_analysis.sql
│   ├── 04_90_day_retention_analysis.sql
│   └── 05_customer_segmentation.sql
│
├── dashboard/
│
├── documentation/
│   └── project_findings.md
│
├── README.md
└── .gitignore
```

## Dashboard
![Olist Customer Retention Dashboard](dashboard/screenshots/retention_dashboard.png)

### Download the Power BI Dashboard

[Download the Power BI Dashboard (.pbix)](https://drive.google.com/file/d/1z9aBUsIJEHxntt5FL0r-Pt3LP5UKkgzm/view?usp=sharing)

The Power BI file is hosted on Google Drive because it exceeds GitHub's individual file upload limit.

The Power BI dashboard explores:

- Customer retention KPIs
- 90-day repeat purchase rates by delivery performance
- Average customer review scores
- Negative review rates
- Customer purchase distribution
- Delivery performance distribution

The dashboard file and screenshots will be added to the `dashboard/` folder.

## Business Recommendations

- Investigate the reasons behind late deliveries.
- Monitor customer satisfaction across delivery categories.
- Track customer retention over consistent observation periods.
- Explore additional factors that may influence repeat purchases.

## Limitations

- The analysis uses historical transaction data.
- The project is observational and cannot establish causation.
- Repeat purchasing is evaluated using a defined 90-day observation window.
- Revenue represents payment value, not business profit.

## Project Status

SQL analysis and the initial Power BI dashboard are completed. Repository documentation and final portfolio preparation are in progress.