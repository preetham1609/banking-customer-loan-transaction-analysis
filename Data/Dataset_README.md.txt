# Banking Customer, Loan & Transaction Intelligence Using SQL

## Project Overview
This project analyzes banking data using MySQL to understand customer banking behaviour, account balances, loan portfolio performance, transaction trends, and branch-level performance.

## Dataset Overview
- 1,072 customers
- 1,569 accounts
- 290 loans
- 43,781 transactions
- 50 branches
- 11 relational tables

## Tools & Technologies
- MySQL 8.0
- MySQL Workbench
- SQL

## Key Areas of Analysis
1. Transaction trends and transaction-type analysis
2. Customer segmentation and account balances
3. Loan portfolio and loan-status analysis
4. Branch-level transaction performance
5. Customer transaction behaviour
6. Advanced SQL analysis using joins, CTEs and window functions

## Key Findings
- Deposits recorded the highest transaction volume and total transaction value.
- Transfers had the highest average transaction amount.
- Branch 47 recorded the highest total transaction value.
- Large Enterprise customers held the highest combined account balance among active accounts.
- Active loans represented the largest share of the loan portfolio by count and principal amount.

## Project Structure
- Data/ - 11 CSV files
- SQL/ - banking_analytics.sql
- Results/
  - Query Results/
    - transaction_type_analysis.csv
    - yearly_transaction_analysis.csv
    - branch_performance_ranking.csv
- README.md

## Disclaimer
This project uses a synthetic banking dataset for educational and portfolio purposes. It does not contain actual customer banking records.