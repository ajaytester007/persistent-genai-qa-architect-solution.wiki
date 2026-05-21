\# Python Environment Stabilization Runbook



\## Objective



This runbook documents how to create, activate, validate, repair, and stabilize the Python runtime environment for the Persistent GenAI QA Architect Solution.



It supports:

\- FastAPI runtime execution

\- Flask API validation

\- pytest quality gates

\- synthetic healthcare test-data generation

\- PHI masking validation

\- local developer readiness



\---



\## Repository Context



Run these commands from the main application repository:



```powershell

cd C:\\GitHub\\persistent\_genai\_qa\_architect\_solution\\persistent\_genai\_qa\_architect\_solution

```



Validate location:



```powershell

pwd

dir requirements.txt

```



Expected:

\- `requirements.txt` is visible

\- `app`, `agents`, `tests`, `healthcare`, and `data\_quality` folders are present



\---



\## Step 1 - Create Virtual Environment



```powershell

py -3.12 -m venv .venv

```



Expected:

\- `.venv` folder created



\---



\## Step 2 - Activate Virtual Environment



```powershell

.\\.venv\\Scripts\\Activate.ps1

```



Expected:



```text

(.venv) PS C:\\GitHub\\persistent\_genai\_qa\_architect\_solution\\persistent\_genai\_qa\_architect\_solution>

```



\---



\## Step 3 - Upgrade Pip



```powershell

python -m pip install --upgrade pip

```



\---



\## Step 4 - Install Dependencies



```powershell

python -m pip install -r requirements.txt

```



\---



\## Step 5 - Validate Installed Packages



```powershell

python -m pip list

```



Expected key packages:

\- fastapi

\- uvicorn

\- Flask

\- pytest

\- Faker

\- requests

\- PyYAML

\- python-dotenv

\- pydantic



\---



\## Step 6 - Run Pytest Validation



```powershell

python -m pytest -q

```



Expected:



```text

11 passed

```



\---



\## Common Failure - requirements.txt Not Found



\### Symptom



```text

ERROR: Could not open requirements file

```



\### Root Cause



Command was run from the Wiki repository instead of the main application repository.



\### Fix



```powershell

cd C:\\GitHub\\persistent\_genai\_qa\_architect\_solution\\persistent\_genai\_qa\_architect\_solution

dir requirements.txt

python -m pip install -r requirements.txt

```



\---



\## Common Failure - Script Execution Blocked



\### Symptom



```text

running scripts is disabled on this system

```



\### Fix



```powershell

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\\.venv\\Scripts\\Activate.ps1

```



\---



\## Common Failure - Missing Uvicorn



\### Symptom



```text

No module named uvicorn

```



\### Fix



```powershell

python -m pip install uvicorn

```



Preferred fix:



```powershell

python -m pip install -r requirements.txt

```



\---



\## Full Environment Rebuild



Use this when dependency state appears corrupted.



```powershell

deactivate

Remove-Item -Recurse -Force .venv

py -3.12 -m venv .venv

.\\.venv\\Scripts\\Activate.ps1

python -m pip install --upgrade pip

python -m pip install -r requirements.txt

python -m pytest -q

```



Expected:

\- clean virtual environment

\- dependencies installed

\- tests passing



\---



\## Operational Readiness Checklist



| Validation | Command | Expected Result |

|---|---|---|

| Correct repo | `pwd` | main app repo |

| Dependency file | `dir requirements.txt` | file exists |

| Virtual environment | `.\\.venv\\Scripts\\Activate.ps1` | `.venv` active |

| Packages | `python -m pip list` | required packages present |

| Tests | `python -m pytest -q` | `11 passed` |



\---



\## Enterprise Engineering Value



This runbook supports:

\- deterministic local development

\- repeatable environment setup

\- dependency governance

\- CI/CD readiness

\- operational troubleshooting discipline

