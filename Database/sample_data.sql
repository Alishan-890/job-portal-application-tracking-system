/* Demonstration data. Safe to re-run without duplicating these sample rows. */
USE JobPortalDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Companies WHERE CompanyName = N'Northstar Analytics')
    INSERT dbo.Companies (CompanyName, Industry, City, Website)
    VALUES (N'Northstar Analytics', N'Data & Analytics', N'Austin', N'https://northstar.example');

IF NOT EXISTS (SELECT 1 FROM dbo.Companies WHERE CompanyName = N'Blue Oak Technologies')
    INSERT dbo.Companies (CompanyName, Industry, City, Website)
    VALUES (N'Blue Oak Technologies', N'Technology', N'Seattle', N'https://blueoak.example');
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Recruiters WHERE Email = N'maya.chen@northstar.example')
    INSERT dbo.Recruiters (CompanyID, FullName, Email, Phone, Designation, HireDate)
    SELECT CompanyID, N'Maya Chen', N'maya.chen@northstar.example', N'+1-555-0101', N'Senior Recruiter', '2022-04-18'
    FROM dbo.Companies WHERE CompanyName = N'Northstar Analytics';

IF NOT EXISTS (SELECT 1 FROM dbo.Recruiters WHERE Email = N'jordan.lee@blueoak.example')
    INSERT dbo.Recruiters (CompanyID, FullName, Email, Phone, Designation, HireDate)
    SELECT CompanyID, N'Jordan Lee', N'jordan.lee@blueoak.example', N'+1-555-0102', N'Talent Partner', '2023-01-09'
    FROM dbo.Companies WHERE CompanyName = N'Blue Oak Technologies';
GO

IF NOT EXISTS (
    SELECT 1 FROM dbo.Jobs j JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
    WHERE r.Email = N'maya.chen@northstar.example' AND j.JobTitle = N'Data Analyst'
)
    INSERT dbo.Jobs (RecruiterID, JobTitle, Department, EmploymentType, Location, SalaryMin, SalaryMax, PostedDate, ClosingDate)
    SELECT RecruiterID, N'Data Analyst', N'Business Intelligence', N'Full-time', N'Austin', 72000, 92000, '2026-01-05', '2027-01-05'
    FROM dbo.Recruiters WHERE Email = N'maya.chen@northstar.example';

IF NOT EXISTS (
    SELECT 1 FROM dbo.Jobs j JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
    WHERE r.Email = N'jordan.lee@blueoak.example' AND j.JobTitle = N'Database Developer'
)
    INSERT dbo.Jobs (RecruiterID, JobTitle, Department, EmploymentType, Location, SalaryMin, SalaryMax, PostedDate, ClosingDate)
    SELECT RecruiterID, N'Database Developer', N'Platform Engineering', N'Full-time', N'Seattle', 85000, 112000, '2026-01-12', '2027-01-12'
    FROM dbo.Recruiters WHERE Email = N'jordan.lee@blueoak.example';
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Applicants WHERE Email = N'alex.morgan@example.com')
    INSERT dbo.Applicants (FullName, Email, Phone, City, Degree, ExperienceYears, PrimarySkill)
    VALUES (N'Alex Morgan', N'alex.morgan@example.com', N'+1-555-0201', N'Austin', N'B.S. Information Systems', 2.5, N'SQL');

IF NOT EXISTS (SELECT 1 FROM dbo.Applicants WHERE Email = N'sam.rivera@example.com')
    INSERT dbo.Applicants (FullName, Email, Phone, City, Degree, ExperienceYears, PrimarySkill)
    VALUES (N'Sam Rivera', N'sam.rivera@example.com', N'+1-555-0202', N'Seattle', N'B.S. Computer Science', 4.0, N'Python');
GO

INSERT dbo.Applications (JobID, ApplicantID, ExpectedSalary, ApplicationStatus, SourceChannel)
SELECT j.JobID, a.ApplicantID, 82000, N'Interview', N'Company Website'
FROM dbo.Jobs j
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Applicants a ON a.Email = N'alex.morgan@example.com'
WHERE r.Email = N'maya.chen@northstar.example' AND j.JobTitle = N'Data Analyst'
  AND NOT EXISTS (SELECT 1 FROM dbo.Applications x WHERE x.JobID = j.JobID AND x.ApplicantID = a.ApplicantID);

INSERT dbo.Applications (JobID, ApplicantID, ExpectedSalary, ApplicationStatus, SourceChannel)
SELECT j.JobID, a.ApplicantID, 99000, N'Under Review', N'Portal'
FROM dbo.Jobs j
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Applicants a ON a.Email = N'sam.rivera@example.com'
WHERE r.Email = N'jordan.lee@blueoak.example' AND j.JobTitle = N'Database Developer'
  AND NOT EXISTS (SELECT 1 FROM dbo.Applications x WHERE x.JobID = j.JobID AND x.ApplicantID = a.ApplicantID);
GO

INSERT dbo.Interviews (ApplicationID, RecruiterID, RoundNumber, InterviewType, InterviewMode, InterviewDate, Score, Result, Remarks)
SELECT a.ApplicationID, r.RecruiterID, 1, N'Technical', N'Online', '2026-02-10', 88.50, N'Passed', N'Strong SQL and analytical reasoning.'
FROM dbo.Applications a
JOIN dbo.Applicants ap ON ap.ApplicantID = a.ApplicantID
JOIN dbo.Jobs j ON j.JobID = a.JobID
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
WHERE ap.Email = N'alex.morgan@example.com' AND j.JobTitle = N'Data Analyst'
  AND r.Email = N'maya.chen@northstar.example'
  AND NOT EXISTS (SELECT 1 FROM dbo.Interviews i WHERE i.ApplicationID = a.ApplicationID AND i.RoundNumber = 1);
GO