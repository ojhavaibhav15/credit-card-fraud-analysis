# Credit Card Fraud Detection Analysis

An end-to-end data analysis project that explores fraud patterns in credit card transaction records using **Python**, **PostgreSQL** and **Power BI**.

## Dashboard

![Fraud Detection Analytics dashboard](<img width="766" height="459" alt="Screenshot 2026-11-26 133453" src="https://github.com/user-attachments/assets/6f54af8b-8ff5-4ed0-bfa4-8dba34ee4f36" />
)

## Objective

To find where fraud appears most often in the data and answer questions such as:

- What is the overall fraud rate?
- Which transaction categories have the highest fraud rate?
- How does the fraud rate vary by state, city, gender and age?
- At which hours does fraud happen, and which merchants record the most fraud?
- How do fraudulent and legitimate transaction amounts differ?

## Dataset

Credit card transaction records sourced from [Kaggle](https://www.kaggle.com/).

## Tools Used

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| PostgreSQL | Answering business questions with SQL |
| Power BI | Interactive dashboard and visualisation |

## Workflow

1. **Clean and explore** the transaction data in Python.
2. **Query** the `credit_card_transactions` table in PostgreSQL.
3. **Visualise** key metrics and trends in Power BI.
4. **Document** insights and recommendations.

## SQL Analysis

The queries are in [credit_card_fraud_analysis.sql]("C:\Users\pandi\OneDrive\Desktop\credit _card _fraud _analysis.sql").

| Area | What the queries answer |
|---|---|
| Data quality | Record count, fraud flag distribution, missing values, duplicate transaction IDs |
| Overall fraud | Total, fraudulent and legitimate transactions, and fraud percentage |
| Transaction value | Total, fraudulent and legitimate amounts |
| Category | Fraud rate by category and top 5 categories by fraud count |
| Time | Fraud rate by hour and top 5 hours by fraud count |
| Age group | Fraud rate across age bands from below 20 to 60+ |
| Location | Top 10 states by fraud rate and top 10 cities by fraud count |
| Merchant | Top 10 merchants by fraud count, with fraud amount |
| Amount | Average, minimum and maximum amount for fraud and legitimate transactions |

Example: fraud rate by category

```sql
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(is_fraud) AS fraud_transactions,
    ROUND(100.0 * SUM(is_fraud) / COUNT(*), 2) AS fraud_rate
FROM credit_card_transactions
GROUP BY category
ORDER BY fraud_rate DESC;
```

## Key Metrics

| Metric | Value |
|---|---|
| Total transactions | 10K |
| Fraudulent transactions | 47 |
| Overall fraud rate | 0.47% |
| Total transaction amount | 684.13K |

## Key Findings

Values marked with `~` are approximate readings from the dashboard charts.

- **Category:** `shopping_net` has the highest fraud rate (~1.6%), followed by `grocery_pos` (~1.3%) and `misc_net` (~1.1%).
- **Low-fraud categories:** `entertainment`, `food_dining`, `home` and `personal_care` show no visible fraud.
- **State:** Alaska (AK) stands out at ~42%, far above the next states shown: NC, PA and MO (each below 5%).
- **City:** Collettsville and Manor show the highest fraud rates (66.67% each), followed by Wales (53.57%) and Browning (29.41%).
- **Gender:** The difference is small, with male customers at ~0.51% and the other group at ~0.43%.
- **Age:** The fraud rate shows isolated spikes, the largest being ~27% at around age 86.

> **Interpret with care:** The dataset view contains only 47 fraud cases. Very high rates for a particular city, state or age may come from only a few transactions. Check transaction counts before drawing conclusions.

## Dashboard Features

- KPI cards for total transactions, total fraud, fraud rate and transaction amount
- Fraud rate by category, state, city, gender and age
- Category slicer for interactive filtering

## Recommendations

1. Review `shopping_net`, `grocery_pos` and `misc_net` transactions for possible additional verification.
2. Compare fraud rate with fraud count and transaction volume before prioritising any group or location.
3. Apply a minimum transaction threshold when ranking cities, states or merchants.
4. Do not use age, gender or location alone to judge fraud risk.
5. Validate proposed monitoring rules on additional data before operational use.

See [business_insights.md]() for the analysis framework and detailed recommendations.

## How to Use

1. Download the dataset from Kaggle.
2. Clean and explore the data in Python.
3. Load the cleaned data into PostgreSQL as `credit_card_transactions`.
4. Run the queries in `credit_card_fraud_analysis.sql`. The script adds the `age` and `hour` columns, which must be filled with values before running the time and age queries.
5. Build or refresh the dashboard in Power BI Desktop.

## Limitations

- The findings are descriptive and do not establish what causes fraud.
- Fraud cases are rare in the data, so rates for small groups can be unstable.

## Data Privacy

Card numbers, names, street addresses and other personal data should not be published in this repository.

## Author

**Vaibhav Ojha**

- GitHub: [ojhavaibhav15](https://github.com/ojhavaibhav15)
- LinkedIn: [Vaibhav Ojha](https://www.linkedin.com/in/vaibhav-ojha-b361b6377)
