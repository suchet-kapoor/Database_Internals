-- Index on the filtered column.
-- To re-run the baseline: DROP INDEX date_indx ON customers;
CREATE INDEX date_indx ON customers(`Subscription Date`);
