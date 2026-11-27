# SQL Partitioning Lab

Understanding how a date-range filter behaves on `customers` before and after an index, and later with table partitioning.

## Layout

- `experiment-1-baseline/` — index, query, observed plans
- `experiment-2-partitioning/` — pending

Schema is not included yet.

## Query

Both experiments run the same range filter:

```sql
EXPLAIN ANALYZE
SELECT * FROM customers
WHERE `Subscription Date` >= '2020-01-01'
  AND `Subscription Date` <  '2022-01-01';
```
