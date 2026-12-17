# EduTrack v1.0.0 Release Notes

Release date: 16/12/2026
Baseline tag: v1.0.0-prod

## Features
- Login and logout for administrators
- Protected student list with average scores
- Score colour bands (green, amber, red)

## Database
- Tables: users, students, results (see database/schema.sql)

## Known limitations
- No PDF export, single user role, no portfolio module

## QA summary
- Automated tests: 5 passed, 0 failed
- Manual test results: see docs/TEST_CASES.md

## Configuration items
- See docs/CI_Register.md

## v1.1.0 
- Release date: 16/12/2026
- CR-004: Add student portfolio module (file uploads, project showcase, lecturer feedback) Status : Deferred
- CR-003: optimised the student list query (501 queries down to 1)
- CR-001 and CR-002: fixed login for uppercase passwords and added PDF export
