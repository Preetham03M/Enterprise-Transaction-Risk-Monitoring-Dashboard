# Enterprise Transaction Risk Monitoring Dashboard

An interactive Power BI dashboard for monitoring financial transaction activity and suspicious-transaction patterns, built with Power Query and DAX on the IBM synthetic financial transaction dataset.

The dashboard focuses on transaction volume, suspicious-transaction rate, payment channels, currencies, and known laundering-pattern structures. It is a monitoring and reporting project: the suspicious flag comes from the synthetic dataset, so the dashboard highlights labelled suspicious activity for review rather than detecting money laundering by itself.

## Key findings

- **5,078,345 transactions** were analysed, with **5,177 suspicious transactions (0.10%)**.
- **ACH is the highest-risk payment format by rate:** 0.75% of ACH transactions were suspicious, compared with 0.10% overall and about 0.04% for the next format, Bitcoin. ACH had 600,797 transactions and 4,483 suspicious transactions. Cheque had higher volume (1,864,331) but only 324 suspicious transactions (0.02%), so this is not only a volume effect.
- **US Dollar was the largest payment currency by transaction count** (about 1.90 million), followed by Euro (about 1.17 million).
- By receiving currency, **Saudi Riyal had the highest suspicious rate (0.42%)**. US Dollar had the highest suspicious count (1,912) but a rate of 0.10%, close to the overall rate.
- The pattern data contains **3,209 pattern transactions across 8 pattern types, 15 payment currencies, 2 payment formats, and about 2 thousand source accounts**.
- **Gather-Scatter** was the most common pattern (716 transactions, 22.31%), followed by **Scatter-Gather** (626, 19.51%) and **Stack** (466, 14.52%). The top two patterns together account for about 42% of pattern transactions.
- Daily trend analysis shows transaction volume falls sharply after **11 September 2022**. The suspicious-rate spike after that date comes from a low-volume period, so it should be compared separately from the main period.
- The account with the most suspicious transactions was **100428660** (243 suspicious out of 168,672 transactions, 0.14%).
- Using an alert threshold of **0.50%**, ACH is the only payment format that breaches the threshold.

## Currency handling

The dataset contains transactions in multiple currencies and does not provide exchange rates. Amounts in different currencies are therefore **not added together**, because a mixed-currency total would not have a meaningful unit. The dashboard compares currencies using transaction counts and suspicious-transaction rates. Monetary analysis would need a documented currency-conversion method before amounts could be compared across currencies.

## Dashboard pages

### Page 1 — Executive Dashboard

- Total Transactions, Payment Currencies, Payment Formats, Suspicious Transactions, and Suspicious Transaction % KPI cards
- Total Transactions by Payment Currency
- Suspicious Transaction % by Payment Format
- Slicers for Payment Format, Payment Currency, and Receiving Currency

### Page 2 — Detailed Analysis

- Total Transactions by Receiving Currency
- Suspicious Transaction % by Receiving Currency
- Total Transactions by Payment Format
- Suspicious Transactions by Payment Format

Comparing counts with rates separates high-volume segments from genuinely higher-risk segments.

### Page 3 — Pattern Analysis

- Pattern Transactions, Pattern Types, Pattern Payment Currencies, Pattern Payment Formats, and Pattern Accounts KPI cards
- Transaction distribution by laundering pattern
- Pattern distribution share

### Page 4 — Risk Investigation

- Daily suspicious-transaction rate and total transaction volume trend
- Top accounts by suspicious transactions
- Payment-format risk table with conditional formatting
- Alert rule: review any payment format with a suspicious rate above 0.50%

## Dashboard preview

### Executive Dashboard

![Executive Dashboard](Images/Page1%20Executive%20Dashboard.png)

### Detailed Analysis

![Detailed Analysis](Images/Page2%20Detailed%20Analysis.png)

### Pattern Analysis

![Pattern Analysis](Images/Page3%20Money%20Laundering%20Pattern%20Analysis.png)

### Risk Investigation

![Risk Investigation](Images/Page4%20Risk%20Investigation.png)

## Data model

Tables used in the Power BI model:

- `Reporting Transactions` — transaction-level reporting data
- `Patterns_Cleaned` — labelled laundering-pattern transactions
- `HI-Small_accounts` — account reference data

## DAX measures

Key measures include Total Transactions, Suspicious Transactions, Payment Currencies, Payment Formats, Pattern Transactions, Pattern Types, and:

```DAX
Suspicious Transaction % =
DIVIDE ( [Suspicious Transactions], [Total Transactions], 0 )

Pattern Payment Currencies =
DISTINCTCOUNT ( Patterns_Cleaned[Payment Currency] )

Pattern Payment Formats =
DISTINCTCOUNT ( Patterns_Cleaned[Payment Format] )

Pattern Accounts =
DISTINCTCOUNT ( Patterns_Cleaned[From Account] )
```

## Tools and skills

- Microsoft Power BI
- Power Query data cleaning and transformation
- DAX measures and KPI design
- Data visualisation and dashboard design
- Financial transaction and risk reporting

## Dataset and limitations

This project uses IBM synthetic financial transaction data created for AML research. No real customer or banking data is included.

- The suspicious and laundering labels are supplied by the synthetic dataset.
- Results describe this dataset and should not be treated as real-world bank risk rates.
- No exchange-rate table is included, so cross-currency amount totals are intentionally avoided.
- The Power BI file and full transaction dataset are not included in this repository because of file size; the repository contains the dashboard screenshots, documentation, and the accounts reference file.

## Project structure

```text
Enterprise-Transaction-Risk-Monitoring-Dashboard
├── Dataset
├── Images
├── README.md
└── validation_queries.sql
```
