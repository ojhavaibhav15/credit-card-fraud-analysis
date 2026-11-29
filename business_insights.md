# Credit Card Fraud Detection Analysis

## Business Insights & Recommendations

**Project tools:** Python, PostgreSQL, Power BI\
**Database table:** `credit_card_transactions`\
**Dataset:** Credit card transaction records

> **Important:** Replace every `[Insert ...]` placeholder with the
> actual result from your SQL queries. Do not report example numbers as
> findings. A high fraud count and a high fraud rate are different
> measures; interpret both.

------------------------------------------------------------------------

## 1. Executive Summary

This project analyzes credit card transaction records to understand
fraudulent transaction patterns. Python is used for data cleaning and
exploratory data analysis, PostgreSQL for answering business questions,
and Power BI for presenting key metrics and trends.

**Key findings at a glance**

  Metric                                                         Result
  -------------------------------------------- ------------------------
  Total transactions                                  \[Insert result\]
  Fraudulent transactions                             \[Insert result\]
  Legitimate transactions                             \[Insert result\]
  Overall fraud rate                             \[Insert percentage\]%
  Total transaction value                             \[Insert amount\]
  Fraudulent transaction value                        \[Insert amount\]
  Fraudulent value as a share of total value     \[Insert percentage\]%

## 2. Category-Wise Fraud

**Business question:** Which transaction categories have the highest
fraud count and fraud rate?

**Results** - Category with the highest fraud count: \[Insert
category\] - Category with the highest fraud rate: \[Insert category\] -
Fraud rate in that category: \[Insert percentage\]%

**Observation:** \[Describe what the SQL results show. Compare fraud
count with fraud rate.\]

**Business insight:** A category with a high fraud count may simply have
a high transaction volume. The fraud rate provides additional context
about the proportion of transactions flagged as fraudulent.

**Recommendation:** Review categories with consistently elevated fraud
rates and consider additional verification or monitoring. Validate
findings against transaction volume before prioritizing action.

## 3. Time-Based Fraud

**Business question:** At which hours or days are fraudulent
transactions most common?

**Results** - Hour with the highest fraud count: \[Insert hour\] - Hour
with the highest fraud rate: \[Insert hour\] - Day with the highest
fraud count: \[Insert day\] - Day with the highest fraud rate: \[Insert
day\]

**Observation:** \[Describe the time-based pattern found in the
results.\]

**Business insight:** Time periods with higher observed fraud rates may
warrant closer review. A high count alone does not prove that a time
period is riskier if transaction volumes also differ.

**Recommendation:** Monitor unusual activity during periods with
consistently elevated fraud rates. Compare patterns across multiple days
or months before changing monitoring rules.

## 4. Age-Group Analysis

**Business question:** Which customer age groups have the highest fraud
count and fraud rate?

**Results** - Age group with the highest fraud count: \[Insert age
group\] - Age group with the highest fraud rate: \[Insert age group\] -
Fraud rate: \[Insert percentage\]%

**Observation:** \[Describe the age-group results, including the number
of transactions in each group.\]

**Business insight:** Differences between age groups are descriptive and
do not establish that age causes fraud.

**Recommendation:** Do not use age alone to determine fraud risk. Focus
on transaction behavior, unusual activity, and other validated risk
indicators.

## 5. Location-Wise Fraud

**Business question:** Which states or cities have the highest fraud
count and fraud rate?

**Results** - State with the highest fraud count: \[Insert state\] -
State with the highest fraud rate: \[Insert state\] - City with the
highest fraud count: \[Insert city and state\]

**Observation:** \[Describe the location-wise pattern and the
transaction volumes behind it.\]

**Business insight:** Geographic differences may reflect differences in
transaction volume, customer distribution, or other factors. Counts and
rates should be reviewed together.

**Recommendation:** Investigate unusual geographic patterns in
combination with customer history and transaction context. Avoid
treating a location as suspicious based on aggregate counts alone.

## 6. Merchant-Wise Fraud

**Business question:** Which merchants have the highest fraud count or
fraud rate?

**Results** - Merchant with the highest fraud count: \[Insert
merchant\] - Merchant with the highest fraud rate (after applying a
minimum transaction threshold): \[Insert merchant\] - Corresponding
fraud rate: \[Insert percentage\]%

**Observation:** \[Describe the merchant results and the number of
transactions supporting them.\]

**Business insight:** A merchant with a small number of transactions can
show an unstable or misleading fraud rate. Merchant comparisons should
use a reasonable minimum transaction count.

**Recommendation:** Review merchants with both meaningful transaction
volume and consistently elevated fraud rates. Investigate
transaction-level details before drawing conclusions.

## 7. Transaction Amount Analysis

**Business question:** How do transaction amounts differ between
fraudulent and legitimate transactions?

