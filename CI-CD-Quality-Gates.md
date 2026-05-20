# 2 CI/CD Quality Gate Architecture

```mermaid
flowchart LR

A[Developer Commit] --> B[GitHub Repository]

B --> C[GitHub Actions Pipeline]

C --> D[Build Validation]
C --> E[Unit Testing]
C --> F[API Regression]
C --> G[UI Automation]
C --> H[Data Quality Validation]

H --> I[SQL Reconciliation]
H --> J[PySpark Validation]
H --> K[Great Expectations]

D --> L[Quality Gate Engine]
E --> L
F --> L
G --> L
H --> L

L --> M{Pass Threshold?}

M -->|Yes| N[Deploy to Environment]
M -->|No| O[Block Release]

N --> P[Operational Monitoring]
```