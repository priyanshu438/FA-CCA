SELECT s.ticker,
       ROUND(AVG(s.log_ret)*252*100, 2)           AS ann_return_pct,
       ROUND(STDDEV(s.log_ret)*SQRT(252)*100, 2)  AS ann_vol_pct,
       ROUND(REGR_SLOPE(s.log_ret, m.log_ret), 4) AS beta
FROM fa_db.market.px_returns s
JOIN fa_db.market.px_returns m ON s.trade_date = m.trade_date AND m.ticker = 'NSEI'
WHERE s.ticker IN ('TITAN','COALINDIA','APOLLOHOSP','BOSCHLTD','HDFCBANK')
  AND s.log_ret IS NOT NULL AND m.log_ret IS NOT NULL
GROUP BY s.ticker
ORDER BY beta DESC;