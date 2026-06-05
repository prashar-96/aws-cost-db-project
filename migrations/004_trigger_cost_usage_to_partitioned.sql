CREATE OR REPLACE FUNCTION sync_cost_usage_to_partitioned()
RETURNS TRIGGER
AS $$
BEGIN

    INSERT INTO aws_cost_usage_partitioned
    (
        invoice_date,
        account_id,
        service_id,
        usage_quantity,
        cost,
        created_at
    )
    VALUES
    (
        NEW.invoice_date,
        NEW.account_id,
        NEW.service_id,
        NEW.usage_quantity,
        NEW.cost,
        NEW.created_at
    );

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_sync_cost_usage
AFTER INSERT
ON aws_cost_usage
FOR EACH ROW
EXECUTE FUNCTION sync_cost_usage_to_partitioned();