CREATE MATERIALIZED VIEW mv_account_cost_summary AS
SELECT
    aa.account_name,
    SUM(acu.cost) AS total_cost
FROM aws_cost_usage acu
JOIN aws_account aa
    ON acu.account_id = aa.account_id
GROUP BY aa.account_name;