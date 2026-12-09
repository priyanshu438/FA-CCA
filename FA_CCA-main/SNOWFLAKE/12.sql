WITH st AS (
    SELECT ticker, AVG(log_ret) AS m, STDDEV(log_ret) AS s
    FROM fa_db.market.px_returns WHERE log_ret IS NOT NULL GROUP BY ticker),
z AS (
    SELECT r.ticker, r.trade_date, r.log_ret, (r.log_ret - st.m)/st.s AS z_score
    FROM fa_db.market.px_returns r
    JOIN st ON r.ticker = st.ticker
    WHERE r.log_ret IS NOT NULL)
SELECT ticker,
       SUM(IFF(ABS(z_score) > 3, 1, 0)) AS outlier_days,
       SUM(IFF(z_score < -3, 1, 0))     AS crash_days,
       SUM(IFF(z_score >  3, 1, 0))     AS spike_days
FROM z
GROUP BY ticker
ORDER BY ticker;