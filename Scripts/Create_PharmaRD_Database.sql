-- Pharmaceutical R&D Analytics Database Creation Script
-- This script creates a comprehensive database for pharmaceutical research and development analytics
-- Includes clinical trials, drug development, regulatory compliance, and safety monitoring

USE master;
GO

-- Create database if it doesn't exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'PharmaRD_Database')
BEGIN
    CREATE DATABASE PharmaRD_Database
    ON (
        NAME = 'PharmaRD_Database',
        FILENAME = 'C:\Data\PharmaRD_Database.mdf',
        SIZE = 1GB,
        MAXSIZE = 10GB,
        FILEGROWTH = 100MB
    )
    LOG ON (
        NAME = 'PharmaRD_Database_Log',
        FILENAME = 'C:\Data\PharmaRD_Database_Log.ldf',
        SIZE = 100MB,
        MAXSIZE = 1GB,
        FILEGROWTH = 10MB
    );
END;
GO

USE PharmaRD_Database;
GO

-- Create schemas for data organization
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'STG')
    EXEC('CREATE SCHEMA STG'); -- Staging data

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Clinical')
    EXEC('CREATE SCHEMA Clinical'); -- Clinical trial data

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Drug')
    EXEC('CREATE SCHEMA Drug'); -- Drug development data

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Regulatory')
    EXEC('CREATE SCHEMA Regulatory'); -- Regulatory compliance data

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Safety')
    EXEC('CREATE SCHEMA Safety'); -- Safety and adverse events

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Manufacturing')
    EXEC('CREATE SCHEMA Manufacturing'); -- Manufacturing and quality

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'Analytics')
    EXEC('CREATE SCHEMA Analytics'); -- Analytics and reporting

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'LOG')
    EXEC('CREATE SCHEMA LOG'); -- Logging and audit

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'REF')
    EXEC('CREATE SCHEMA REF'); -- Reference data

GO

