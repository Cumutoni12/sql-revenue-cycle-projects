-- Project 2: Denial Analysis
-- Denials by payer
SELECT payer,
       COUNT(*) AS denial_count,
       SUM(denied_amount) AS total_denied
FROM denials
GROUP BY payer
ORDER BY total_denied DESC;

-- Denials by reason
SELECT denial_reason,
       COUNT(*) AS denial_count,
       SUM(denied_amount) AS total_denied
FROM denials
GROUP BY denial_reason
ORDER BY total_denied DESC;

-- Denials by code
SELECT denial_code,
       COUNT(*) AS denial_count,
       SUM(denied_amount) AS total_denied
FROM denials
GROUP BY denial_code
ORDER BY total_denied DESC;

-- Appeals by payer
SELECT payer,
       COUNT(*) AS denial_count,
       SUM(CASE WHEN appealed = 'Yes' THEN 1 ELSE 0 END)
         AS appealed_count
FROM denials
GROUP BY payer;

-- Largest denials, joined to billing accounts
SELECT TOP 5
  d.denial_id, d.account_id, d.payer,
  d.denial_reason, d.denied_amount,
  b.charge_amount, b.balance
FROM denials d
JOIN billing_accounts b
  ON d.account_id = b.account_id
ORDER BY d.denied_amount DESC;
