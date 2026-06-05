# AWS Cost Database Engineering Project

## Project Overview

This project is being built to learn Database Engineering concepts from scratch using PostgreSQL and AWS Cost & Usage data as the business use case.

The goal is to understand how to:

* Design database schemas
* Create tables and relationships
* Build migration files
* Create indexes
* Create views and materialized views
* Implement partitioning
* Design scalable cloud cost databases

---

# Project Structure

```text
aws_cost_db_project/
│
├── docs/
│
├── migrations/
│   ├── 001_create_aws_account.sql
│   ├── 002_create_aws_service.sql
│   ├── 003_create_aws_cost_usage.sql
│   └── 004_trigger_cost_usage_to_partitioned.sql
│
├── indexes/
│   └── 001_cost_usage_indexes.sql
│
├── views/
│   ├── 001_vw_cost_details.sql
│   └── 003_mv_account_cost_summary.sql
│
├── partitions/
│   └── 001_partition_aws_cost_usage.sql
│
├── queries/
│
└── README.md
```

---

# Database Design

## 1. aws_account

Stores AWS account information.

### Columns

| Column         | Type         |
| -------------- | ------------ |
| account_id     | BIGSERIAL    |
| account_number | VARCHAR(12)  |
| account_name   | VARCHAR(100) |
| status         | VARCHAR(20)  |
| created_at     | TIMESTAMP    |
| updated_at     | TIMESTAMP    |

### Purpose

Master table for AWS accounts.

---

## 2. aws_service

Stores AWS services.

### Examples

* EC2
* S3
* RDS
* Lambda
* CloudWatch

### Purpose

Lookup table used by cost records.

---

## 3. aws_cost_usage

Stores AWS cost and usage information.

### Columns

| Column         | Type          |
| -------------- | ------------- |
| cost_usage_id  | BIGSERIAL     |
| invoice_date   | DATE          |
| account_id     | BIGINT        |
| service_id     | BIGINT        |
| usage_quantity | NUMERIC(20,4) |
| cost           | NUMERIC(18,4) |
| created_at     | TIMESTAMP     |

### Relationships

* account_id → aws_account.account_id
* service_id → aws_service.service_id

### Purpose

Fact table storing AWS cost data.

---

# Index Design

## File

```text
indexes/001_cost_usage_indexes.sql
```

### Indexes Created

#### Date Index

```sql
CREATE INDEX idx_cost_usage_invoice_date
ON aws_cost_usage(invoice_date);
```

#### Account Index

```sql
CREATE INDEX idx_cost_usage_account_id
ON aws_cost_usage(account_id);
```

#### Composite Index

```sql
CREATE INDEX idx_cost_usage_account_date
ON aws_cost_usage(account_id, invoice_date);
```

### Purpose

Improve query performance for cost reporting and dashboards.

---

# Views

## View: vw_cost_details

Provides joined cost information.

### Joins

* aws_cost_usage
* aws_account
* aws_service

### Purpose

Simplify reporting queries.

---

# Materialized View

## mv_account_cost_summary

Precomputed account-level cost summary.

### Example Output

| account_name | total_cost |
| ------------ | ---------- |
| Production   | 600.75     |
| Development  | 426.25     |
| Testing      | 80.00      |

### Benefits

* Faster reporting
* Reduced aggregation cost
* Suitable for dashboards

### Refresh

```sql
REFRESH MATERIALIZED VIEW mv_account_cost_summary;
```

---

# Partitioning

## Parent Table

```sql
aws_cost_usage_partitioned
```

Partitioned by:

```sql
invoice_date
```

### Strategy

Range Partitioning

```sql
PARTITION BY RANGE(invoice_date)
```

---

## Monthly Partitions

### June 2026

```sql
aws_cost_usage_2026_06
```

### July 2026

```sql
aws_cost_usage_2026_07
```

### Benefits

* Faster date-based queries
* Easier maintenance
* Easier archival
* Better scalability

---

# Trigger-Based Data Synchronization

## Function

```sql
sync_cost_usage_to_partitioned()
```

### Purpose

Automatically copy records from:

```text
aws_cost_usage
```

to

```text
aws_cost_usage_partitioned
```

---

## Trigger

```sql
trg_sync_cost_usage
```

### Flow

```text
aws_cost_usage
      ↓
Trigger
      ↓
Partitioned Table
      ↓
Monthly Partitions
```

---

# Concepts Learned

* Database Schema Design
* Normalization
* Primary Keys
* Foreign Keys
* Lookup Tables
* Fact Tables
* Migration Files
* Indexing
* Composite Indexes
* Query Optimization Basics
* Views
* Materialized Views
* Trigger Functions
* PostgreSQL Triggers
* Range Partitioning
* Monthly Partitions
* Automatic Data Routing

---

# Next Topics

* Partition Pruning
* EXPLAIN ANALYZE Deep Dive
* Star Schema Design
* Fact and Dimension Tables
* Data Warehouse Design
* Retention Policies
* Query Optimization
* Large Scale AWS Cost Reporting Architecture
* Database Engineering Best Practices

```
```
