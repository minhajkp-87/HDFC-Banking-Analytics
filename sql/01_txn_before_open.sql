
-- File: sql/01_txn_before_open.sql
-- Fixes: tab 3 defect 1
-- Reads: transactions, accounts
-- Makes: v_txn_open
-- Rule: flag a transaction dated before its account opened

DROP VIEW IF EXISTS v_txn_open;

CREATE VIEW v_txn_open AS
SELECT t.*,
       (t.txn_date < a.open_date) AS before_open
FROM transactions t
JOIN accounts a
    ON a.account_id = t.account_id;
