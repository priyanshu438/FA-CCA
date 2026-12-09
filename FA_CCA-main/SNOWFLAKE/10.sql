SELECT ticker,
       ROUND(-PERCENTILE_CONT(0.05) WITHIN GROUP (ORDER BY log_ret)*100, 4)               AS hist_var_1d_pct,
       ROUND(-PERCENTILE_CONT(0.05) WITHIN GROUP (ORDER BY log_ret)*1000000, 2)           AS hist_var_1d_inr,
       ROUND(-PERCENTILE_CONT(0.05) WITHIN GROUP (ORDER BY log_ret)*1000000*SQRT(10), 2)  AS hist_var_10d_inr,
       ROUND((1.6449*STDDEV(log_ret) - AVG(log_ret))*100, 4)                              AS param_var_1d_pct,
       ROUND((1.6449*STDDEV(log_ret) - AVG(log_ret))*1000000, 2)                          AS param_var_1d_inr,
       ROUND((1.6449*STDDEV(log_ret) - AVG(log_ret))*1000000*SQRT(10), 2)                 AS param_var_10d_inr
FROM fa_db.market.px_returns
WHERE log_ret IS NOT NULL
  AND ticker IN ('TITAN','COALINDIA','APOLLOHOSP','BOSCHLTD','HDFCBANK')
GROUP BY ticker
ORDER BY ticker;