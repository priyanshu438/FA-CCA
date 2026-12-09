SELECT ticker, trade_date, ROUND(idx100, 2) AS idx100
FROM (
    SELECT ticker, trade_date,
           100*close/FIRST_VALUE(close) OVER (PARTITION BY ticker ORDER BY trade_date) AS idx100
    FROM fa_db.market.px_clean
    WHERE ticker IN ('TITAN','COALINDIA','APOLLOHOSP','BOSCHLTD','HDFCBANK')
)
QUALIFY ROW_NUMBER() OVER (PARTITION BY ticker ORDER BY trade_date DESC) = 1
ORDER BY idx100 DESC;