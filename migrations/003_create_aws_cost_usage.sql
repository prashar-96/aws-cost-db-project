CREATE TABLE aws_cost_usage (
    cost_usage_id BIGSERIAL PRIMARY KEY,

    invoice_date DATE NOT NULL,

    account_id BIGINT NOT NULL,

    service_id BIGINT NOT NULL,

    usage_quantity NUMERIC(20,4) NOT NULL,

    cost NUMERIC(18,4) NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_account
        FOREIGN KEY(account_id)
        REFERENCES aws_account(account_id),

    CONSTRAINT fk_service
        FOREIGN KEY(service_id)
        REFERENCES aws_service(service_id)
);