# Olist Customer Retention Analysis

## 1. Project Overview

This project analyses customer purchasing behaviour in the Olist Brazilian E-Commerce dataset to understand repeat purchasing, delivery performance and customer satisfaction.

**Main research question:** Why don't customers come back?

## 2. Key Findings

### Customer Retention
- Total unique customers: 96,096
- One-time customers: 93,099
- Repeat customers: 2,997
- Overall repeat purchase rate: 3.12%

### Delivery and Customer Reviews

| Delivery performance | Average review score | Negative review rate |
|---|---:|---:|
| Early | 4.29 | 9.19% |
| On time | 4.04 | 12.27% |
| Late | 2.27 | 62.36% |

Late deliveries are associated with substantially poorer customer review scores.

### 90-Day Repeat Purchase Analysis

| Delivery performance | Eligible customers | Repeat customers | Repeat rate |
|---|---:|---:|---:|
| Early | 77,561 | 1,484 | 1.91% |
| On time | 943 | 20 | 2.12% |
| Late | 5,867 | 102 | 1.74% |

The differences in repeat purchase rates were not statistically significant (chi-square test, p = 0.5673).

## 3. Statistical Interpretation

The analysis indicates a strong descriptive association between late delivery and negative customer reviews.

However, the 90-day repeat purchase analysis did not find statistically significant evidence of a difference in repeat purchasing across delivery categories.

These findings do not establish causation.

## 4. Business Recommendations

1. Investigate the operational causes of late deliveries.
2. Monitor customer satisfaction across delivery categories.
3. Identify customers who may need additional engagement after a poor delivery experience.
4. Track repeat purchase behaviour using consistent observation windows.
5. Continue investigating other factors that may influence customer retention.

## 5. Limitations

- The dataset represents historical transactions rather than current customer behaviour.
- Repeat purchase is measured using delivered orders within a 90-day window.
- Delivery performance is classified using calendar dates.
- The analysis is observational and cannot establish causal relationships.
- Synthetic or simulated data is not used for these reported dataset findings.

## 6. Dataset Source

Olist Brazilian E-Commerce Public Dataset, available on Kaggle.
