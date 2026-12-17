[CI_Register.md](https://github.com/user-attachments/files/36384564/CI_Register.md)
# Configuration Item (CI) Register

**EduTrack: Student Portfolio & Assessment Management System**

| Field | Detail |
|---|---|
| Document ID | EDU-REG-001 |
| Version | 1.1.0 |
| Owner | Configuration Manager |
| Course | DEQ3093 (A261) |

---

## 1. Naming and Versioning Convention

### 1.1 CI identifier
`EDU-<TYPE>-<NNN>`

| Type code | Meaning |
|---|---|
| SRS | Requirement document |
| SDD, ARC, ERD, UML | Design documents |
| SRC | Source code |
| DB | Database scripts |
| CFG | Configuration file |
| TST | Test document or test code |
| REL | Release documentation |
| REG | SCM management record |

### 1.2 Versioning
Semantic versioning `MAJOR.MINOR.PATCH` is used for every CI.
- PATCH: defect fix (for example, a hotfix).
- MINOR: backwards-compatible addition (for example, a new feature).
- MAJOR: incompatible change.

### 1.3 Baseline tags

| Tag | Baseline |
|---|---|
| `v1.0.0-req` | Requirement Baseline |
| `v1.0.0-des` | Design Baseline |
| `v1.0.0-prod` | Product Baseline |
| `v1.1.0` | Release after CR-001 to CR-003 (CSA Report) |

### 1.4 Repository conventions

| Item | Convention |
|---|---|
| Static library | `main` (protected, tagged baselines only) |
| Controlled library | `develop` (protected, integration and QA) |
| Dynamic library | `feature/CR-nnn-short-name`, `hotfix/CR-nnn-short-name`, `docs/short-name` |
| Commit message | `CR-nnn: short description` or `docs: short description` |
| Change request | GitHub Issue labelled `change-request` |

---

## 2. Register

| CI ID | Name | Type | Location | Version | Baseline | Owner |
|---|---|---|---|---|---|---|
| EDU-SRS-001 | Software Requirements Specification | Requirement | `docs/SRS.md` | 1.0.0 | v1.0.0-req | Project Manager |
| EDU-REG-001 | CI Register | Management | `docs/CI_Register.md` | 1.0.0 | v1.0.0-req | Configuration Manager |
| EDU-SDD-001 | Software Design Description | Design | `docs/design/SDD.md` | 1.0.0 | v1.0.0-des | System / Security Architect |
| EDU-ARC-001 | System Architecture Diagram | Design | `docs/design/ARCHITECTURE.md` | 1.0.0 | v1.0.0-des | System / Security Architect |
| EDU-ERD-001 | Entity Relationship Diagram | Design | `docs/design/ERD.md` | 1.0.0 | v1.0.0-des | System / Security Architect |
| EDU-UML-001 | UML Use Case Diagram | Design | `docs/design/USECASE.md` | 1.0.0 | v1.0.0-des | System / Security Architect |
| EDU-SRC-001 | Authentication controller | Source code | `app/Http/Controllers/AuthController.php` | 1.0.0 | v1.0.0-prod | Lead Developer |
| EDU-SRC-002 | Student controller | Source code | `app/Http/Controllers/StudentController.php` | 1.0.0 | v1.0.0-prod | Lead Developer |
| EDU-SRC-003 | Domain models (User, Student, Result) | Source code | `app/Models/` | 1.0.0 | v1.0.0-prod | Lead Developer |
| EDU-SRC-004 | Web routes | Source code | `routes/web.php` | 1.0.0 | v1.0.0-prod | Lead Developer |
| EDU-SRC-005 | Views and logo | Source code | `resources/views/`, `public/logo.svg` | 1.0.0 | v1.0.0-prod | Lead Developer |
| EDU-DB-001 | Migrations and seeder | Database script | `database/migrations/`, `database/seeders/` | 1.0.0 | v1.0.0-prod | System / Security Architect |
| EDU-DB-002 | Database schema export | Database script | `database/schema.sql` | 1.0.0 | v1.0.0-prod | System / Security Architect |
| EDU-CFG-001 | Environment template | Configuration | `.env.example` | 1.0.0 | v1.0.0-prod | Configuration Manager |
| EDU-CFG-002 | CI workflow | Configuration (YAML) | `.github/workflows/ci.yml` | 1.0.0 | v1.0.0-prod | QA Lead |
| EDU-CFG-003 | PHPUnit configuration | Configuration (XML) | `phpunit.xml` | 1.0.0 | v1.0.0-prod | QA Lead |
| EDU-TST-001 | Test Cases document | Test document | `docs/TEST_CASES.md` | 1.0.0 | v1.0.0-prod | QA Lead |
| EDU-TST-002 | Automated feature tests | Test code | `tests/Feature/` | 1.0.0 | v1.0.0-prod | QA Lead |
| EDU-REL-001 | Release Notes | Release | `RELEASE_NOTES.md` | 1.0.0 | v1.0.0-prod | Project Manager |

Total: 19 configuration items across requirement, design, source code, configuration and test categories.

---

## 3. Change Rules
- A CI in a tagged baseline is changed only through an approved Change Request.
- When a CI changes, its version is increased and the change is recorded in the Change Log and the CSA Report.
- This register is updated for the v1.1.0 CSA Report to show the new versions.

---

## 4. Revision History

| Version | Date | Description | Author |
|---|---|---|---|
| 1.0.0 | 15 Dec 2026 | Initial register | Configuration Manager |
| 1.1.0 | 17 Dec 2026 | Register after CR-001 through CR-003| Configuration Manager |
