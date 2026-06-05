CREATE TABLE aws_cost_usage_partitioned (
    cost_usage_id BIGINT GENERATED ALWAYS AS IDENTITY,
    invoice_date DATE NOT NULL,
    account_id BIGINT NOT NULL,
    service_id BIGINT NOT NULL,
    usage_quantity NUMERIC(20,4) NOT NULL,
    cost NUMERIC(18,4) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (cost_usage_id, invoice_date)
)
PARTITION BY RANGE (invoice_date);

CREATE TABLE aws_cost_usage_2026_06
PARTITION OF aws_cost_usage_partitioned
FOR VALUES FROM ('2026-06-01')
TO ('2026-07-01');

CREATE TABLE aws_cost_usage_2026_07
PARTITION OF aws_cost_usage_partitioned
FOR VALUES FROM ('2026-07-01')
TO ('2026-08-01');

CREATE INDEX idx_partitioned_account_date
ON aws_cost_usage_partitioned(account_id, invoice_date);