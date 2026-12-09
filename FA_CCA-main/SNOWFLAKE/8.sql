SELECT a.ticker AS stock_1, b.ticker AS stock_2,
       ROUND(COVAR_SAMP(a.log_ret, b.log_ret)*252, 6) AS ann_covariance
FROM fa_db.market.px_returns a
JOIN fa_db.market.px_returns b ON a.trade_date = b.trade_date
WHERE a.ticker IN ('TITAN','COALINDIA','APOLLOHOSP','BOSCHLTD','HDFCBANK')
  AND b.ticker IN ('TITAN','COALINDIA','APOLLOHOSP','BOSCHLTD','HDFCBANK')
  AND a.log_ret IS NOT NULL AND b.log_ret IS NOT NULL
GROUP BY a.ticker, b.ticker
ORDER BY a.ticker, b.ticker;