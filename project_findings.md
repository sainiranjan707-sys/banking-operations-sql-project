# Project Findings

All findings below describe a small simulated dataset and should not be generalised to real banking operations.

## Transaction performance
20 transactions were recorded: 16 completed, 2 pending and 2 failed. Total transaction value was ₹2,92,500 and the completed transaction rate was 80%.

## Channel and branch performance
Queries 2 and 3 in `sql/business_analysis.sql` provide transaction counts, status breakdowns and values by channel and branch. Use the executed DBeaver result grids for the exact breakdowns.

## Customer activity
Query 4 compares transaction counts, total transaction value and completed transaction counts by customer. These are descriptive results from the simulated sample only.

## Account distribution
- 3 active current accounts held ₹5,55,000.
- 4 active savings accounts held ₹2,46,000.
- 1 closed savings account had a balance of ₹0.
- Total recorded balance: ₹8,01,000.

## Reconciliation
- 4 records were Matched, with ₹0 total difference.
- 1 record was marked Mismatch, with a ₹500 difference.
- In a real operations process, the mismatch would require investigation.
