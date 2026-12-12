-- Use case 1: Running & rolling total
-- Tracking current sales with target sales
-- Providing insights into historical patterns
-- They aggregate sequence of members, and the aggregation is updated each time a new member is added (analysis over time)
-- Running total: Aggregate all values from beginning up to the current point without dropping off older data
/* Rolling total: Aggregate all values within a fixed time window (e.g. 30 days).
As new data is added, the oldest data point will be dropped */