# Banking Customer, Loan & Transaction Intelligence Using SQL

## Project Overview

This project focuses on analyzing a synthetic banking dataset using MySQL 8.0 to identify business insights related to customer accounts, banking transactions, branch performance, and loan portfolios.

The objective is to transform raw banking data into meaningful insights that can support business decision-making and performance analysis.

## Business Objectives

- Analyze banking transaction patterns and trends.
- Evaluate branch performance based on transaction volume and value.
- Examine customer account balances and account activity.
- Analyze loan portfolios based on loan status and principal amount.
- Identify key business trends using SQL queries.

## Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- GitHub

## Dataset Overview

The project uses a synthetic financial dataset containing 11 related tables.

| Dataset | Records |
|---|---:|
| Customers | 1,072 |
| Accounts | 1,569 |
| Loans | 290 |
| Transactions | 43,781 |
| Branches | 50 |
| Total Tables | 11 |

The dataset also includes supporting reference tables for banking relationships and transaction classifications.

**Note:** The dataset contains synthetic financial data and does not represent real customer information.

## SQL Analysis Performed

### 1. Transaction Type Analysis
- Analyzed transaction counts across different transaction types.
- Calculated total transaction value.
- Compared average transaction amounts.

### 2. Monthly & Yearly Transaction Analysis
- Analyzed transaction trends across months and years.
- Calculated transaction volume and total transaction value.
- Examined transaction activity over time.

### 3. Branch Performance Analysis
- Evaluated branch performance using transaction volume and value.
- Ranked branches using `ROW_NUMBER()` window functions.
- Identified the highest-performing branches.

### 4. Loan Status Analysis
- Analyzed loans based on their status.
- Calculated total loan counts and principal amounts.
- Compared average loan amounts and interest rates.

### 5. Customer & Account Analysis
- Examined customer account relationships.
- Analyzed active account balances.
- Compared account activity across customer segments.

## Key Business Insights

- **Deposits:** Deposit transactions recorded the highest transaction volume and total transaction value.
- **Transfers:** Transfer transactions recorded the highest average transaction amount.
- **Branch Performance:** Branch 47 generated the highest total transaction value.
- **Customer Segment:** Large Enterprise customers recorded the highest active account balance.
- **Loan Portfolio:** Active loans represented the largest share by loan count and principal amount.

## SQL Concepts Demonstrated

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN
- Aggregate Functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- Date Functions
- Data Aggregation and Ranking

## Project Structure

```text
banking-customer-loan-transaction-analysis/
│
├── Data/
│   ├── CSV Files
│   └── Dataset_README.md
│
├── SQL/
│   └── SQL Scripts
│
├── Results/
│   └── Query Results/
│
├── Screenshots/
│   └── SQL Analysis Screenshots
│
└── README.md
```

## Project Outcomes

This project provided practical experience in working with relational banking data, writing advanced SQL queries, analyzing financial transactions, evaluating branch performance, and extracting actionable business insights.

It demonstrates the application of SQL for business intelligence and data analysis.

---

**Project Category:** Banking Analytics | SQL | Data Analytics  
**Database:** MySQL 8.0  
**Author:** Preetham Reddy
