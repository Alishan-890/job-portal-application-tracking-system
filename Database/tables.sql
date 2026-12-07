/* Run after Database/schema.sql. Constraints are added in constraints.sql. */
USE JobPortalDB;
GO

CREATE TABLE dbo.Companies
(
    CompanyID   int IDENTITY(1,1) NOT NULL,
    CompanyName nvarchar(120) NOT NULL,
    Industry    nvarchar(80) NOT NULL,
    City        nvarchar(80) NOT NULL,
    Website     nvarchar(200) NULL,
    CreatedDate date NOT NULL CONSTRAINT DF_Companies_CreatedDate DEFAULT (CONVERT(date, GETDATE())),
    CONSTRAINT PK_Companies PRIMARY KEY (CompanyID)
);
GO

CREATE TABLE dbo.Recruiters
(
    RecruiterID int IDENTITY(1,1) NOT NULL,
    CompanyID   int NOT NULL,
    FullName    nvarchar(100) NOT NULL,
    Email       nvarchar(150) NOT NULL,
    Phone       nvarchar(25) NOT NULL,
    Designation nvarchar(80) NOT NULL,
    HireDate    date NOT NULL,
    CONSTRAINT PK_Recruiters PRIMARY KEY (RecruiterID)
);
GO

CREATE TABLE dbo.Jobs
(
    JobID          int IDENTITY(1,1) NOT NULL,
    RecruiterID    int NOT NULL,
    JobTitle       nvarchar(120) NOT NULL,
    Department     nvarchar(80) NOT NULL,
    EmploymentType nvarchar(30) NOT NULL,
    Location       nvarchar(80) NOT NULL,
    SalaryMin      decimal(10,2) NOT NULL,
    SalaryMax      decimal(10,2) NOT NULL,
    PostedDate     date NOT NULL CONSTRAINT DF_Jobs_PostedDate DEFAULT (CONVERT(date, GETDATE())),
    ClosingDate    date NOT NULL,
    JobStatus      nvarchar(20) NOT NULL CONSTRAINT DF_Jobs_JobStatus DEFAULT (N'Open'),
    CONSTRAINT PK_Jobs PRIMARY KEY (JobID)
);
GO

CREATE TABLE dbo.Applicants
(
    ApplicantID     int IDENTITY(1,1) NOT NULL,
    FullName        nvarchar(100) NOT NULL,
    Email           nvarchar(150) NOT NULL,
    Phone           nvarchar(25) NOT NULL,
    City            nvarchar(80) NOT NULL,
    Degree          nvarchar(100) NOT NULL,
    ExperienceYears decimal(4,1) NOT NULL CONSTRAINT DF_Applicants_ExperienceYears DEFAULT (0.0),
    PrimarySkill    nvarchar(100) NOT NULL,
    RegisteredDate  date NOT NULL CONSTRAINT DF_Applicants_RegisteredDate DEFAULT (CONVERT(date, GETDATE())),
    CONSTRAINT PK_Applicants PRIMARY KEY (ApplicantID)
);
GO

CREATE TABLE dbo.Applications
(
    ApplicationID    int IDENTITY(1,1) NOT NULL,
    JobID            int NOT NULL,
    ApplicantID      int NOT NULL,
    AppliedDate      date NOT NULL CONSTRAINT DF_Applications_AppliedDate DEFAULT (CONVERT(date, GETDATE())),
    ExpectedSalary   decimal(10,2) NOT NULL,
    ApplicationStatus nvarchar(30) NOT NULL CONSTRAINT DF_Applications_Status DEFAULT (N'Submitted'),
    SourceChannel    nvarchar(40) NOT NULL CONSTRAINT DF_Applications_Source DEFAULT (N'Portal'),
    CONSTRAINT PK_Applications PRIMARY KEY (ApplicationID)
);
GO

CREATE TABLE dbo.Interviews
(
    InterviewID   int IDENTITY(1,1) NOT NULL,
    ApplicationID int NOT NULL,
    RecruiterID   int NOT NULL,
    RoundNumber   int NOT NULL,
    InterviewType nvarchar(30) NOT NULL,
    InterviewMode nvarchar(20) NOT NULL,
    InterviewDate date NOT NULL,
    Score         decimal(5,2) NULL,
    Result        nvarchar(20) NOT NULL CONSTRAINT DF_Interviews_Result DEFAULT (N'Scheduled'),
    Remarks       nvarchar(250) NULL,
    CONSTRAINT PK_Interviews PRIMARY KEY (InterviewID)
);
GO