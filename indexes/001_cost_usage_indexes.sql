CREATE INDEX idx_cost_usage_invoice_date
ON aws_cost_usage(invoice_date);

CREATE INDEX idx_cost_usage_account_id
ON aws_cost_usage(account_id);

CREATE INDEX idx_cost_usage_account_date
ON aws_cost_usage(account_id, invoice_date);