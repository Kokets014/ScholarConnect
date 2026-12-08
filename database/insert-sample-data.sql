
USE ScholarConnectDB;
GO

-- 1. ADD ADMINISTRATOR
INSERT INTO [Admin]
(FullName, Email, PasswordHash)
VALUES
('ScholarConnect Administrator',
 'admin@scholarconnect.demo',
 'DEMO_HASH_REPLACE_BEFORE_PRODUCTION');

-- 2. ADD STUDENTS
INSERT INTO Student
(FullName, Email, PasswordHash, Institution, StudyField)
VALUES
('Thabo Molefe', 'thabo@example.com',
 'DEMO_HASH_1', 'Central University of Technology',
 'Information Technology'),

('Lerato Mokoena', 'lerato@example.com',
 'DEMO_HASH_2', 'University of Johannesburg',
 'Accounting');

-- 3. ADD SAMPLE BURSARIES
INSERT INTO Bursary
(AdminID, BursaryName, Provider, Description,
 ClosingDate, ApplicationURL)
VALUES
(1, 'Technology Development Bursary',
 'Demo Education Foundation',
 'Demonstration bursary for IT students.',
 '2027-03-31', 'https://example.com/tech-bursary'),

(1, 'Engineering Support Bursary',
 'Demo Engineering Foundation',
 'Demonstration bursary for engineering students.',
 '2027-04-30', 'https://example.com/engineering'),

(1, 'Business Studies Bursary',
 'Demo Business Foundation',
 'Demonstration bursary for business students.',
 '2027-05-31', 'https://example.com/business');

-- 4. ADD ELIGIBILITY REQUIREMENTS
INSERT INTO Eligibility (BursaryID, Requirement)
VALUES
(1, 'Must be studying Information Technology.'),
(1, 'Must be registered at a recognised institution.'),
(2, 'Must be studying an engineering qualification.'),
(2, 'Must demonstrate academic commitment.'),
(3, 'Must be studying a business-related qualification.');

-- 5. ADD A STUDENT APPLICATION
INSERT INTO [Application]
(StudentID, BursaryID, ApplicationStatus)
VALUES
(1, 1, 'Submitted');

-- 6. ADD A FAVOURITE
INSERT INTO Favourite (StudentID, BursaryID)
VALUES (1, 2);

GO

-- VERIFY BURSARY RECORDS
SELECT
    B.BursaryID,
    B.BursaryName,
    B.Provider,
    B.ClosingDate
FROM Bursary AS B;
GO
