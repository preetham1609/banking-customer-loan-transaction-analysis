use banking_analytics;
select database();

CREATE TABLE account_types (
    account_type_id INT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL
);

CREATE TABLE account_statuses (
    account_status_id INT PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL
);

CREATE TABLE customer_types (
    customer_type_id INT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL
);

CREATE TABLE loan_statuses (
    loan_status_id INT PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL
);

CREATE TABLE transaction_types (
    transaction_type_id INT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL
);

CREATE TABLE addresses (
    address_id INT PRIMARY KEY,
    street VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100),
    address_id INT,
    FOREIGN KEY (address_id) REFERENCES addresses(address_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dob DATE,
    address_id INT,
    customer_type_id INT,
    FOREIGN KEY (address_id) REFERENCES addresses(address_id),
    FOREIGN KEY (customer_type_id) REFERENCES customer_types(customer_type_id)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type_id INT,
    account_status_id INT,
    balance DECIMAL(12,2),
    opening_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (account_type_id) REFERENCES account_types(account_type_id),
    FOREIGN KEY (account_status_id) REFERENCES account_statuses(account_status_id)
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    account_id INT,
    loan_status_id INT,
    principal_amount DECIMAL(12,2),
    interest_rate DECIMAL(6,4),
    start_date DATE,
    estimated_end_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    FOREIGN KEY (loan_status_id) REFERENCES loan_statuses(loan_status_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_origin_id INT,
    account_destination_id INT,
    transaction_type_id INT,
    amount DECIMAL(12,2),
    transaction_date DATETIME,
    branch_id INT,
    description VARCHAR(255),
    FOREIGN KEY (account_origin_id) REFERENCES accounts(account_id),
    FOREIGN KEY (account_destination_id) REFERENCES accounts(account_id),
    FOREIGN KEY (transaction_type_id) REFERENCES transaction_types(transaction_type_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

SHOW TABLES;

select * from account_types;
select * from account_statuses;
select * from customer_types;
select * from loan_statuses;
SELECT * FROM transaction_types;
select * from addresses;

SELECT * FROM loans LIMIT 10;

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'loans', COUNT(*) FROM loans
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'branches', COUNT(*) FROM branches
UNION ALL
SELECT 'addresses', COUNT(*) FROM addresses
UNION ALL
SELECT 'account_types', COUNT(*) FROM account_types
UNION ALL
SELECT 'account_statuses', COUNT(*) FROM account_statuses
UNION ALL
SELECT 'customer_types', COUNT(*) FROM customer_types
UNION ALL
SELECT 'loan_statuses', COUNT(*) FROM loan_statuses
UNION ALL
SELECT 'transaction_types', COUNT(*) FROM transaction_types;

SELECT
    COUNT(*) AS total_transactions,
    SUM(transaction_id IS NULL) AS missing_transaction_ids,
    SUM(account_origin_id IS NULL) AS missing_origin_accounts,
    SUM(account_destination_id IS NULL) AS missing_destination_accounts,
    SUM(transaction_type_id IS NULL) AS missing_transaction_types,
    SUM(amount IS NULL) AS missing_amounts,
    SUM(transaction_date IS NULL) AS missing_dates,
    SUM(branch_id IS NULL) AS missing_branches
FROM transactions;

SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT
    tt.type_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount,
    ROUND(AVG(t.amount), 2) AS average_amount
FROM transactions t
JOIN transaction_types tt
    ON t.transaction_type_id = tt.transaction_type_id
GROUP BY tt.type_name
ORDER BY total_amount DESC;

SELECT
    YEAR(transaction_date) AS transaction_year,
    MONTH(transaction_date) AS transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY
    transaction_year,
    transaction_month;
    
SELECT
    YEAR(transaction_date) AS transaction_year,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT MONTH(transaction_date)) AS months_covered,
    MIN(transaction_date) AS first_transaction,
    MAX(transaction_date) AS last_transaction,
    ROUND(SUM(amount), 2) AS total_amount
FROM transactions
GROUP BY YEAR(transaction_date)
ORDER BY transaction_year;

SELECT
    YEAR(transaction_date) AS transaction_year,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
WHERE transaction_date >= '2020-01-01'
  AND transaction_date < '2024-01-01'
GROUP BY YEAR(transaction_date)
ORDER BY transaction_year;

SELECT
    b.branch_id,
    b.branch_name,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_amount,
    ROUND(AVG(t.amount), 2) AS average_amount
FROM branches b
JOIN transactions t
    ON b.branch_id = t.branch_id
GROUP BY
    b.branch_id,
    b.branch_name
ORDER BY total_amount DESC
limit 5;

SELECT
    b.branch_name,
    COUNT(t.transaction_id) AS total_transactions
FROM branches b
JOIN transactions t
    ON b.branch_id = t.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_transactions DESC
LIMIT 5;

SELECT
    ct.type_name AS customer_type,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(a.account_id) AS total_accounts,
    ROUND(SUM(a.balance), 2) AS total_balance,
    ROUND(AVG(a.balance), 2) AS average_account_balance
FROM customers c
JOIN customer_types ct
    ON c.customer_type_id = ct.customer_type_id
JOIN accounts a
    ON c.customer_id = a.customer_id
WHERE a.account_status_id = 1
GROUP BY ct.type_name
ORDER BY total_balance DESC;

SELECT
    ls.status_name AS loan_status,
    COUNT(l.loan_id) AS total_loans,
    ROUND(SUM(l.principal_amount), 2) AS total_principal,
    ROUND(AVG(l.principal_amount), 2) AS average_loan_amount,
    ROUND(AVG(l.interest_rate) * 100, 2) AS average_interest_rate
FROM loans l
JOIN loan_statuses ls
    ON l.loan_status_id = ls.loan_status_id
GROUP BY ls.status_name
ORDER BY total_principal DESC;

SELECT
    ct.type_name AS customer_type,
    COUNT(l.loan_id) AS total_loans,
    ROUND(SUM(l.principal_amount), 2) AS total_loan_principal,
    SUM(CASE
        WHEN l.loan_status_id = 3 THEN 1
        ELSE 0
    END) AS overdue_loans,
    ROUND(SUM(CASE
        WHEN l.loan_status_id = 3 THEN l.principal_amount
        ELSE 0
    END), 2) AS overdue_principal
FROM customers c
JOIN customer_types ct
    ON c.customer_type_id = ct.customer_type_id
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN loans l
    ON a.account_id = l.account_id
GROUP BY ct.type_name
ORDER BY total_loan_principal DESC;

WITH customer_balances AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        COUNT(a.account_id) AS total_accounts,
        SUM(a.balance) AS total_balance
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    WHERE a.account_status_id = 1
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
),
ranked_customers AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY total_balance DESC
        ) AS balance_rank
    FROM customer_balances
)
SELECT *
FROM ranked_customers
WHERE balance_rank <= 10
ORDER BY balance_rank;

