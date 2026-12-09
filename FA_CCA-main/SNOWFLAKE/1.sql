SELECT ticker,
       COUNT(*)                          AS row_count,
       COUNT(DISTINCT trade_date)        AS distinct_dates,
       MIN(trade_date)                   AS start_dt,
       MAX(trade_date)                   AS end_dt
FROM fa_db.market.px_raw
GROUP BY ticker
ORDER BY ticker;
