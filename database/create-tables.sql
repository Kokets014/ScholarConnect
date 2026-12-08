
-- SCHOLARCONNECT DATABASE TABLES

USE ScholarConnectDB;
GO

-- 1. STUDENT TABLE
CREATE TABLE Student (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Institution NVARCHAR(150),
    StudyField NVARCHAR(100)
);
GO

-- 2. ADMIN TABLE
CREATE TABLE [Admin] (
    AdminID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL
);
GO

-- 3. BURSARY TABLE
CREATE TABLE Bursary (
    BursaryID INT IDENTITY(1,1) PRIMARY KEY,
    AdminID INT NOT NULL,
    BursaryName NVARCHAR(150) NOT NULL,
    Provider NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX),
    ClosingDate DATE,
    ApplicationURL NVARCHAR(500),

    CONSTRAINT FK_Bursary_Admin
        FOREIGN KEY (AdminID)
        REFERENCES [Admin](AdminID)
);
GO

-- 4. APPLICATION TABLE
CREATE TABLE [Application] (
    ApplicationID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    BursaryID INT NOT NULL,
    ApplicationStatus NVARCHAR(30) NOT NULL
        DEFAULT 'Pending',
    ApplicationDate DATE NOT NULL
        DEFAULT (CONVERT(DATE, GETDATE())),

    CONSTRAINT FK_Application_Student
        FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),

    CONSTRAINT FK_Application_Bursary
        FOREIGN KEY (BursaryID)
        REFERENCES Bursary(BursaryID),

    CONSTRAINT UQ_Student_Bursary
        UNIQUE (StudentID, BursaryID),

    CONSTRAINT CK_Application_Status
        CHECK (ApplicationStatus IN
        ('Pending', 'Submitted', 'Approved', 'Rejected', 'Withdrawn'))
);
GO

-- 5. FAVOURITE TABLE
CREATE TABLE Favourite (
    FavouriteID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    BursaryID INT NOT NULL,
    DateSaved DATE NOT NULL
        DEFAULT (CONVERT(DATE, GETDATE())),

    CONSTRAINT FK_Favourite_Student
        FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),

    CONSTRAINT FK_Favourite_Bursary
        FOREIGN KEY (BursaryID)
        REFERENCES Bursary(BursaryID),

    CONSTRAINT UQ_Favourite
        UNIQUE (StudentID, BursaryID)
);
GO

-- 6. ELIGIBILITY TABLE
CREATE TABLE Eligibility (
    EligibilityID INT IDENTITY(1,1) PRIMARY KEY,
    BursaryID INT NOT NULL,
    Requirement NVARCHAR(500) NOT NULL,

    CONSTRAINT FK_Eligibility_Bursary
        FOREIGN KEY (BursaryID)
        REFERENCES Bursary(BursaryID)
);
GO

-- DISPLAY ALL CREATED TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
