# Database Design

## Purpose and scope

`JobPortalDB` models a recruitment workflow from employer setup through job applications and interviews. The design has six core entities and uses SQL Server identity keys for stable relationships.

## Entity relationships

```mermaid
erDiagram
    COMPANIES ||--o{ RECRUITERS : employs
    RECRUITERS ||--o{ JOBS : manages
    APPLICANTS ||--o{ APPLICATIONS : submits
    JOBS ||--o{ APPLICATIONS : receives
    APPLICATIONS ||--o{ INTERVIEWS : schedules
    RECRUITERS ||--o{ INTERVIEWS : conducts

    COMPANIES {
        int CompanyID PK
        nvarchar CompanyName UK
        nvarchar Industry
        nvarchar City
        nvarchar Website
        date CreatedDate
    }
    RECRUITERS {
        int RecruiterID PK
        int CompanyID FK
        nvarchar FullName
        nvarchar Email UK
        nvarchar Phone
        nvarchar Designation
        date HireDate
    }
    JOBS {
        int JobID PK
        int RecruiterID FK
        nvarchar JobTitle
        nvarchar Department
        nvarchar EmploymentType
        nvarchar Location
        decimal SalaryMin
        decimal SalaryMax
        date PostedDate
        date ClosingDate
        nvarchar JobStatus
    }
    APPLICANTS {
        int ApplicantID PK
        nvarchar FullName
        nvarchar Email UK
        nvarchar Phone
        nvarchar City
        nvarchar Degree
        decimal ExperienceYears
        nvarchar PrimarySkill
        date RegisteredDate
    }
    APPLICATIONS {
        int ApplicationID PK
        int JobID FK
        int ApplicantID FK
        date AppliedDate
        decimal ExpectedSalary
        nvarchar ApplicationStatus
        nvarchar SourceChannel
    }
    INTERVIEWS {
        int InterviewID PK
        int ApplicationID FK
        int RecruiterID FK
        int RoundNumber
        nvarchar InterviewType
        nvarchar InterviewMode
        date InterviewDate
        decimal Score
        nvarchar Result
        nvarchar Remarks
    }
```

## Integrity rules

- Company names, recruiter emails, and applicant emails are unique.
- An applicant can submit at most one application per job.
- Each interview round number is unique within an application.
- Salary ranges must be non-negative and the maximum cannot be lower than the minimum.
- Job closing dates cannot precede posted dates; experience and expected salary cannot be negative.
- Interview scores are optional and, when provided, are between 0 and 100.
- Foreign keys prevent orphaned recruiter, job, application, and interview records.

## Normalization

Company attributes are stored once in `Companies`; recruiters reference their company, and jobs reference recruiters. This avoids repeating company information across jobs. `Applications` resolves the many-to-many relationship between applicants and jobs, while `Interviews` stores multiple interview rounds separately.

## Setup order

1. `Database/schema.sql`
2. `Database/tables.sql`
3. `Database/constraints.sql`
4. `Database/sample_data.sql`
