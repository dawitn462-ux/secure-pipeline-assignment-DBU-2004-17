# secure-pipeline-assignment-DBU-2004-17
# Secure CI/CD Pipeline Assignment

## Project Overview

This project demonstrates the implementation of a **DevSecOps security pipeline** using GitHub Actions. It integrates automated security testing into the software development lifecycle to detect vulnerabilities, protect secrets, enforce security policies, and scan web applications.

## Security Workflow

The pipeline uses Gitleaks, Semgrep, Trivy, Checkov, and OWASP ZAP to automate security checks.

## Assignment Deliverables — 7 Steps

1. **Gitleaks – Failed Scan:** Introduced a test secret to verify that Gitleaks detects exposed credentials.
2. **Gitleaks – Successful Scan:** Removed the secret from Git history and verified that the scan passes.
3. **Initial SAST, SCA & IaC Findings:** Demonstrated security findings using Semgrep, Trivy, and Checkov.
4. **Security Remediation:** Fixed identified issues and verified that all Phase 2 security checks pass.
5. **Security Policy:** Created `security-policy.yaml` defining hard gates, soft warnings, and time-limited exceptions.
6. **Trivy Configuration:** Explained `ignore-unfixed: true` and its role in reducing unactionable vulnerability alerts.
7. **DAST Integration:** Integrated OWASP ZAP and configured `needs: build` to ensure the application builds successfully before scanning.

## Workflow Execution

The pipeline automatically runs through GitHub Actions when changes are pushed or pull requests are created. Security findings are reviewed and remediated before successful completion.

## Technologies Used

- GitHub Actions – CI/CD automation
- Gitleaks – Secret detection
- Semgrep – Static Application Security Testing (SAST)
- Trivy – Software Composition Analysis (SCA)
- Checkov – Infrastructure as Code security
- OWASP ZAP – Dynamic Application Security Testing (DAST)
- YAML – Workflow and security policy configuration

## Repository

[Secure CI/CD Pipeline Assignment](https://github.com/dawitn462-ux/secure-pipeline-assignment-DBU-2004-17)

**Conclusion:** This project demonstrates how automated security testing and policy enforcement can improve application security through continuous integration and continuous delivery.
