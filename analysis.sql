-- Transaction volume by merchant, including inactive merchants
SELECT m.name, COUNT(t.txn_id) AS volume FROM merchants m LEFT JOIN txns t USING(merchant_id) GROUP BY m.merchant_id,m.name ORDER BY volume DESC;
-- Successful payment totals and average (amounts in INR)
SELECT m.name, SUM(t.amount) AS revenue, AVG(t.amount) AS average_payment FROM merchants m JOIN txns t USING(merchant_id) WHERE t.status='SUCCESS' GROUP BY m.merchant_id,m.name;
-- Merchants exceeding INR 1 million in successful payments
SELECT merchant_id,SUM(amount) AS revenue FROM txns WHERE status='SUCCESS' GROUP BY merchant_id HAVING SUM(amount)>1000000;
-- Non-successful transactions including unknown status
SELECT COUNT(*) AS non_success FROM txns WHERE status <> 'SUCCESS' OR status IS NULL;
-- Status breakdown
SELECT COALESCE(status,'UNKNOWN') AS payment_status,COUNT(*) AS volume,ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM txns),2) AS percentage FROM txns GROUP BY COALESCE(status,'UNKNOWN');
-- Above-average successful payments
SELECT * FROM txns WHERE status='SUCCESS' AND amount>(SELECT AVG(amount) FROM txns WHERE status='SUCCESS');
-- Rank merchants by successful payment value
WITH totals AS (SELECT m.name,COALESCE(SUM(CASE WHEN t.status='SUCCESS' THEN t.amount ELSE 0 END),0) AS revenue FROM merchants m LEFT JOIN txns t USING(merchant_id) GROUP BY m.merchant_id,m.name) SELECT *,DENSE_RANK() OVER(ORDER BY revenue DESC) AS revenue_rank FROM totals;
