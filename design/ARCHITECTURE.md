# System Architecture Diagram

| Field | Detail |
|---|---|
| Document ID | EDU-ARC-001 |
| Version | 1.0.0 |
| Baseline | v1.0.0-des |
| Owner | System / Security Architect |

## Application architecture (layered MVC)

```mermaid
flowchart TB
    U["Administrator<br/>(Web browser)"]

    subgraph APP["EduTrack Web Application (Laravel)"]
        R["Routes<br/>routes/web.php"]
        MW["Middleware<br/>auth + CSRF"]
        subgraph CTRL["Controllers"]
            AC["AuthController"]
            SC["StudentController"]
        end
        subgraph MODEL["Models (Eloquent)"]
            MU["User"]
            MS["Student"]
            MR["Result"]
        end
        V["Blade Views<br/>login, students, layout"]
    end

    DB[("MySQL Database<br/>users, students, results")]

    U -->|HTTP request| R
    R --> MW
    MW --> AC
    MW --> SC
    AC --> MU
    SC --> MS
    MS --> MR
    MU --> DB
    MS --> DB
    MR --> DB
    AC --> V
    SC --> V
    V -->|HTML response| U
```

## Development and SCM pipeline

```mermaid
flowchart LR
    DEV["Developer<br/>feature/* or hotfix/*"] -->|Pull Request| CTRLB["develop<br/>(Controlled library)"]
    CTRLB -->|GitHub Actions<br/>lint and tests| QA{"Checks pass and<br/>review approved?"}
    QA -->|Yes| CTRLB
    CTRLB -->|Release PR| STATIC["main<br/>(Static library)"]
    STATIC -->|Tag| BL["Baseline tags<br/>v1.0.0-req / des / prod / v1.1.0"]
```
