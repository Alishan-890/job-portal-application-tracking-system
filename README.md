# Job Portal & Application Tracking System

![SQL Server](https://img.shields.io/badge/SQL_Server-T--SQL-CC2927?logo=microsoftsqlserver&logoColor=white) ![Database Design](https://img.shields.io/badge/Database-Relational-4479A1) ![Portfolio Project](https://img.shields.io/badge/Portfolio-Project-2ea44f)

A portfolio-ready relational database project for managing the full hiring workflow—from employer and job setup through candidate applications and interview outcomes. It demonstrates SQL Server schema design, integrity constraints, realistic seed data, reusable business queries, and reporting patterns relevant to Data Analyst, Business Intelligence, and Data Science internship portfolios.

## Project Overview

The database centralizes job-market and recruitment data in six connected entities. It supports recruiter operations, applicant tracking, interview scheduling, and analysis of hiring activity while keeping company information normalized through recruiter relationships.

## Features

- Six-table relational model with primary and foreign keys.
- Unique and check constraints for data integrity.
- Idempotent sample data for repeatable demos.
- Applicant, recruiter, and interview query examples.
- Reporting examples for application funnel, job demand, and interview outcomes.
- ER diagram in PNG and SVG formats, with DBML and Mermaid sources for editable documentation.

## Database Design

The model separates organizations, recruiters, jobs, candidates, applications, and interviews. Jobs are owned by recruiters, so a company's identity is derived through `Recruiters.CompanyID` instead of duplicated in `Jobs`. Applications connect applicants to jobs, and each application can have multiple numbered interview rounds.

## Entity Relationship Diagram (ERD)

![Job Portal database ERD](ERD/er_diagram.png)

Diagram files: [`ERD/er_diagram.png`](ERD/er_diagram.png) and [`ERD/er_diagram.svg`](ERD/er_diagram.svg). Source model: [`ER_Diagram.dbml`](ER_Diagram.dbml). See [Database Design](Documentation/database_design.md) for the Mermaid ERD and relationship notes.

## Technologies Used

- Microsoft SQL Server
- T-SQL
- SQL Server Management Studio (SSMS) or Azure Data Studio
- DBML for the source data model

## Database Schema

| Table | Description | Key relationships |
| --- | --- | --- |
| `Companies` | Employer profile and location | Parent of `Recruiters` |
| `Recruiters` | Employer-side contacts | Belongs to a company; manages jobs and interviews |
| `Jobs` | Openings, compensation range, and status | Managed by a recruiter |
| `Applicants` | Candidate contact, education, and skills | Parent of `Applications` |
| `Applications` | Candidate submission and current status | Connects one applicant to one job |
| `Interviews` | Round, format, score, and result | Belongs to an application and recruiter |

See [`Database/tables.sql`](Database/tables.sql) and [`Database/constraints.sql`](Database/constraints.sql) for the complete implementation.

## Sample SQL Queries

**Open roles by company**

```sql
SELECT c.CompanyName, j.JobTitle, j.Location, j.SalaryMin, j.SalaryMax
FROM dbo.Jobs AS j
JOIN dbo.Recruiters AS r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Companies AS c ON c.CompanyID = r.CompanyID
WHERE j.JobStatus = N'Open'
ORDER BY c.CompanyName, j.JobTitle;
```

**Application pipeline by job**

```sql
SELECT j.JobTitle, a.ApplicationStatus, COUNT_BIG(*) AS ApplicationCount
FROM dbo.Applications AS a
JOIN dbo.Jobs AS j ON j.JobID = a.JobID
GROUP BY j.JobTitle, a.ApplicationStatus
ORDER BY j.JobTitle, ApplicationCount DESC;
```

More examples are available under [`Queries/`](Queries/).

## Installation Guide

1. Install or connect to a Microsoft SQL Server instance using SSMS or Azure Data Studio.
2. Open and run `Database/schema.sql` to create and select `JobPortalDB`.
3. Run `Database/tables.sql` to create the six tables.
4. Run `Database/constraints.sql` to add unique, check, and foreign-key constraints.
5. Run `Database/sample_data.sql` to load demonstration records.
6. Run the scripts in `Queries/` to explore applicant, recruiter, interview, and reporting use cases.

Run the scripts in order against a development database. The setup scripts create database objects and are not intended to overwrite an existing production database.

## Repository Structure

```text
Job-Portal-Application-Tracking-System/
├── README.md
├── ER_Diagram.dbml
├── ERD/
│   ├── er_diagram.png
│   └── er_diagram.svg
├── Database/
│   ├── schema.sql
│   ├── tables.sql
│   ├── constraints.sql
│   └── sample_data.sql
├── Queries/
│   ├── applicant_queries.sql
│   ├── recruiter_queries.sql
│   ├── interview_queries.sql
│   └── reporting_queries.sql
├── Documentation/
│   ├── project_report.pdf
│   └── database_design.md
└── Screenshots/
```

## Future Enhancements

- Add a dedicated job-application status history table.
- Add resume and document metadata with secure external file storage.
- Build views and stored procedures for common recruiter workflows.
- Add date-dimension and salary-band reporting for BI dashboards.
- Connect the schema to a Power BI dashboard or an analytics notebook.
- Add automated SQL linting and deployment checks.

## Author

**Alishan-890** — SQL Server database design and analytics portfolio project.

## License

No license has been added yet. Please contact the author before reusing or redistributing this project.