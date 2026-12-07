USE JobPortalDB;
GO

/* Interview schedule with candidate, role, recruiter, and outcome. */
SELECT i.InterviewDate, i.RoundNumber, i.InterviewType, i.InterviewMode,
       i.Result, i.Score, ap.FullName AS Applicant, j.JobTitle,
       r.FullName AS Recruiter, c.CompanyName
FROM dbo.Interviews i
JOIN dbo.Applications a ON a.ApplicationID = i.ApplicationID
JOIN dbo.Applicants ap ON ap.ApplicantID = a.ApplicantID
JOIN dbo.Jobs j ON j.JobID = a.JobID
JOIN dbo.Recruiters r ON r.RecruiterID = i.RecruiterID
JOIN dbo.Companies c ON c.CompanyID = r.CompanyID
ORDER BY i.InterviewDate, i.RoundNumber;
GO

/* Average score and number of interviews by result. */
SELECT Result, COUNT_BIG(*) AS InterviewCount, AVG(Score) AS AverageScore
FROM dbo.Interviews
GROUP BY Result
ORDER BY InterviewCount DESC;
GO