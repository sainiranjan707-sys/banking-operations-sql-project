-- Banking Operations & Transaction Analysis using PostgreSQL
-- Simulated portfolio dataset; database: Banking_operations; schema: public

-- 1. Transaction performance overview
SELECT
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (WHERE transaction_status = 'Completed') AS completed,
    COUNT(*) FILTER (WHERE transaction_status = 'Pending') AS pending,
    COUNT(*) FILTER (WHERE transaction_status = 'Failed') AS failed,
    SUM(amount) AS total_transaction_value,
    ROUND(COUNT(*) FILTER (WHERE transaction_status = 'Completed') * 100.0
          / NULLIF(COUNT(*), 0), 2) AS success_rate_percentage
FROM public.transactions;

-- 2. Channel performance
SELECT channel, COUNT(*) AS total_transactions,
       COUNT(*) FILTER (WHERE transaction_status = 'Completed') AS completed,
       COUNT(*) FILTER (WHERE transaction_status = 'Pending') AS pending,
       COUNT(*) FILTER (WHERE transaction_status = 'Failed') AS failed,
       SUM(amount) AS total_transaction_value
FROM public.transactions
GROUP BY channel
ORDER BY total_transactions DESC;

-- 3. Branch performance
SELECT b.branch_name, b.city,
       COUNT(t.transaction_id) AS total_transactions,
       SUM(t.amount) AS total_transaction_value,
       COUNT(*) FILTER (WHERE t.transaction_status = 'Completed') AS completed_transactions,
       COUNT(*) FILTER (WHERE t.transaction_status = 'Failed') AS failed_transactions
FROM public.branches b
JOIN public.accounts a ON b.branch_id = a.branch_id
JOIN public.transactions t ON a.account_id = t.account_id
GROUP BY b.branch_name, b.city
ORDER BY total_transaction_value DESC;

-- 4. Customer transaction analysis
SELECT c.customer_name,
       COUNT(t.transaction_id) AS total_transactions,
       SUM(t.amount) AS total_transaction_value,
       COUNT(*) FILTER (WHERE t.transaction_status = 'Completed') AS completed_transactions
FROM public.customers c
JOIN public.accounts a ON c.customer_id = a.customer_id
JOIN public.transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transaction_value DESC;

-- 5. Account analysis
SELECT account_type, account_status,
       COUNT(*) AS total_accounts,
       SUM(current_balance) AS total_balance,
       ROUND(AVG(current_balance), 2) AS average_balance
FROM public.accounts
GROUP BY account_type, account_status
ORDER BY account_type, account_status;

-- 6. Reconciliation summary
SELECT reconciliation_status,
       COUNT(*) AS total_records,
       SUM(ABS(ledger_amount - statement_amount)) AS total_difference
FROM public.reconciliation_records
GROUP BY reconciliation_status
ORDER BY reconciliation_status;

-- 7. Reconciliation detail
SELECT r.reconciliation_id, r.transaction_id,
       t.amount AS transaction_amount,
       r.ledger_amount, r.statement_amount,
       (r.ledger_amount - r.statement_amount) AS difference,
       r.reconciliation_status
FROM public.reconciliation_records r
JOIN public.transactions t ON r.transaction_id = t.transaction_id
ORDER BY r.reconciliation_id;
