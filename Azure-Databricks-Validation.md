# 6. Databricks Medallion Validation Architecture

```mermaid
flowchart LR

A[Raw Healthcare Data] --> B[Bronze Layer]

B --> C[Schema Validation]
B --> D[PII Validation]

C --> E[Silver Layer]

E --> F[Transformation Validation]
E --> G[Business Rule Validation]
E --> H[Reconciliation Validation]

F --> I[Gold Layer]

I --> J[Reporting Validation]
I --> K[Power BI]
I --> L[Tableau]

M[Great Expectations]
N[PySpark Validation]
O[SQL Reconciliation]

M --> E
N --> E
O --> I

I --> P[Governance KPI Dashboard]
```