USE DATABASE fa_db;
USE SCHEMA market;

CREATE OR REPLACE VIEW fa_db.market.px_raw AS
SELECT ticker,
       TO_DATE(TO_TIMESTAMP_NTZ(trade_date, 9)) AS trade_date,
       open, high, low, close, volume
FROM fa_db.market.all_prices;
