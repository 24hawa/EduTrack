[SRS.md](https://github.com/user-attachments/files/36383676/SRS.md)
# Software Requirements Specification (SRS)

**EduTrack: Student Portfolio & Assessment Management System**

| Field | Detail |
|---|---|
| Document ID | EDU-SRS-001 |
| Version | 1.0.0 |
| Baseline | v1.0.0-req (Requirement Baseline) |
| Course | DEQ3093 Software Configuration Management (A261) |
| Date | 15 December 2026 |
| Owner | Project Manager |
| Status | Approved |

---

## 1. Introduction

### 1.1 Purpose
This document specifies the user, functional and non-functional requirements for EduTrack version 1.0.0. It is the Requirement Baseline: after it is tagged `v1.0.0-req`, any change to it must go through the Change Request (CR) process.

### 1.2 Scope
EduTrack is a small web-based system that lets an administrator log in securely and view students together with their assessment results. Version 1.0.0 covers authentication, a protected student list, and average score reporting. It is the base product for the SCM exercise in this assignment.

### 1.3 Definitions

| Term | Meaning |
|---|---|
| SCM | Software Configuration Management |
| CI | Configuration Item |
| CR | Change Request |
| CCB | Change Control Board |
| Administrator | The authenticated user who manages and views student records |
| Average score | Mean of all assessment scores recorded for one student |

### 1.4 References
- DEQ3093 Group Assignment 1 brief (A261).
- IEEE Std 830-1998, Recommended Practice for Software Requirements Specifications.

---

## 2. Overall Description

### 2.1 Product perspective
EduTrack is a stand-alone, server-rendered web application built with PHP (Laravel) and a MySQL database. Users access it through a web browser.

### 2.2 User classes

| User | Description |
|---|---|
| Administrator | Logs in, views student results, logs out. The only user role in v1.0.0. |

### 2.3 Operating environment
PHP 8.2 or later, Laravel, MySQL 8 or MariaDB, and a current version of Chrome or Edge. Development uses Laragon on Windows.

### 2.4 Constraints
- All source and documents are kept in one Git repository and managed under the SCM process.
- Version 1.0.0 has a single user role.

### 2.5 Assumptions
- Student and result data are loaded by a database seeder; there is no data-entry screen in v1.0.0.
- Users have a modern browser and network access to the server.

---

## 3. Requirements

Requirement ID scheme: `UR-nnn` user requirement, `REQ-F-nnn` functional, `REQ-N-nnn` non-functional.
Priority uses MoSCoW (Must / Should / Could).

### 3.1 User Requirements

| ID | Requirement | Priority |
|---|---|---|
| UR-001 | As an administrator, I can log in securely so that only authorised people see student data. | Must |
| UR-002 | As an administrator, I can see a list of all students and their results. | Must |
| UR-003 | As an administrator, I can quickly see which students are performing weakly. | Should |
| UR-004 | As an administrator, I can log out so my session cannot be reused. | Must |

### 3.2 Functional Requirements

| ID | Requirement | Linked UR | Priority | Acceptance criteria |
|---|---|---|---|---|
| REQ-F-001 | The system shall authenticate a user by email and password and redirect to the student list on success. | UR-001 | Must | A registered user entering the correct password (case-sensitive) reaches `/students`. |
| REQ-F-002 | The system shall reject invalid credentials, remain on the login page and show an error message. | UR-001 | Must | A wrong password shows "Invalid credentials" and no session is created. |
| REQ-F-003 | The system shall allow a logged-in user to log out and return to the login page. | UR-004 | Must | After logout, `/students` redirects to `/login`. |
| REQ-F-004 | The system shall restrict the student list to authenticated users. | UR-001 | Must | A guest opening `/students` is redirected to `/login`. |
| REQ-F-005 | The system shall display each student's matric number, name and programme. | UR-002 | Must | All seeded students appear in the table with these three fields. |
| REQ-F-006 | The system shall display each student's average score across all recorded results, rounded to one decimal place. | UR-002 | Must | A student with scores 70, 80, 90 shows an average of 80. |
| REQ-F-007 | The system shall colour-code the average score: 80 and above green, 60 to 79.9 amber, below 60 red. | UR-003 | Should | Badge colour matches the band for the displayed average. |
| REQ-F-008 | The system shall display the total number of students listed. | UR-002 | Could | The count badge equals the number of table rows. |
| REQ-F-009 | The system shall provide a seeder that creates an initial administrator account and sample students with results. | UR-001, UR-002 | Must | Running the seeder produces one administrator and sample student data. |

### 3.3 Non-Functional Requirements

| ID | Category | Requirement | Priority |
|---|---|---|---|
| REQ-N-001 | Performance | The student list shall load within 2 seconds for up to 500 student records with three results each. | Should |
| REQ-N-002 | Security | Passwords shall be stored as salted hashes (bcrypt) and every form that changes state shall be CSRF-protected. | Must |
| REQ-N-003 | Usability | The interface shall be responsive and consistently branded, and work on current Chrome and Edge. | Should |
| REQ-N-004 | Portability | The system shall run on PHP 8.2 or later with MySQL 8 or MariaDB, including a Laragon development setup. | Must |
| REQ-N-005 | Maintainability | Every change to a configuration item shall be traceable to a Change Request through version control. | Must |
| REQ-N-006 | Reliability | Invalid user input shall not cause an unhandled server error. | Should |

### 3.4 Out of Scope for v1.0.0
The following are not part of this baseline. Any request for them must be raised as a CR:
- Exporting reports (PDF or QR code).
- Creating, editing or deleting students and results through the interface.
- Additional user roles (for example lecturer or student).
- Email notifications and password reset.

---

## 4. Requirement Traceability Seed

| User requirement | Functional / non-functional requirements |
|---|---|
| UR-001 | REQ-F-001, REQ-F-002, REQ-F-004, REQ-F-009, REQ-N-002 |
| UR-002 | REQ-F-005, REQ-F-006, REQ-F-008, REQ-F-009, REQ-N-001 |
| UR-003 | REQ-F-007 |
| UR-004 | REQ-F-003 |
| All | REQ-N-003, REQ-N-004, REQ-N-005, REQ-N-006 |

The full Requirement → Design → Code → Test → CR matrix is produced in the CSA Report (v1.1.0).

---

## 5. Approval Record

Approval is recorded as pull request approvals on GitHub.

| Role | Name | Decision | Date |
|---|---|---|---|
| Project Manager | | | |
| Configuration Manager | | | |
| System / Security Architect (CCB) | | | |

---

## 6. Revision History

| Version | Date | Description | Author |
|---|---|---|---|
| 1.0.0 | 15 Dec 2026 | Initial approved requirements (Requirement Baseline) | Project Manager |
