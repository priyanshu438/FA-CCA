WITH raw AS (
    SELECT ticker,
           COUNT(*)                            AS raw_rows,
           COUNT(DISTINCT trade_date)          AS unique_dates,
           SUM(IFF(close IS NULL, 1, 0))       AS null_closes
    FROM fa_db.market.px_raw GROUP BY ticker),
cl AS (
    SELECT ticker, COUNT(*) AS aligned_rows, SUM(was_filled) AS gaps_filled
    FROM fa_db.market.px_clean GROUP BY ticker),
rt AS (
    SELECT ticker, COUNT(log_ret) AS return_rows
    FROM fa_db.market.px_returns GROUP BY ticker)
SELECT raw.ticker,
       raw.raw_rows,
       raw.raw_rows - raw.unique_dates AS duplicates_removed,
       raw.null_closes,
       cl.aligned_rows,
       cl.gaps_filled,
       rt.return_rows
FROM raw
JOIN cl ON raw.ticker = cl.ticker
JOIN rt ON raw.ticker = rt.ticker
ORDER BY raw.ticker;