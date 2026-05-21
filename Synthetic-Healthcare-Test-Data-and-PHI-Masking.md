\# Synthetic Healthcare Test Data and PHI Masking



\## Objective



This runbook documents the synthetic healthcare member generation strategy, PHI masking workflows, operational validation patterns, and API-driven test-data engineering capabilities implemented within the Persistent GenAI QA Architect Solution.



The framework supports:

\- synthetic healthcare test-data generation

\- PHI masking validation

\- API-driven test-data provisioning

\- healthcare-safe regression testing

\- HIPAA-aware QA modernization workflows



\---



\## Business Context



Enterprise healthcare systems frequently require:

\- non-production test data

\- HIPAA-safe validation datasets

\- repeatable regression inputs

\- masked member records

\- synthetic payer/member simulations



The solution demonstrates how synthetic healthcare records can be generated safely for operational QE workflows.



\---



\## Core Capabilities



| Capability | Purpose |

|---|---|

| Synthetic Member Generation | create healthcare-safe test data |

| PHI Masking | prevent sensitive-data exposure |

| API-Based Provisioning | automated test-data retrieval |

| Deterministic Payloads | repeatable regression testing |

| Faker Integration | realistic synthetic identities |

| FastAPI Exposure | operational API validation |



\---



\## Repository Context



Main application repository:



```powershell

cd C:\\GitHub\\persistent\_genai\_qa\_architect\_solution\\persistent\_genai\_qa\_architect\_solution

```



\---



\## Step 1 - Activate Virtual Environment



```powershell

.\\.venv\\Scripts\\Activate.ps1

```



\---



\## Step 2 - Start FastAPI Runtime



```powershell

python -m uvicorn app.fastapi\_concept:api --reload --port 8000

```



Expected:



```text

INFO: Uvicorn running on http://127.0.0.1:8000

```



\---



\## Step 3 - Validate Health Endpoint



```powershell

Invoke-RestMethod http://127.0.0.1:8000/health

```



Expected:

\- healthy API response

\- runtime operational



\---



\## Step 4 - Generate Synthetic Healthcare Members



```powershell

Invoke-RestMethod `

&#x20; -Uri http://127.0.0.1:8000/test-data/member `

&#x20; -Method POST `

&#x20; -ContentType "application/json" `

&#x20; -Body '{"count":2,"mask\_phi":true}'

```



\---



\## Expected Validation Result



| status | records\_generated |

|---|---|

| success | 2 |



\---



\## Operational Meaning



This validates:

\- FastAPI endpoint operational

\- POST contract functioning

\- synthetic member generation successful

\- PHI masking workflow active

\- JSON payload validation successful



\---



\## PHI Masking Strategy



The framework demonstrates masking for:



| Data Element | Example Strategy |

|---|---|

| Member Names | synthetic replacement |

| SSN | masked/obfuscated |

| DOB | synthetic date shifting |

| Address | generated values |

| Phone Numbers | randomized generation |

| Email | synthetic identities |



\---



\## Faker-Based Synthetic Data Generation



The solution leverages:



```python

Faker

```



to generate:

\- realistic names

\- addresses

\- phone numbers

\- dates

\- synthetic healthcare identifiers



This supports:

\- safer QA environments

\- deterministic regression testing

\- operational validation drills



\---



\## API Contract Validation



The synthetic member endpoint validates:

\- JSON request structure

\- request parsing

\- payload validation

\- response serialization

\- endpoint operational readiness



\---



\## Healthcare QA Engineering Value



The framework demonstrates enterprise-ready patterns for:

\- payer-system QA modernization

\- synthetic claims/member testing

\- HIPAA-safe regression execution

\- healthcare API validation

\- operational test-data governance



\---



\## Common Failure Scenarios



| Symptom | Likely Cause | Resolution |

|---|---|---|

| endpoint unavailable | FastAPI not running | start uvicorn |

| invalid JSON payload | malformed POST body | validate JSON |

| empty response | generation failure | validate Faker/runtime |

| module import error | dependency issue | reinstall requirements |



\---



\## Operational Readiness Checklist



| Validation | Expected Result |

|---|---|

| FastAPI runtime | operational |

| Health endpoint | healthy |

| POST endpoint | reachable |

| Synthetic data | generated |

| PHI masking | active |

| JSON response | valid |



\---



\## Enterprise Engineering Value



This workflow demonstrates:

\- healthcare-domain QA specialization

\- synthetic data governance

\- operational API validation

\- PHI-aware testing discipline

\- enterprise test-data engineering maturity

\- CI/CD-ready healthcare validation patterns

