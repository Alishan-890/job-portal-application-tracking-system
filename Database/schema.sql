/* Create the project database if it does not already exist. */
IF DB_ID(N'JobPortalDB') IS NULL
BEGIN
    CREATE DATABASE JobPortalDB;
END;
GO

USE JobPortalDB;
GO