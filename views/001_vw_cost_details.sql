CREATE VIEW vw_cost_details AS
SELECT
    acu.cost_usage_id,
    acu.invoice_date,
    aa.account_name,
    aps.service_name,
    acu.usage_quantity,
    acu.cost
FROM aws_cost_usage acu
JOIN aws_account aa
    ON acu.account_id = aa.account_id
JOIN aws_service aps
    ON acu.service_id = aps.service_id;