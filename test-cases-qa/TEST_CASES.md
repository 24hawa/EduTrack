[TEST_CASES.md](https://github.com/user-attachments/files/36442054/TEST_CASES.md)
# Test Cases Document

**EduTrack: Student Portfolio & Assessment Management System**

| Field | Detail |
| :---- | :---- |
| Document ID | EDU-TST-001 |
| Version | 1.0.0 |
| Baseline | v1.0.0-prod (Product Baseline) |
| Course | DEQ3093 Software Configuration Management (A261) |
| Owner | QA Lead |
| Related documents | SRS (EDU-SRS-001), SDD (EDU-SDD-001) |

---

## 1\. Purpose and Scope

This document lists the test cases used to verify EduTrack v1.0.0 against the requirements in the SRS. Each test case is linked to a requirement ID so that it can be traced in the CSA Report.

## 2\. Test Environment

| Item | Detail |
| :---- | :---- |
| Application | EduTrack v1.0.0 (Laravel, PHP 8.2 or later) |
| Database | MySQL (development), SQLite in memory (automated tests and CI) |
| Browser | Chrome or Edge (latest) |
| Automation | `php artisan test` locally and GitHub Actions workflow `EduTrack CI` |
| Test data | Seeder: administrator `admin@edutrack.test` / `secret` and 50 sample students |

## 3\. Test Cases

Type: **A** \= automated (PHPUnit), **M** \= manual.

| TC ID | Requirement | Type | Description | Steps | Expected result |
| :---- | :---- | :---- | :---- | :---- | :---- |
| TC-001 | REQ-F-001 | A | Valid login succeeds | Submit a registered email and its correct password | Redirected to `/students` |
| TC-002 | REQ-F-002 | A | Wrong password rejected | Submit a registered email with a wrong password | Stays on login with an "Invalid credentials" error; no session |
| TC-003 | REQ-F-004 | A | Guest blocked from student list | Open `/students` without logging in | Redirected to `/login` |
| TC-004 | REQ-F-001 | A | Root address leads to login | Open `/` | Redirected to `/login` |
| TC-005 | REQ-F-003 | M | Logout | Log in, click Logout, then open `/students` | Returned to login; `/students` redirects to `/login` |
| TC-006 | REQ-F-005 | M | Student fields displayed | Log in and view the list | Each row shows matric, name and programme |
| TC-007 | REQ-F-006 | M | Average score correct | Pick one student, add their three scores from the database and divide by 3 | Displayed average equals the calculated value, rounded to 1 decimal |
| TC-008 | REQ-F-007 | M | Score colour bands | Find students with averages at or above 80, between 60 and 79.9, and below 60 | Badges are green, amber and red respectively |
| TC-009 | REQ-F-008 | M | Student count | Compare the count badge with the number of table rows | Both numbers are equal |
| TC-010 | REQ-F-009 | M | Seeder | Run `php artisan migrate:fresh --seed` | One administrator and 50 students with results are created |
| TC-011 | REQ-N-002 | M | Password hashed | Open the `users` table and view the password column | Value is a bcrypt hash starting with `$2y$`, not plain text |
| TC-012 | REQ-N-002 | M | CSRF protection | Send a POST to `/logout` without a CSRF token (for example with `curl -X POST -i <url>/logout`) | Server returns HTTP 419 |
| TC-013 | REQ-N-001 | M | Student list performance | Seed 500 students with 3 results each; log in and time the `/students` page | Page loads in 2 seconds or less |
| TC-014 | REQ-N-003 | M | Responsive layout | Resize the browser window to phone width on the login and student pages | Layout adapts; no content is cut off |
| TC-015 | REQ-N-006 | M | Unregistered email | Log in with an email that does not exist | "Invalid credentials" error is shown; no server error page |
| TC-016 | REQ-N-001 | M | Valid login succeeds | Login with a password containing uppercase letters | Redirected to `/students` |

## 4\. Test Execution Results (Product Baseline v1.0.0-prod)

Fill in after running the tests. Do not record a result that was not actually observed.

| TC ID | Date executed | Executed by | Actual result | Status (Pass / Fail) |
| :---- | :---- | :---- | :---- | :---- |
| TC-001 | 16 Dec 2026 | QA Lead | Valid login successfully redirected the user to `/students`.&nbsp; | Pass&nbsp; |
| TC-002 | 16 Dec 2026 | QA Lead | Invalid credentials error displayed. No session was created.&nbsp; | Pass&nbsp; |
| TC-003 | 16 Dec 2026 | QA Lead | Unauthenticated user was redirected to `/login`.&nbsp; | Pass&nbsp; |
| TC-004 | 16 Dec 2026 | QA Lead | Root address successfully redirected to `/login`.&nbsp; | Pass&nbsp; |
| TC-005 | 16 Dec 2026 | QA Lead | Logout succeeded and subsequent access to `/students` redirected to `/login`.&nbsp; | Pass&nbsp; |
| TC-006 | 16 Dec 2026 | QA Lead | Matric number, name and programme were displayed correctly for each student.&nbsp; | Pass&nbsp; |
| TC-007 | 16 Dec 2026 | QA Lead | Displayed average matched the calculated average, rounded to one decimal place.&nbsp; | Pass&nbsp; |
| TC-008 | 16 Dec 2026 | QA Lead | Green, amber and red badges were displayed according to the specified score ranges.&nbsp; | Pass&nbsp; |
| TC-009 | 16 Dec 2026 | QA Lead | Student count badge matched the total number of table rows.&nbsp; | Pass&nbsp; |
| TC-010 | 16 Dec 2026 | QA Lead | One administrator and 50 students with results were successfully created.&nbsp; | Pass&nbsp; |
| TC-011 | 16 Dec 2026 | QA Lead | Passwords were stored as bcrypt hashes beginning with `$2y$`, rather than plain text.&nbsp; | Pass&nbsp; |
| TC-012 | 16 Dec 2026 | QA Lead | Server returned HTTP 419 when a POST request was submitted without a CSRF token.&nbsp; | Pass&nbsp; |
| TC-013 | 16 Dec 2026 | QA Lead | Student list containing 500 students with three results each loaded within two seconds.&nbsp; | Pass&nbsp; |
| TC-014 | 16 Dec 2026 | QA Lead | Login and student pages adapted to mobile screen widths without content being cut off.&nbsp; | Pass&nbsp; |
| TC-015 | 16 Dec 2026 | QA Lead | Invalid credentials error displayed for an unregistered email without a server error.&nbsp; | Pass&nbsp; |
| TC-015 | 16 Dec 2026 | QA Lead | Valid login successfully redirected the user to `/students`.&nbsp; | Pass&nbsp; |

Summary

| Total | Passed | Failed | Not executed |
| :---- | :---- | :---- | :---- |
| 16 | 16 | 0 | 0 |

Automated test output

Paste the output of `php artisan test` here, and attach a screenshot.

```
(paste output here)
```
<img width="1451" height="366" alt="image1" src="https://github.com/user-attachments/assets/be234b5d-4e96-4141-acd5-2c442036b66d" />



## 5\. Defect Log

| Defect ID | Test case | Description | Linked CR | Status |
| :---- | :---- | :---- | :---- | :---- |
| 0 | 0 | No Defects found | 0 | Pass |

Defects found after the Product Baseline is frozen are raised as Change Requests and recorded in the CSA Report.

## 6\. Revision History

| Version | Date | Description | Author |
| :---- | :---- | :---- | :---- |
| 1.0.0 | 16 Dec 2026 | Initial test cases for the Product Baseline | QA Lead |

&nbsp;

