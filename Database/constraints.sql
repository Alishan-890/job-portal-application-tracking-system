/* Run after Database/tables.sql. */
USE JobPortalDB;
GO

ALTER TABLE dbo.Companies
    ADD CONSTRAINT UQ_Companies_CompanyName UNIQUE (CompanyName);
GO

ALTER TABLE dbo.Recruiters
    ADD CONSTRAINT UQ_Recruiters_Email UNIQUE (Email);
GO

ALTER TABLE dbo.Applicants
    ADD CONSTRAINT UQ_Applicants_Email UNIQUE (Email);
GO

ALTER TABLE dbo.Applications
    ADD CONSTRAINT UQ_Applications_Job_Applicant UNIQUE (JobID, ApplicantID);
GO

ALTER TABLE dbo.Interviews
    ADD CONSTRAINT UQ_Interviews_Application_Round UNIQUE (ApplicationID, RoundNumber);
GO

ALTER TABLE dbo.Jobs
    ADD CONSTRAINT CK_Jobs_SalaryRange CHECK (SalaryMin >= 0 AND SalaryMax >= SalaryMin),
        CONSTRAINT CK_Jobs_ClosingDate CHECK (ClosingDate >= PostedDate),
        CONSTRAINT CK_Jobs_Status CHECK (JobStatus IN (N'Open', N'Closed', N'On Hold'));
GO

ALTER TABLE dbo.Applicants
    ADD CONSTRAINT CK_Applicants_ExperienceYears CHECK (ExperienceYears >= 0);
GO

ALTER TABLE dbo.Applications
    ADD CONSTRAINT CK_Applications_ExpectedSalary CHECK (ExpectedSalary >= 0),
        CONSTRAINT CK_Applications_Status CHECK (ApplicationStatus IN (N'Submitted', N'Under Review', N'Interview', N'Rejected', N'Offered', N'Hired', N'Withdrawn'));
GO

ALTER TABLE dbo.Interviews
    ADD CONSTRAINT CK_Interviews_RoundNumber CHECK (RoundNumber >= 1),
        CONSTRAINT CK_Interviews_Score CHECK (Score IS NULL OR Score BETWEEN 0 AND 100),
        CONSTRAINT CK_Interviews_Mode CHECK (InterviewMode IN (N'Online', N'In Person', N'Phone')),
        CONSTRAINT CK_Interviews_Result CHECK (Result IN (N'Scheduled', N'Passed', N'Failed', N'Cancelled'));
GO

ALTER TABLE dbo.Recruiters
    ADD CONSTRAINT FK_Recruiters_Companies FOREIGN KEY (CompanyID)
        REFERENCES dbo.Companies (CompanyID);
GO

ALTER TABLE dbo.Jobs
    ADD CONSTRAINT FK_Jobs_Recruiters FOREIGN KEY (RecruiterID)
        REFERENCES dbo.Recruiters (RecruiterID);
GO

ALTER TABLE dbo.Applications
    ADD CONSTRAINT FK_Applications_Jobs FOREIGN KEY (JobID)
        REFERENCES dbo.Jobs (JobID),
        CONSTRAINT FK_Applications_Applicants FOREIGN KEY (ApplicantID)
        REFERENCES dbo.Applicants (ApplicantID);
GO

ALTER TABLE dbo.Interviews
    ADD CONSTRAINT FK_Interviews_Applications FOREIGN KEY (ApplicationID)
        REFERENCES dbo.Applications (ApplicationID),
        CONSTRAINT FK_Interviews_Recruiters FOREIGN KEY (RecruiterID)
        REFERENCES dbo.Recruiters (RecruiterID);
GO