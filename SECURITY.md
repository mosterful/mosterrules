# Security

Report a vulnerability through GitHub Private Vulnerability Reporting only: <https://github.com/mosterful/mosterrules/security/advisories/new>. On this repository, open the **Security** tab and choose **Report a vulnerability**. That opens a private security advisory.

Never report a vulnerability in an issue or in a pull request comment.

## Scope

Reports cover everything in this repository, including the rules, templates, workflows, and `scripts/open-pr.sh`.

## High-risk path gate

On `qa`, `.github/workflows/high-risk-path-gate.yml` runs on `pull_request`, so a pull request can edit that workflow file itself. That is an accepted residual risk: `master` still enforces the repository owner's human approval, Code Owners, and last-push approval, and every `qa` pull request receives a clean code review by a reviewing agent or lead before merge.

## What to expect

The code owner reads the report and replies on the advisory.
