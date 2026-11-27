# Experiment 1 — Baseline

Range: `2020-01-01` <= `Subscription Date` < `2022-01-01`. Table has 100,000 rows.

## Without index

```text
-> Filter: ((customers.`Subscription Date` >= '2020-01-01') and (customers.`Subscription Date` < '2022-01-01'))  (cost=10218 rows=10986) (actual time=0.0559..444 rows=83109 loops=1)
    -> Table scan on customers  (cost=10218 rows=98896) (actual time=0.0491..333 rows=100000 loops=1)
```

## After `CREATE INDEX date_indx ON customers(\`Subscription Date\`)`

```text
-> Filter: ((customers.`Subscription Date` >= '2020-01-01') and (customers.`Subscription Date` < '2022-01-01'))  (cost=10218 rows=49448) (actual time=0.0458..351 rows=83109 loops=1)
    -> Table scan on customers  (cost=10218 rows=98896) (actual time=0.0414..265 rows=100000 loops=1)
```

## Finding

The index was not used: the plan is still a full table scan at the same cost (10218). The range returns 83,109 of 100,000 rows (~83%), so scanning is cheaper than index lookups.
