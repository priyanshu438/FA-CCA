SELECT ticker,
       ROUND(AVG(log_ret)*100, 4)              AS mean_daily_pct,
       ROUND(MEDIAN(log_ret)*100, 4)           AS median_daily_pct,
       ROUND(STDDEV(log_ret)*100, 4)           AS daily_vol_pct,
       ROUND(STDDEV(log_ret)*SQRT(252)*100, 2) AS ann_vol_pct,
       ROUND(SKEW(log_ret), 4)                 AS skewness,
       ROUND(KURTOSIS(log_ret), 4)             AS excess_kurtosis
FROM fa_db.market.px_returns
WHERE log_ret IS NOT NULL
GROUP BY ticker
ORDER BY ticker;