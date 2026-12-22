# 003: CI pipeline: build and test both halves

**Labels:** phase-1,complexity-M,agent-with-steer
**Suggested branch:** `feature/003-ci-pipeline`

## Goal
Every PR/MR runs lint and tests for `/client` and `/server` automatically.

## Scope
- In scope: one CI config file (GitHub Actions or GitLab CI, pick what the class uses), cached installs.
- Out of scope: deployment, coverage gates, security scanning.

## Constraints
- One job per half (client, server); cache node_modules between runs.
- The pipeline must fail when any test fails.

## Tests
Open a trivial branch that breaks a test on purpose; the pipeline must go red before merging.

## Definition of done
- A trivial branch shows both jobs green in CI before merge; the broken-test branch went red.
