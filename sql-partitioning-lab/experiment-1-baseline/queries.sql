-- Run before and after creating date_indx.
EXPLAIN ANALYZE
SELECT * FROM customers
WHERE `Subscription Date` >= '2020-01-01'
  AND `Subscription Date` <  '2022-01-01';
