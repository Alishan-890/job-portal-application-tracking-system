USE JobPortalDB;
GO

/* Application funnel by job and stage. */
SELECT c.CompanyName, j.JobTitle, a.ApplicationStatus,
       COUNT_BIG(*) AS Applications
FROM dbo.Applications a
JOIN dbo.Jobs j ON j.JobID = a.JobID
JOIN dbo.Recruiters r ON r.RecruiterID = j.RecruiterID
JOIN dbo.Companies c ON c.CompanyID = r.CompanyID
GROUP BY c.CompanyName, j.JobTitle, a.ApplicationStatus
ORDER BY c.CompanyName, j.JobTitle, Applications DESC;
GO

/* Most requested skills among registered applicants. */
SELECT PrimarySkill, COUNT_BIG(*) AS ApplicantCount,
       AVG(ExperienceYears) AS AverageExperienceYears
FROM dbo.Applicants
GROUP BY PrimarySkill
ORDER BY ApplicantCount DESC, PrimarySkill;
GO

/* Job posting demand and application conversion (applications per posting). */
SELECT c.CompanyName, COUNT(DISTINCT j.JobID) AS JobPostings,
       COUNT(a.ApplicationID) AS Applications,
       CAST(COUNT(a.ApplicationID) AS decimal(12,2)) /
           NULLIF(COUNT(DISTINCT j.JobID), 0) AS ApplicationsPerJob
FROM dbo.Companies c
JOIN dbo.Recruiters r ON r.CompanyID = c.CompanyID
JOIN dbo.Jobs j ON j.RecruiterID = r.RecruiterID
LEFT JOIN dbo.Applications a ON a.JobID = j.JobID
GROUP BY c.CompanyName
ORDER BY Applications DESC;
GO