# Transaction and Merchant Data Analysis
A practice SQL analytics project using SQLite and seven synthetic payment records across four fictional merchants. No real financial data is used. Amounts are integer INR. Successful payment value is used as a revenue proxy, not actual merchant profit.

## Run
Install Python 3 and run `python run.py` from this directory. No external packages are required. The script creates an in-memory database and executes the seven queries.

## Files
- schema.sql: relational schema, primary and foreign keys, constraints.
- data.sql: synthetic records including failed, pending and unknown statuses.
- analysis.sql: joins, aggregation, HAVING, subqueries, CASE, CTE and ranking.
- run.py: reproducible execution.

## Expected checks
Seven transactions; three non-successful or unknown transactions; Alpha Retail has INR 1,100,000 in successful payments; Delta Books has zero transactions. Review and modify the queries to demonstrate your own understanding before using this as portfolio work.