**Results**

  Measure               Fraudulent   Legitimate
  ------------------- ------------ ------------
  Transaction count     \[Insert\]   \[Insert\]
  Average amount        \[Insert\]   \[Insert\]
  Median amount         \[Insert\]   \[Insert\]
  Minimum amount        \[Insert\]   \[Insert\]
  Maximum amount        \[Insert\]   \[Insert\]

**Observation:** \[Compare average and median amounts. Mention whether
unusually large values appear in either group.\]

**Business insight:** Average amounts can be affected by extreme
transactions, so the median is useful as a second measure. Transaction
amount alone is not enough to classify a transaction as fraud.

**Recommendation:** Evaluate transaction amounts alongside customer
spending patterns, merchant information, time, and other risk
indicators.

## 8. Fraud Value and Financial Exposure

**Business question:** What share of the total transaction value is
associated with fraudulent transactions?

**Results** - Total transaction value: \[Insert amount\] - Fraudulent
transaction value: \[Insert amount\] - Fraudulent value percentage:
\[Insert percentage\]%

**Observation:** \[Explain the proportion of transaction value
associated with transactions labelled as fraudulent.\]

**Business insight:** Fraud count and fraud value measure different
aspects of the dataset. A small number of high-value transactions can
have a material effect on the total fraud value.

**Recommendation:** Prioritize investigation using both transaction
frequency and potential financial exposure, while following the
institution's risk policies.

## 9. Repeated Fraud Activity by Card

**Business question:** How many distinct cards have at least one
fraudulent transaction, and are there cards with repeated fraud records?

**Results** - Distinct cards with at least one fraud transaction:
\[Insert count\] - Highest number of fraud records for one card:
\[Insert count\]

**Observation:** \[Describe whether fraud records are concentrated among
a small number of card identifiers or spread across many cards.\]

**Business insight:** Repeated records associated with a card identifier
may warrant investigation, but the dataset alone may not explain the
circumstances or confirm a real-world account compromise.

**Recommendation:** Review repeated suspicious activity with appropriate
transaction context. Never publish raw card numbers or personally
identifying customer details in a public repository.

## 10. Data Quality Findings

**Checks performed** - Missing values in key columns: \[Insert
result\] - Duplicate transaction IDs: \[Insert result\] - Invalid or
negative transaction amounts: \[Insert result\] - Invalid `is_fraud`
values: \[Insert result\] - Missing `age` or `hour` values: \[Insert
result\]

**Observation:** \[Summarize data-quality issues found and any cleaning
performed.\]

**Business insight:** Data quality affects the reliability of analysis.
Missing, duplicated, or incorrectly typed values can distort metrics and
comparisons.

**Recommendation:** Document all cleaning decisions, validate the fraud
flag and date fields, and rerun key metrics after any data corrections.

## 11. Overall Recommendations

Based on the actual findings, consider the following actions:

1.  Monitor categories, time periods, merchants, or locations that show
    consistently elevated fraud rates.
2.  Review fraud count and fraud rate together to account for
    differences in transaction volume.
3.  Evaluate transaction amount alongside customer and transaction
    context.
4.  Investigate repeated suspicious activity using appropriate,
    privacy-safe procedures.
5.  Track both fraud frequency and fraudulent transaction value.
6.  Maintain data-quality checks before producing dashboards or reports.
7.  Validate any proposed fraud-monitoring rules against additional data
    before operational use.

## 12. Conclusion

The analysis uses Python, PostgreSQL, and Power BI to examine credit
card transaction data from multiple perspectives. SQL queries answer
business questions about fraud distribution, categories, transaction
amounts, time, geography, merchants, and customer age groups. The
findings can help identify patterns for further investigation and
support data-informed fraud monitoring.

The results are descriptive: they show patterns in the available dataset
and do not, by themselves, establish causation or prove that a
particular transaction or group is responsible for fraud.

------------------------------------------------------------------------

## Appendix: Results Log

Use this table to record the query output used to support each insight.

  -----------------------------------------------------------------------
  Analysis area           SQL query / result      Actual finding entered?
                          reference               
  ----------------------- ----------------------- -----------------------
  Overall fraud           Q1--Q5                  \[Yes/No\]

  Category                Category analysis       \[Yes/No\]
                          queries                 

  Time                    Hour/day analysis       \[Yes/No\]
                          queries                 

  Age group               Age-group analysis      \[Yes/No\]
                          query                   

  Location                State/city analysis     \[Yes/No\]
                          queries                 

  Merchant                Merchant analysis       \[Yes/No\]
                          queries                 

  Transaction amount      Amount analysis queries \[Yes/No\]

  Fraud value             Fraud value query       \[Yes/No\]

  Repeated card activity  Card analysis queries   \[Yes/No\]

  Data quality            Data quality queries    \[Yes/No\]
  -----------------------------------------------------------------------

**Privacy reminder:** Before publishing this project on GitHub, remove
or mask card numbers, names, street addresses, and other personal data.
Check the dataset's license and source terms before redistributing the
raw CSV.
