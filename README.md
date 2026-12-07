# Job Portal & Application Tracking System

A SQL Server database project for managing companies, recruiters, job listings, applicants, applications, and interview rounds. The relational model is designed around six core tables and follows a normalized structure, with company ownership resolved through recruiters.

## Database overview

| Table | Purpose |
| --- | --- |
| `Companies` | Employer profiles and organization details |
| `Recruiters` | Recruiters associated with companies |
| `Jobs` | Job listings managed by recruiters |
| `Applicants` | Candidate profiles and skills |
| `Applications` | Applicant submissions for jobs |
| `Interviews` | Interview rounds and outcomes for applications |

The schema uses primary and foreign keys, unique constraints for email addresses and job applications, and a unique application-round pair for interviews. The DBML source is available in [`ER_Diagram.dbml`](ER_Diagram.dbml).

## SQL Server

**Database engine:** Microsoft SQL Server

The project is intended to include these scripts in execution order:

1. `01_create_database.sql` — create the database
2. `02_create_tables.sql` — create tables and relationships
3. `03_insert_data.sql` — load sample data
4. `04_data_operations.sql` — common data operations
5. `05_reporting_queries.sql` — reporting queries
6. `06_view.sql` — create views
7. `07_stored_procedure.sql` — create stored procedures
8. `08_demo_crud.sql` — demonstrate CRUD operations
9. `09_index.sql` — add indexes

> **Status:** The ER diagram source is included. The SQL script contents have not yet been added to this repository.

## Getting started

Once the SQL scripts are added, run them in numerical order using SQL Server Management Studio (SSMS) or another SQL Server client. Review each script before execution, especially scripts that create or modify database objects.

## Data model

- Companies have multiple recruiters.
- Recruiters manage job listings and conduct interviews.
- Applicants can apply to multiple jobs; duplicate applications for the same job are prevented.
- Applications can have multiple interview rounds, with each round number unique per application.
- A job's company is determined through its recruiter, avoiding redundant company data in the `Jobs` table.

## Project files

```text
.
├── ER_Diagram.dbml
└── README.md
```

The SQL files listed above are expected project assets and will be added when their source contents are available.