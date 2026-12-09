CREATE OR REPLACE VIEW fa_db.market.px_clean AS
WITH dedup AS (
    SELECT ticker, trade_date, open, high, low, close, volume
    FROM fa_db.market.px_raw
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ticker, trade_date
                               ORDER BY trade_date) = 1
),
spine AS (SELECT trade_date FROM dedup WHERE ticker = 'NSEI'),
tk    AS (SELECT DISTINCT ticker FROM dedup),
grid  AS (SELECT tk.ticker AS ticker, spine.trade_date AS trade_date
          FROM tk CROSS JOIN spine)
SELECT g.ticker,
       g.trade_date,
       LAST_VALUE(d.open  IGNORE NULLS) OVER (PARTITION BY g.ticker ORDER BY g.trade_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS open,
       LAST_VALUE(d.high  IGNORE NULLS) OVER (PARTITION BY g.ticker ORDER BY g.trade_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS high,
       LAST_VALUE(d.low   IGNORE NULLS) OVER (PARTITION BY g.ticker ORDER BY g.trade_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS low,
       LAST_VALUE(d.close IGNORE NULLS) OVER (PARTITION BY g.ticker ORDER BY g.trade_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS close,
       COALESCE(d.volume, 0)       AS volume,
       IFF(d.close IS NULL, 1, 0)  AS was_filled
FROM grid g
LEFT JOIN dedup d ON d.ticker = g.ticker AND d.trade_date = g.trade_date;