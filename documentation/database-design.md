
erDiagram
    STUDENT ||--o{ APPLICATION : submits
    BURSARY ||--o{ APPLICATION : receives

    STUDENT ||--o{ FAVOURITE : saves
    BURSARY ||--o{ FAVOURITE : is_saved

    BURSARY ||--o{ ELIGIBILITY : has

    ADMIN ||--o{ BURSARY : manages

    STUDENT {
        int StudentID PK
        string FullName
        string Email
        string PasswordHash
        string Institution
        string StudyField
    }

    ADMIN {
        int AdminID PK
        string FullName
        string Email
        string PasswordHash
    }

    BURSARY {
        int BursaryID PK
        int AdminID FK
        string BursaryName
        string Provider
        string Description
        date ClosingDate
        string ApplicationURL
    }

    APPLICATION {
        int ApplicationID PK
        int StudentID FK
        int BursaryID FK
        string ApplicationStatus
        date ApplicationDate
    }

    FAVOURITE {
        int FavouriteID PK
        int StudentID FK
        int BursaryID FK
        date DateSaved
    }

    ELIGIBILITY {
        int EligibilityID PK
        int BursaryID FK
        string Requirement
    }
