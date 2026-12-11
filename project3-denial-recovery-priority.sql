-- Project 3: Denial Recovery Priority List
-- Unappealed denials of $1,000+, ranked by payer
SELECT
  d.denial_id, d.account_id, d.payer,
  d.denial_reason, d.denied_amount,
  CASE
    WHEN d.denied_amount >= 3000 THEN 'High'
    WHEN d.denied_amount >= 1500 THEN 'Medium'
    ELSE 'Low'
  END AS priority,
  ROW_NUMBER() OVER (
    PARTITION BY d.payer
    ORDER BY d.denied_amount DESC
  ) AS rank_in_payer
FROM denials d
WHERE d.appealed = 'No'
  AND d.denied_amount >= 1000
ORDER BY d.denied_amount DESC;

-- Totals by priority
SELECT
  CASE
    WHEN denied_amount >= 3000 THEN 'High'
    WHEN denied_amount >= 1500 THEN 'Medium'
    ELSE 'Low'
  END AS priority,
  COUNT(*) AS denial_count,
  SUM(denied_amount) AS total_denied
FROM denials
WHERE appealed = 'No'
  AND denied_amount >= 1000
GROUP BY
  CASE
    WHEN denied_amount >= 3000 THEN 'High'
    WHEN denied_amount >= 1500 THEN 'Medium'
    ELSE 'Low'
  END
ORDER BY total_denied DESC;