-- Reference Tables
CREATE TABLE REF.DrugCompounds (
    CompoundID INT IDENTITY(1,1) PRIMARY KEY,
    CompoundName NVARCHAR(255) NOT NULL,
    ChemicalFormula NVARCHAR(500),
    MolecularWeight DECIMAL(10,4),
    TherapeuticArea NVARCHAR(100),
    MechanismOfAction NVARCHAR(500),
    DevelopmentStage NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE REF.ClinicalSites (
    SiteID INT IDENTITY(1,1) PRIMARY KEY,
    SiteName NVARCHAR(255) NOT NULL,
    SiteCode NVARCHAR(50) UNIQUE,
    Country NVARCHAR(100),
    Region NVARCHAR(100),
    PrincipalInvestigator NVARCHAR(255),
    ContactEmail NVARCHAR(255),
    Phone NVARCHAR(50),
    Certification NVARCHAR(100),
    Status NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE REF.RegulatoryAgencies (
    AgencyID INT IDENTITY(1,1) PRIMARY KEY,
    AgencyName NVARCHAR(255) NOT NULL,
    AgencyCode NVARCHAR(10) UNIQUE,
    Country NVARCHAR(100),
    Region NVARCHAR(100),
    ContactInfo NVARCHAR(500),
    Website NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE REF.TherapeuticAreas (
    TherapeuticAreaID INT IDENTITY(1,1) PRIMARY KEY,
    AreaName NVARCHAR(255) NOT NULL,
    AreaCode NVARCHAR(20) UNIQUE,
    Description NVARCHAR(1000),
    RegulatoryRequirements NVARCHAR(MAX),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Staging Tables
CREATE TABLE STG.ClinicalTrialData (
    TrialID NVARCHAR(50),
    TrialTitle NVARCHAR(1000),
    CompoundName NVARCHAR(255),
    Phase NVARCHAR(20),
    StudyType NVARCHAR(100),
    PrimaryEndpoint NVARCHAR(1000),
    SecondaryEndpoints NVARCHAR(MAX),
    PatientPopulation NVARCHAR(500),
    InclusionCriteria NVARCHAR(MAX),
    ExclusionCriteria NVARCHAR(MAX),
    PlannedEnrollment INT,
    ActualEnrollment INT,
    StartDate DATE,
    CompletionDate DATE,
    Status NVARCHAR(50),
    SponsorName NVARCHAR(255),
    PrincipalInvestigator NVARCHAR(255),
    StudySites INT,
    Countries NVARCHAR(500),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.PatientData (
    PatientID NVARCHAR(50),
    TrialID NVARCHAR(50),
    SiteID NVARCHAR(50),
    SubjectNumber NVARCHAR(50),
    Demographics NVARCHAR(MAX), -- JSON format for flexibility
    MedicalHistory NVARCHAR(MAX),
    ConcomitantMedications NVARCHAR(MAX),
    BaselineVitals NVARCHAR(MAX),
    EnrollmentDate DATE,
    RandomizationDate DATE,
    TreatmentArm NVARCHAR(100),
    CompletionStatus NVARCHAR(50),
    DiscontinuationReason NVARCHAR(500),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.ClinicalOutcomes (
    OutcomeID BIGINT IDENTITY(1,1) PRIMARY KEY,
    PatientID NVARCHAR(50),
    TrialID NVARCHAR(50),
    VisitNumber INT,
    VisitDate DATE,
    EndpointType NVARCHAR(100),
    EndpointName NVARCHAR(255),
    MeasurementValue NVARCHAR(255),
    Unit NVARCHAR(50),
    ReferenceRange NVARCHAR(100),
    ClinicalSignificance NVARCHAR(100),
    AssessmentDate DATE,
    Assessor NVARCHAR(255),
    DataQualityFlag NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.AdverseEvents (
    EventID BIGINT IDENTITY(1,1) PRIMARY KEY,
    PatientID NVARCHAR(50),
    TrialID NVARCHAR(50),
    EventTerm NVARCHAR(255),
    MedDRACode NVARCHAR(20),
    Severity NVARCHAR(50),
    Seriousness NVARCHAR(50),
    Causality NVARCHAR(100),
    OnsetDate DATE,
    ResolutionDate DATE,
    Outcome NVARCHAR(100),
    ActionTaken NVARCHAR(255),
    ReportedBy NVARCHAR(255),
    ReportDate DATE,
    RegulatoryReporting NVARCHAR(100),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.DrugDevelopmentData (
    CompoundID NVARCHAR(50),
    CompoundName NVARCHAR(255),
    DevelopmentStage NVARCHAR(100),
    MilestoneType NVARCHAR(100),
    MilestoneDescription NVARCHAR(1000),
    PlannedDate DATE,
    ActualDate DATE,
    Status NVARCHAR(50),
    CriticalPath BIT,
    Dependencies NVARCHAR(MAX),
    RiskLevel NVARCHAR(50),
    Mitigation NVARCHAR(1000),
    ResponsibleTeam NVARCHAR(255),
    Budget DECIMAL(15,2),
    ActualCost DECIMAL(15,2),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.RegulatorySubmissions (
    SubmissionID NVARCHAR(50),
    CompoundName NVARCHAR(255),
    SubmissionType NVARCHAR(100),
    RegulatoryAgency NVARCHAR(100),
    SubmissionDate DATE,
    ReviewPeriod INT,
    ExpectedDecisionDate DATE,
    ActualDecisionDate DATE,
    Decision NVARCHAR(100),
    DecisionReason NVARCHAR(1000),
    Conditions NVARCHAR(MAX),
    NextSteps NVARCHAR(1000),
    Priority NVARCHAR(50),
    FastTrack BIT,
    BreakthroughDesignation BIT,
    OrphanDrug BIT,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE STG.ManufacturingData (
    BatchID NVARCHAR(50),
    CompoundName NVARCHAR(255),
    ManufacturingSite NVARCHAR(255),
    BatchSize DECIMAL(10,2),
    Unit NVARCHAR(50),
    ManufactureDate DATE,
    ExpirationDate DATE,
    QualityControlResults NVARCHAR(MAX), -- JSON format
    Specifications NVARCHAR(MAX),
    Deviations NVARCHAR(MAX),
    ReleaseStatus NVARCHAR(50),
    ReleaseDate DATE,
    StorageConditions NVARCHAR(255),
    StabilityData NVARCHAR(MAX),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Clinical Analytics Tables
CREATE TABLE Clinical.TrialPerformance (
    TrialID NVARCHAR(50) PRIMARY KEY,
    EnrollmentRate DECIMAL(5,2),
    ScreenFailureRate DECIMAL(5,2),
    DropoutRate DECIMAL(5,2),
    ProtocolDeviations INT,
    DataQualityScore DECIMAL(5,2),
    TimelineAdherence DECIMAL(5,2),
    BudgetUtilization DECIMAL(5,2),
    SitePerformanceScore DECIMAL(5,2),
    CalculationDate DATE,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE Clinical.EfficacyAnalysis (
    AnalysisID BIGINT IDENTITY(1,1) PRIMARY KEY,
    TrialID NVARCHAR(50),
    EndpointType NVARCHAR(100),
    TreatmentArm NVARCHAR(100),
    ControlArm NVARCHAR(100),
    EffectSize DECIMAL(10,4),
    PValue DECIMAL(10,8),
    ConfidenceInterval NVARCHAR(100),
    StatisticalSignificance BIT,
    ClinicalSignificance BIT,
    AnalysisPopulation NVARCHAR(100),
    AnalysisMethod NVARCHAR(255),
    AnalysisDate DATE,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Safety Analytics Tables
CREATE TABLE Safety.SafetyProfile (
    CompoundID NVARCHAR(50),
    SafetyParameter NVARCHAR(255),
    Incidence DECIMAL(5,2),
    Severity NVARCHAR(50),
    RiskLevel NVARCHAR(50),
    MitigationStrategy NVARCHAR(1000),
    RegulatoryImpact NVARCHAR(500),
    MonitoringRequirements NVARCHAR(1000),
    CalculationDate DATE,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE Safety.SignalDetection (
    SignalID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CompoundName NVARCHAR(255),
    AdverseEvent NVARCHAR(255),
    SignalStrength DECIMAL(5,2),
    StatisticalSignificance BIT,
    ClinicalRelevance NVARCHAR(100),
    ActionRequired BIT,
    RecommendedAction NVARCHAR(1000),
    DetectionDate DATE,
    Status NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Drug Development Analytics Tables
CREATE TABLE Drug.DevelopmentTimeline (
    CompoundID NVARCHAR(50),
    Phase NVARCHAR(50),
    PlannedDuration INT, -- months
    ActualDuration INT,
    DelayReason NVARCHAR(1000),
    CriticalPath BIT,
    RiskFactors NVARCHAR(MAX),
    SuccessProbability DECIMAL(5,2),
    InvestmentToDate DECIMAL(15,2),
    ProjectedCost DECIMAL(15,2),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE Drug.PortfolioAnalysis (
    AnalysisDate DATE,
    TherapeuticArea NVARCHAR(100),
    TotalCompounds INT,
    PhaseICompounds INT,
    PhaseIICompounds INT,
    PhaseIIICompounds INT,
    RegistrationCompounds INT,
    CommercialCompounds INT,
    TotalInvestment DECIMAL(18,2),
    ProjectedRevenue DECIMAL(18,2),
    RiskAdjustedNPV DECIMAL(18,2),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Regulatory Analytics Tables
CREATE TABLE Regulatory.ComplianceTracking (
    CompoundID NVARCHAR(50),
    RegulatoryRequirement NVARCHAR(255),
    RequirementType NVARCHAR(100),
    DueDate DATE,
    CompletionDate DATE,
    Status NVARCHAR(50),
    ComplianceScore DECIMAL(5,2),
    RiskLevel NVARCHAR(50),
    ResponsiblePerson NVARCHAR(255),
    Comments NVARCHAR(1000),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Manufacturing Analytics Tables
CREATE TABLE Manufacturing.QualityMetrics (
    MetricDate DATE,
    ManufacturingSite NVARCHAR(255),
    CompoundName NVARCHAR(255),
    BatchYield DECIMAL(5,2),
    QualityScore DECIMAL(5,2),
    DeviationRate DECIMAL(5,2),
    RightFirstTime DECIMAL(5,2),
    CostPerUnit DECIMAL(10,2),
    OEE DECIMAL(5,2), -- Overall Equipment Effectiveness
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Logging and Audit Tables
CREATE TABLE LOG.ExecutionLog (
    ExecutionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    PackageName NVARCHAR(255),
    ExecutionStatus NVARCHAR(50),
    StartTime DATETIME2,
    EndTime DATETIME2,
    ProcessingDate DATE,
    RecordsProcessed BIGINT,
    ErrorMessage NVARCHAR(MAX),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE LOG.DataQualityLog (
    LogID BIGINT IDENTITY(1,1) PRIMARY KEY,
    TableName NVARCHAR(255),
    QualityCheck NVARCHAR(255),
    CheckResult NVARCHAR(50),
    RecordsAffected BIGINT,
    QualityScore DECIMAL(5,2),
    Issues NVARCHAR(MAX),
    CheckDate DATETIME2,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

CREATE TABLE LOG.RegulatoryAuditLog (
    AuditID BIGINT IDENTITY(1,1) PRIMARY KEY,
    AuditType NVARCHAR(100),
    CompoundID NVARCHAR(50),
    TrialID NVARCHAR(50),
    UserID NVARCHAR(255),
    Action NVARCHAR(255),
    OldValue NVARCHAR(MAX),
    NewValue NVARCHAR(MAX),
    Reason NVARCHAR(1000),
    AuditDate DATETIME2,
    IPAddress NVARCHAR(50),
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- Create indexes for performance
CREATE NONCLUSTERED INDEX IX_ClinicalTrialData_TrialID ON STG.ClinicalTrialData(TrialID);
CREATE NONCLUSTERED INDEX IX_ClinicalTrialData_Phase ON STG.ClinicalTrialData(Phase);
CREATE NONCLUSTERED INDEX IX_ClinicalTrialData_Status ON STG.ClinicalTrialData(Status);

CREATE NONCLUSTERED INDEX IX_PatientData_TrialID ON STG.PatientData(TrialID);
CREATE NONCLUSTERED INDEX IX_PatientData_PatientID ON STG.PatientData(PatientID);

CREATE NONCLUSTERED INDEX IX_AdverseEvents_TrialID ON STG.AdverseEvents(TrialID);
CREATE NONCLUSTERED INDEX IX_AdverseEvents_Severity ON STG.AdverseEvents(Severity);
CREATE NONCLUSTERED INDEX IX_AdverseEvents_OnsetDate ON STG.AdverseEvents(OnsetDate);

CREATE NONCLUSTERED INDEX IX_DrugDevelopmentData_CompoundID ON STG.DrugDevelopmentData(CompoundID);
CREATE NONCLUSTERED INDEX IX_DrugDevelopmentData_Stage ON STG.DrugDevelopmentData(DevelopmentStage);

-- Create views for common queries
CREATE VIEW Analytics.TrialOverview AS
SELECT 
    t.TrialID,
    t.TrialTitle,
    t.CompoundName,
    t.Phase,
    t.Status,
    t.PlannedEnrollment,
    t.ActualEnrollment,
    CAST(t.ActualEnrollment AS FLOAT) / NULLIF(t.PlannedEnrollment, 0) * 100 AS EnrollmentPercentage,
    t.StartDate,
    t.CompletionDate,
    DATEDIFF(DAY, t.StartDate, ISNULL(t.CompletionDate, GETDATE())) AS StudyDuration,
    COUNT(DISTINCT p.PatientID) AS EnrolledPatients,
    COUNT(DISTINCT ae.EventID) AS AdverseEvents
FROM STG.ClinicalTrialData t
LEFT JOIN STG.PatientData p ON t.TrialID = p.TrialID
LEFT JOIN STG.AdverseEvents ae ON t.TrialID = ae.TrialID
GROUP BY t.TrialID, t.TrialTitle, t.CompoundName, t.Phase, t.Status, 
         t.PlannedEnrollment, t.ActualEnrollment, t.StartDate, t.CompletionDate;

CREATE VIEW Analytics.CompoundPipeline AS
SELECT 
    d.CompoundName,
    d.DevelopmentStage,
    COUNT(*) AS Milestones,
    SUM(CASE WHEN d.Status = 'Completed' THEN 1 ELSE 0 END) AS CompletedMilestones,
    SUM(CASE WHEN d.Status = 'In Progress' THEN 1 ELSE 0 END) AS InProgressMilestones,
    SUM(CASE WHEN d.Status = 'Delayed' THEN 1 ELSE 0 END) AS DelayedMilestones,
    SUM(d.Budget) AS TotalBudget,
    SUM(d.ActualCost) AS ActualCost,
    MAX(d.PlannedDate) AS NextMilestone
FROM STG.DrugDevelopmentData d
GROUP BY d.CompoundName, d.DevelopmentStage;

PRINT 'Pharmaceutical R&D Analytics database created successfully!';
PRINT 'Database includes:';
PRINT '- Clinical trial management and analytics';
PRINT '- Drug development pipeline tracking';
PRINT '- Regulatory compliance monitoring';
PRINT '- Safety and adverse event management';
PRINT '- Manufacturing quality control';
PRINT '- Comprehensive audit and logging';
PRINT '- Advanced analytics and reporting capabilities';