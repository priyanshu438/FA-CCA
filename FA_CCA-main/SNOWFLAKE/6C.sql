SELECT trade_date,
       ROUND(open, 2) AS open, ROUND(high, 2) AS high,
       ROUND(low, 2)  AS low,  ROUND(close, 2) AS close, volume
FROM fa_db.market.px_clean
WHERE ticker = 'BOSCHLTD'
  AND trade_date >= '2024-11-01' AND trade_date < '2024-12-01'
ORDER BY trade_date;