# Banking Operations & Transaction Analysis using PostgreSQL

## Overview
A portfolio project using a small simulated banking dataset to demonstrate SQL reporting relevant to banking operations. It analyses transaction performance, payment channels, branches, customer activity, account balances and reconciliation exceptions.

**Data notice:** All records are simulated. They are not real customer or bank records. The sample is small and is intended for SQL practice and portfolio demonstration, not for drawing conclusions about real banking operations.

## Database structure
Database: `Banking_operations` | Schema: `public`

| Table | Purpose |
|---|---|
| `branches` | Branch names and locations |
| `customers` | Simulated customer details |
| `accounts` | Customer accounts, branch links, types, statuses and balances |
| `transactions` | Transaction dates, channels, amounts and statuses |
| `reconciliation_records` | Ledger-to-statement comparison and reconciliation status |

Key relationships:
- `customers.customer_id` → `accounts.customer_id`
- `branches.branch_id` → `accounts.branch_id`
- `accounts.account_id` → `transactions.account_id`
- `transactions.transaction_id` → `reconciliation_records.transaction_id`

## Business questions
1. What are the transaction volume, value and completion rate?
2. How do transaction volumes and statuses differ by channel?
3. Which branches have the highest transaction activity and value?
4. Which customers have the highest transaction activity and value?
5. How are accounts and balances distributed by type and status?
6. What reconciliation exceptions require investigation?

## SQL concepts demonstrated
`SELECT`, `GROUP BY`, `ORDER BY`, `COUNT`, `SUM`, `AVG`, conditional aggregation with PostgreSQL `FILTER`, `ROUND`, `NULLIF`, `INNER JOIN`, arithmetic expressions and `ABS`.

## Results recorded during execution
- 20 transactions: 16 completed, 2 pending and 2 failed.
- Total recorded transaction value: ₹2,92,500; completion rate: 80%.
- 8 accounts: 7 active and 1 closed.
- Active current-account balance: ₹5,55,000.
- Active savings-account balance: ₹2,46,000.
- Total recorded account balance: ₹8,01,000.
- Reconciliation: 4 matched records and 1 mismatch, with a ₹500 difference.

Channel, branch and customer breakdowns are produced by the SQL queries. Interpret them only within this simulated sample.

## How to run
1. Open the `Banking_operations` database in DBeaver.
2. Open `business_analysis.sql`.
3. Execute each numbered query separately.
4. Review the result grid against the business question.

This is an analysis script for the database already created in DBeaver. It does not recreate the database or insert the original sample data.

## Portfolio summary
Analysed simulated banking operations data across customers, accounts, branches, transactions and reconciliation records using PostgreSQL joins, aggregations and conditional reporting.
