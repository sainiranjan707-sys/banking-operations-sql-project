# Data Dictionary (high-level)

## branches
`branch_id` (branch identifier), `branch_name` (branch name), `city` (branch city).

## customers
`customer_id` (customer identifier), `customer_name` (customer name).

## accounts
`account_id` (account identifier), `customer_id` (linked customer), `branch_id` (linked branch), `account_type`, `account_status`, `current_balance`.

## transactions
`transaction_id` (transaction identifier), `account_id` (linked account), `transaction_date`, `transaction_type`, `channel`, `amount`, `transaction_status`, `reference_code`.

## reconciliation_records
`reconciliation_id` (record identifier), `transaction_id` (linked transaction), `reconciliation_date`, `ledger_amount`, `statement_amount`, `reconciliation_status`.
