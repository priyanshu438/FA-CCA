WITH st AS (
    SELECT ticker, AVG(log_ret) AS m, STDDEV(log_ret) AS s
    FROM fa_db.market.px_returns WHERE log_ret IS NOT NULL GROUP BY ticker),
z AS (
    SELECT r.ticker, r.trade_date, r.log_ret, (r.log_ret - st.m)/st.s AS z_score
    FROM fa_db.market.px_returns r
    JOIN st ON r.ticker = st.ticker
    WHERE r.log_ret IS NOT NULL)
SELECT ticker, trade_date, ROUND(log_ret*100, 2) AS return_pct, ROUND(z_score, 2) AS z_score
FROM z
WHERE ABS(z_score) > 3
QUALIFY ROW_NUMBER() OVER (PARTITION BY ticker ORDER BY ABS(z_score) DESC) <= 2
ORDER BY ticker, ABS(z_score) DESC;