WITH customer_transactions AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        COUNT(t.transaction_id) AS total_transactions,
        SUM(t.amount) AS total_transaction_amount
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_origin_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
),
ranked_customers AS (
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY total_transaction_amount DESC
        ) AS transaction_rank
    FROM customer_transactions
)
SELECT *
FROM ranked_customers
WHERE transaction_rank <= 10
ORDER BY transaction_rank;

SELECT
    ct.type_name AS customer_type,
    tt.type_name AS transaction_type,
    COUNT(t.transaction_id) AS total_transactions,
    ROUND(SUM(t.amount), 2) AS total_amount,
    ROUND(AVG(t.amount), 2) AS average_amount
FROM customers c
JOIN customer_types ct
    ON c.customer_type_id = ct.customer_type_id
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_origin_id
JOIN transaction_types tt
    ON t.transaction_type_id = tt.transaction_type_id
GROUP BY
    ct.type_name,
    tt.type_name
ORDER BY
    ct.type_name,
    total_transactions DESC;
    
    SELECT
    at.type_name AS account_type,
    COUNT(a.account_id) AS total_accounts,
    ROUND(SUM(a.balance), 2) AS total_balance,
    ROUND(AVG(a.balance), 2) AS average_balance
FROM accounts a
JOIN account_types at
    ON a.account_type_id = at.account_type_id
WHERE a.account_status_id = 1
GROUP BY at.type_name
ORDER BY total_balance DESC;

WITH yearly_transactions AS (
    SELECT
        YEAR(transaction_date) AS transaction_year,
        SUM(amount) AS total_amount
    FROM transactions
    GROUP BY YEAR(transaction_date)
),
yearly_comparison AS (
    SELECT
        transaction_year,
        ROUND(total_amount, 2) AS total_amount,
        LAG(total_amount) OVER (
            ORDER BY transaction_year
        ) AS previous_year_amount
    FROM yearly_transactions
)
SELECT
    transaction_year,
    total_amount,
    ROUND(previous_year_amount, 2) AS previous_year_amount,
    ROUND(
        (total_amount - previous_year_amount)
        / previous_year_amount * 100, 2
    ) AS growth_percentage
FROM yearly_comparison
ORDER BY transaction_year;

WITH branch_performance AS (
    SELECT
        b.branch_id,
        b.branch_name,
        COUNT(t.transaction_id) AS total_transactions,
        ROUND(SUM(t.amount), 2) AS total_amount
    FROM branches b
    JOIN transactions t
        ON b.branch_id = t.branch_id
    GROUP BY b.branch_id, b.branch_name
),
branch_rankings AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY total_amount DESC
        ) AS value_rank,
        ROW_NUMBER() OVER (
            ORDER BY total_transactions DESC
        ) AS volume_rank
    FROM branch_performance
)
SELECT *
FROM branch_rankings
ORDER BY value_rank
LIMIT 10;