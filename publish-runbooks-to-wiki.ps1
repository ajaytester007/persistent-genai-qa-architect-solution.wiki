$WikiPath = "C:\GitHub\persistent-genai-qa-architect-solution-wiki"

Set-Location $WikiPath

$homeContent = @"
# Persistent GenAI QA Architect Solution – Wiki Home

This Wiki documents how the Persistent GenAI QA Architect Solution was built, validated, troubleshot, and operationally proven.

## Runbook Index

1. Windows Developer Setup
2. Python Environment Setup
3. FastAPI Deployment and Validation
4. Flask Test Data Service
5. Synthetic Test Data and PHI Masking
6. Pytest Quality Gate Validation
7. Playwright Automation and Quality Gates
8. GitHub Actions CI/CD Pipeline
9. Git Troubleshooting and Recovery
10. Whisper / Faster-Whisper Transcription Troubleshooting
11. Operational Readiness Checklist

"@

$homeContent | Out-File -Encoding utf8 Home.md

$homeContent = @"
...
"@

$homeContent | Out-File -Encoding utf8 Home.md


$fastApiContent = @"
# FastAPI Deployment and Validation Runbook
...

## Activate Virtual Environment

```powershell
.\.venv\Scripts\Activate.ps1

"@

$fastApiContent | Out-File -Encoding utf8 FastAPI-Deployment-and-Validation.md