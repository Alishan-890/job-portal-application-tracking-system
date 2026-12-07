USE JobPortalDB;
GO

/* Applicant's application history, including employer and current status. */
DECLARE @ApplicantEmail nvarchar(150) = N'alex.morgan@example.com';

SELECT ap.FullName, j.JobTitle, c.CompanyName, a.AppliedDate,
       a.ApplicationStatus, a.ExpectedSalary
FROM dbo.Applicants ap
JOIN dbo.Applications a ON a.ApplicantID = ap.ApplicantID
JOIN dbo.Jobs j ON j.JobID = a.JobID
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Companies c ON c.CompanyID = r.CompanyID
WHERE ap.Email = @ApplicantEmail
ORDER BY a.AppliedDate DESC;
GO

/* Applicants by primary skill and experience. */
SELECT FullName, City, Degree, ExperienceYears, PrimarySkill
FROM dbo.Applicants
WHERE PrimarySkill = N'SQL'
ORDER BY ExperienceYears DESC, FullName;
GO