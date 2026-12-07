USE JobPortalDB;
GO

/* Jobs owned by a recruiter, with application volume. */
DECLARE @RecruiterEmail nvarchar(150) = N'maya.chen@northstar.example';

SELECT r.FullName AS Recruiter, c.CompanyName, j.JobTitle, j.JobStatus,
       COUNT(a.ApplicationID) AS ApplicationCount
FROM dbo.Recruiters r
JOIN dbo.Companies c ON c.CompanyID = r.CompanyID
JOIN dbo.Jobs j ON j.RecruiterID = r.RecruiterID
LEFT JOIN dbo.Applications a ON a.JobID = j.JobID
WHERE r.Email = @RecruiterEmail
GROUP BY r.FullName, c.CompanyName, j.JobTitle, j.JobStatus
ORDER BY j.JobTitle;
GO

/* Open roles and their compensation ranges. */
SELECT c.CompanyName, j.JobTitle, j.Location, j.SalaryMin, j.SalaryMax, j.ClosingDate
FROM dbo.Jobs j
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Companies c ON c.CompanyID = r.CompanyID
WHERE j.JobStatus = N'Open' AND j.ClosingDate >= CONVERT(date, GETDATE())
ORDER BY j.ClosingDate;
GO