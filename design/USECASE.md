# UML Use Case Diagram

| Field | Detail |
|---|---|
| Document ID | EDU-UML-001 |
| Version | 1.0.0 |
| Baseline | v1.0.0-des |
| Owner | System / Security Architect |

```mermaid
flowchart LR
    Admin(("Administrator"))

    subgraph SYS["EduTrack System"]
        UC1(["Log in"])
        UC2(["View student list"])
        UC3(["View average score"])
        UC4(["Log out"])
    end

    Admin --- UC1
    Admin --- UC2
    Admin --- UC3
    Admin --- UC4
    UC2 -.->|"include"| UC1
    UC3 -.->|"include"| UC2
```

## Use case descriptions

| ID | Use case | Actor | Main flow | Linked requirements |
|---|---|---|---|---|
| UC1 | Log in | Administrator | Enter email and password; system verifies and opens the student list | REQ-F-001, REQ-F-002 |
| UC2 | View student list | Administrator | System shows matric, name and programme for all students; guests are redirected to login | REQ-F-004, REQ-F-005, REQ-F-008 |
| UC3 | View average score | Administrator | System shows each student's colour-coded average score | REQ-F-006, REQ-F-007 |
| UC4 | Log out | Administrator | System ends the session and returns to the login page | REQ-F-003 |
