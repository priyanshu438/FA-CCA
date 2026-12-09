SELECT trade_date, roll_vol_pct
FROM (
    SELECT trade_date,
           ROUND(STDDEV(log_ret) OVER (ORDER BY trade_date
                 ROWS BETWEEN 29 PRECEDING AND CURRENT ROW)*SQRT(252)*100, 2) AS roll_vol_pct,
           ROW_NUMBER() OVER (ORDER BY trade_date) AS rn
    FROM fa_db.market.px_returns
    WHERE ticker = 'COALINDIA' AND log_ret IS NOT NULL
)
WHERE rn >= 30
ORDER BY trade_date;