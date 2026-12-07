# Job Portal & Application Tracking System — Project Report

## Executive summary

This project defines a SQL Server relational database for a job portal and hiring pipeline. It captures employers, recruiter contacts, job postings, applicant profiles, applications, and interview rounds in a normalized six-table model.

## Objectives

- Represent the core recruitment entities and their relationships.
- Enforce referential integrity and prevent common duplicate or invalid records.
- Provide representative data and analytical queries for portfolio demonstrations.
- Make the project approachable to review in SSMS, Azure Data Studio, and GitHub.

## Data model

The schema uses `Companies`, `Recruiters`, `Jobs`, `Applicants`, `Applications`, and `Interviews`. Companies employ recruiters; recruiters manage jobs and conduct interviews. Applications connect applicants and jobs, and interviews record rounds against an application. The complete ERD and cardinalities are documented in `database_design.md` and `ERD/er_diagram.svg`.

## Integrity and analytics

Primary and foreign keys maintain relationships. Unique constraints protect company names, email addresses, applicant/job application pairs, and application/round pairs. Check constraints validate salary ranges, dates, status values, and interview scores. Example reporting queries summarize application stages, applicant skills, job demand, and interview outcomes.

## Implementation

Run the SQL Server scripts in this order: `Database/schema.sql`, `Database/tables.sql`, `Database/constraints.sql`, and `Database/sample_data.sql`. The `Queries/` directory contains focused examples for applicants, recruiters, interviews, and reporting.

## Further work

Potential next steps include application status history, SQL views and stored procedures, role-based access, automated tests, and a Power BI dashboard over the reporting queries.
