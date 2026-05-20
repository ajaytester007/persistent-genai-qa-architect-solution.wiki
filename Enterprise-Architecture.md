# 3 API + UI + Data Validation Flow

```mermaid
flowchart TD

A[Frontend UI] --> B[API Gateway]

B --> C[Microservices Layer]

C --> D[Business Processing]
D --> E[Database Layer]

F[UI Automation Tests]
G[API Automation Tests]
H[SQL/Data Validation]

F --> A
G --> B
H --> E

H --> I[Source-to-Target Reconciliation]

I --> J[Data Quality KPIs]

J --> K[Governance Dashboard]

K --> L[Executive Reporting]
```