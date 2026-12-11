-- Project 1: Credit Balance Aging
-- Total credit balance by payer
SELECT payer,
       COUNT(*) AS account_count,
       SUM(credit_balance) AS total_credit_balance
FROM billing_accounts
WHERE credit_balance > 0
GROUP BY payer
ORDER BY total_credit_balance DESC;

-- Age buckets
SELECT
  CASE
    WHEN age_days BETWEEN 0 AND 30 THEN '0-30 days'
    WHEN age_days BETWEEN 31 AND 60 THEN '31-60 days'
    WHEN age_days BETWEEN 61 AND 90 THEN '61-90 days'
    ELSE '91+ days'
  END AS age_bucket,
  COUNT(*) AS account_count,
  SUM(credit_balance) AS total_credit_balance
FROM billing_accounts
WHERE credit_balance > 0
GROUP BY
  CASE
    WHEN age_days BETWEEN 0 AND 30 THEN '0-30 days'
    WHEN age_days BETWEEN 31 AND 60 THEN '31-60 days'
    WHEN age_days BETWEEN 61 AND 90 THEN '61-90 days'
    ELSE '91+ days'
  END
ORDER BY total_credit_balance DESC;

-- Top 10 largest credit balances
SELECT TOP 10
  account_id, payer, credit_balance, age_days
FROM billing_accounts
WHERE credit_balance > 0
ORDER BY credit_balance DESC;
