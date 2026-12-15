# Entity Relationship Diagram (ERD)

| Field | Detail |
|---|---|
| Document ID | EDU-ERD-001 |
| Version | 1.0.0 |
| Baseline | v1.0.0-des |
| Owner | System / Security Architect |

```mermaid
erDiagram
    USERS {
        bigint id PK
        string name
        string email UK
        string password
        timestamp created_at
        timestamp updated_at
    }
    STUDENTS {
        bigint id PK
        string name
        string matric UK
        string programme
        timestamp created_at
        timestamp updated_at
    }
    RESULTS {
        bigint id PK
        bigint student_id FK
        string subject
        tinyint score
        timestamp created_at
        timestamp updated_at
    }

    STUDENTS ||--o{ RESULTS : "has"
```

## Notes
- `USERS` stores administrator accounts and is independent of `STUDENTS`.
- One student has many results; each result belongs to exactly one student.
- Deleting a student deletes that student's results (cascade).
