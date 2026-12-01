-- ============================================================
-- Student Records - database setup script (SQL Server LocalDB)
-- Run with:  sqlcmd -S (LocalDB)\MSSQLLocalDB -i Database\setup.sql
-- ============================================================

IF DB_ID('StudentDB') IS NULL
    CREATE DATABASE StudentDB;
GO

USE StudentDB;
GO

IF OBJECT_ID('dbo.Students', 'U') IS NOT NULL
    DROP TABLE dbo.Students;
GO

CREATE TABLE dbo.Students (
    StudentId  INT IDENTITY(1,1) PRIMARY KEY,
    FullName   NVARCHAR(100)  NOT NULL,
    Email      NVARCHAR(100)  NOT NULL,
    Phone      NVARCHAR(15)   NULL,
    Gender     NVARCHAR(10)   NULL,
    Course     NVARCHAR(50)   NOT NULL,
    Marks      INT            NOT NULL CHECK (Marks BETWEEN 0 AND 100),
    IsActive   BIT            NOT NULL DEFAULT (1),
    CreatedOn  DATETIME       NOT NULL DEFAULT (GETDATE())
);
GO

-- ---------- Seed data ----------
INSERT INTO dbo.Students (FullName, Email, Phone, Gender, Course, Marks, IsActive) VALUES
('Priya Sharma',   'priya@example.com',   '9876543210', 'Female', 'B.Tech', 88, 1),
('Rahul Verma',    'rahul@example.com',   '9820012345', 'Male',   'BCA',    76, 1),
('Ananya Iyer',    'ananya@example.com',  '9901122334', 'Female', 'MCA',    92, 1),
('Karan Mehta',    'karan@example.com',   '9755566778', 'Male',   'MBA',    69, 1),
('Sneha Patil',    'sneha@example.com',   '9123456780', 'Female', 'M.Sc',   81, 1),
('Amit Desai',     'amit@example.com',    '9988776655', 'Male',   'B.Tech', 57, 0),
('Neha Joshi',     'neha@example.com',    '9345678901', 'Female', 'BCA',    95, 1),
('Vikram Singh',   'vikram@example.com',  '9012345678', 'Male',   'MCA',    63, 1);
GO

SELECT COUNT(*) AS StudentsCreated FROM dbo.Students;
GO
