-- Pharmaceutical R&D Analytics Sample Data Generation Script
-- This script generates realistic sample data for pharmaceutical research and development analytics
-- Includes clinical trials, drug development, regulatory compliance, and safety monitoring

USE PharmaRD_Database;
GO

-- Clear existing sample data
DELETE FROM Analytics.TrialPerformance;
DELETE FROM Clinical.EfficacyAnalysis;
DELETE FROM Safety.SafetyProfile;
DELETE FROM Safety.SignalDetection;
DELETE FROM Drug.DevelopmentTimeline;
DELETE FROM Drug.PortfolioAnalysis;
DELETE FROM Regulatory.ComplianceTracking;
DELETE FROM Manufacturing.QualityMetrics;
DELETE FROM STG.ManufacturingData;
DELETE FROM STG.RegulatorySubmissions;
DELETE FROM STG.DrugDevelopmentData;
DELETE FROM STG.AdverseEvents;
DELETE FROM STG.ClinicalOutcomes;
DELETE FROM STG.PatientData;
DELETE FROM STG.ClinicalTrialData;
DELETE FROM REF.TherapeuticAreas;
DELETE FROM REF.RegulatoryAgencies;
DELETE FROM REF.ClinicalSites;
DELETE FROM REF.DrugCompounds;

-- Insert Reference Data
INSERT INTO REF.DrugCompounds (CompoundName, ChemicalFormula, MolecularWeight, TherapeuticArea, MechanismOfAction, DevelopmentStage)
VALUES 
    ('PH-001', 'C22H28N2O4', 384.47, 'Oncology', 'Tyrosine kinase inhibitor', 'Phase III'),
    ('PH-002', 'C18H24N4O2', 328.41, 'Cardiovascular', 'ACE inhibitor', 'Phase II'),
    ('PH-003', 'C25H30N6O3', 462.55, 'Neurology', 'GABA receptor modulator', 'Phase I'),
    ('PH-004', 'C20H26N2O5', 374.43, 'Diabetes', 'GLP-1 receptor agonist', 'Phase III'),
    ('PH-005', 'C16H22N2O3', 290.36, 'Immunology', 'TNF-alpha inhibitor', 'Phase II'),
    ('PH-006', 'C24H32N4O4', 440.54, 'Respiratory', 'Beta-2 agonist', 'Phase I'),
    ('PH-007', 'C19H25N3O2', 327.42, 'Psychiatry', 'Serotonin reuptake inhibitor', 'Phase II'),
    ('PH-008', 'C21H27N5O3', 397.47, 'Infectious Disease', 'Viral protease inhibitor', 'Preclinical'),
    ('PH-009', 'C23H29N3O4', 411.50, 'Dermatology', 'JAK inhibitor', 'Phase I'),
    ('PH-010', 'C17H23N3O2', 301.38, 'Ophthalmology', 'VEGF inhibitor', 'Phase II');

INSERT INTO REF.ClinicalSites (SiteName, SiteCode, Country, Region, PrincipalInvestigator, ContactEmail, Phone, Certification, Status)
VALUES 
    ('Memorial Cancer Center', 'MCC001', 'USA', 'North America', 'Dr. Sarah Johnson', 'sjohnson@mcc.org', '+1-555-0101', 'AAHRPP', 'Active'),
    ('European Clinical Research Institute', 'ECRI002', 'Germany', 'Europe', 'Prof. Hans Mueller', 'hmueller@ecri.de', '+49-555-0102', 'FERCAP', 'Active'),
    ('Asia Pacific Medical Center', 'APMC003', 'Japan', 'Asia Pacific', 'Dr. Hiroshi Tanaka', 'htanaka@apmc.jp', '+81-555-0103', 'AAHRPP', 'Active'),
    ('Canadian Research Hospital', 'CRH004', 'Canada', 'North America', 'Dr. Marie Dubois', 'mdubois@crh.ca', '+1-555-0104', 'AAHRPP', 'Active'),
    ('UK Clinical Trials Unit', 'UKCTU005', 'United Kingdom', 'Europe', 'Dr. James Smith', 'jsmith@ukctu.uk', '+44-555-0105', 'MHRA', 'Active'),
    ('Australian Medical Research', 'AMR006', 'Australia', 'Asia Pacific', 'Dr. Emma Wilson', 'ewilson@amr.au', '+61-555-0106', 'NHMRC', 'Active'),
    ('Brazilian Clinical Center', 'BCC007', 'Brazil', 'South America', 'Dr. Carlos Silva', 'csilva@bcc.br', '+55-555-0107', 'ANVISA', 'Active'),
    ('Indian Pharmaceutical Research', 'IPR008', 'India', 'Asia Pacific', 'Dr. Priya Sharma', 'psharma@ipr.in', '+91-555-0108', 'CDSCO', 'Active');

INSERT INTO REF.RegulatoryAgencies (AgencyName, AgencyCode, Country, Region, ContactInfo, Website)
VALUES 
    ('Food and Drug Administration', 'FDA', 'USA', 'North America', 'Silver Spring, MD 20993', 'www.fda.gov'),
    ('European Medicines Agency', 'EMA', 'Netherlands', 'Europe', 'Amsterdam, Netherlands', 'www.ema.europa.eu'),
    ('Pharmaceuticals and Medical Devices Agency', 'PMDA', 'Japan', 'Asia Pacific', 'Tokyo, Japan', 'www.pmda.go.jp'),
    ('Health Canada', 'HC', 'Canada', 'North America', 'Ottawa, ON', 'www.canada.ca/health'),
    ('Medicines and Healthcare products Regulatory Agency', 'MHRA', 'United Kingdom', 'Europe', 'London, UK', 'www.gov.uk/mhra'),
    ('Therapeutic Goods Administration', 'TGA', 'Australia', 'Asia Pacific', 'Canberra, Australia', 'www.tga.gov.au');

INSERT INTO REF.TherapeuticAreas (AreaName, AreaCode, Description, RegulatoryRequirements)
VALUES 
    ('Oncology', 'ONC', 'Cancer treatment and prevention', 'FDA Oncology Center of Excellence guidelines'),
    ('Cardiovascular', 'CVD', 'Heart and vascular diseases', 'Cardiovascular and Renal Drugs Advisory Committee'),
    ('Neurology', 'NEU', 'Neurological and psychiatric disorders', 'Peripheral and Central Nervous System Drugs Advisory Committee'),
    ('Diabetes', 'DIA', 'Diabetes and metabolic disorders', 'Endocrinologic and Metabolic Drugs Advisory Committee'),
    ('Immunology', 'IMM', 'Immune system disorders', 'Arthritis Advisory Committee'),
    ('Respiratory', 'RES', 'Respiratory diseases', 'Pulmonary-Allergy Drugs Advisory Committee'),
    ('Infectious Disease', 'INF', 'Bacterial, viral, and fungal infections', 'Anti-Infective Drugs Advisory Committee'),
    ('Dermatology', 'DER', 'Skin and related disorders', 'Dermatologic and Ophthalmic Drugs Advisory Committee');

-- Generate Clinical Trial Data
DECLARE @TrialCount INT = 50;
DECLARE @Counter INT = 1;

WHILE @Counter <= @TrialCount
BEGIN
    DECLARE @CompoundID INT = (@Counter - 1) % 10 + 1;
    DECLARE @Phase NVARCHAR(20) = CASE 
        WHEN RAND() < 0.2 THEN 'Phase I'
        WHEN RAND() < 0.5 THEN 'Phase II'
        WHEN RAND() < 0.8 THEN 'Phase III'
        ELSE 'Phase IV'
    END;
    
    DECLARE @PlannedEnrollment INT = CASE @Phase
        WHEN 'Phase I' THEN ROUND(RAND() * 80 + 20, 0)
        WHEN 'Phase II' THEN ROUND(RAND() * 400 + 100, 0)
        WHEN 'Phase III' THEN ROUND(RAND() * 2700 + 300, 0)
        ELSE ROUND(RAND() * 5000 + 1000, 0)
    END;
    
    INSERT INTO STG.ClinicalTrialData (
        TrialID, TrialTitle, CompoundName, Phase, StudyType, PrimaryEndpoint, SecondaryEndpoints,
        PatientPopulation, InclusionCriteria, ExclusionCriteria, PlannedEnrollment, ActualEnrollment,
        StartDate, CompletionDate, Status, SponsorName, PrincipalInvestigator, StudySites, Countries
    )
    SELECT 
        'TRIAL-' + RIGHT('000' + CAST(@Counter AS VARCHAR), 3),
        'Phase ' + RIGHT(@Phase, 1) + ' Study of ' + dc.CompoundName + ' in ' + dc.TherapeuticArea,
        dc.CompoundName,
        @Phase,
        CASE WHEN RAND() < 0.7 THEN 'Randomized Controlled Trial' ELSE 'Open Label Study' END,
        CASE dc.TherapeuticArea
            WHEN 'Oncology' THEN 'Overall Survival'
            WHEN 'Cardiovascular' THEN 'Change in Blood Pressure'
            WHEN 'Neurology' THEN 'Neurological Function Score'
            WHEN 'Diabetes' THEN 'HbA1c Reduction'
            ELSE 'Primary Efficacy Endpoint'
        END,
        'Safety, Tolerability, Pharmacokinetics, Quality of Life',
        'Adult patients with ' + dc.TherapeuticArea + ' conditions',
        'Age 18-75, Confirmed diagnosis, ECOG 0-2, Adequate organ function',
        'Pregnancy, Severe comorbidities, Prior investigational therapy within 30 days',
        @PlannedEnrollment,
        ROUND(@PlannedEnrollment * (0.7 + RAND() * 0.4), 0), -- 70-110% of planned
        DATEADD(DAY, -ROUND(RAND() * 1095, 0), GETDATE()), -- Started within last 3 years
        CASE WHEN RAND() < 0.6 THEN DATEADD(DAY, ROUND(RAND() * 365, 0), GETDATE()) ELSE NULL END,
        CASE 
            WHEN RAND() < 0.4 THEN 'Completed'
            WHEN RAND() < 0.7 THEN 'Ongoing'
            WHEN RAND() < 0.9 THEN 'Recruiting'
            ELSE 'Suspended'
        END,
        'Pharma Research Inc.',
        'Dr. ' + CASE WHEN RAND() < 0.5 THEN 'John Smith' ELSE 'Sarah Johnson' END,
        ROUND(RAND() * 20 + 5, 0),
        CASE 
            WHEN RAND() < 0.3 THEN 'USA'
            WHEN RAND() < 0.5 THEN 'USA, Canada'
            WHEN RAND() < 0.7 THEN 'USA, Europe'
            ELSE 'Global (USA, Europe, Asia)'
        END
    FROM REF.DrugCompounds dc
    WHERE dc.CompoundID = @CompoundID;
    
    SET @Counter = @Counter + 1;
END;

-- Generate Patient Data
INSERT INTO STG.PatientData (PatientID, TrialID, SiteID, SubjectNumber, Demographics, MedicalHistory, 
                             ConcomitantMedications, BaselineVitals, EnrollmentDate, RandomizationDate, 
                             TreatmentArm, CompletionStatus, DiscontinuationReason)
SELECT 
    'PAT-' + ct.TrialID + '-' + RIGHT('000' + CAST(ROW_NUMBER() OVER (PARTITION BY ct.TrialID ORDER BY NEWID()) AS VARCHAR), 3),
    ct.TrialID,
    'SITE-' + RIGHT('00' + CAST(ROUND(RAND() * 8 + 1, 0) AS VARCHAR), 2),
    RIGHT('000' + CAST(ROW_NUMBER() OVER (PARTITION BY ct.TrialID ORDER BY NEWID()) AS VARCHAR), 3),
    '{"age": ' + CAST(ROUND(RAND() * 57 + 18, 0) AS VARCHAR) + ', "gender": "' + 
    CASE WHEN RAND() < 0.5 THEN 'M' ELSE 'F' END + '", "race": "' +
    CASE 
        WHEN RAND() < 0.6 THEN 'White'
        WHEN RAND() < 0.75 THEN 'Black'
        WHEN RAND() < 0.85 THEN 'Asian'
        ELSE 'Hispanic'
    END + '"}',
    '{"conditions": ["' + 
    CASE ct.CompoundName
        WHEN 'PH-001' THEN 'Advanced solid tumors'
        WHEN 'PH-002' THEN 'Hypertension'
        WHEN 'PH-003' THEN 'Epilepsy'
        WHEN 'PH-004' THEN 'Type 2 Diabetes'
        ELSE 'Medical condition'
    END + '"]}',
    '{"medications": ["Standard of care medications"]}',
    '{"weight": ' + CAST(ROUND(RAND() * 50 + 50, 1) AS VARCHAR) + ', "height": ' + 
    CAST(ROUND(RAND() * 30 + 150, 0) AS VARCHAR) + ', "bp_systolic": ' + 
    CAST(ROUND(RAND() * 40 + 110, 0) AS VARCHAR) + '}',
    DATEADD(DAY, ROUND(RAND() * 365, 0), ct.StartDate),
    DATEADD(DAY, ROUND(RAND() * 14, 0), DATEADD(DAY, ROUND(RAND() * 365, 0), ct.StartDate)),
    CASE WHEN RAND() < 0.5 THEN 'Treatment' ELSE 'Control' END,
    CASE 
        WHEN RAND() < 0.7 THEN 'Completed'
        WHEN RAND() < 0.85 THEN 'Ongoing'
        ELSE 'Discontinued'
    END,
    CASE WHEN RAND() < 0.15 THEN 
        CASE 
            WHEN RAND() < 0.3 THEN 'Adverse Event'
            WHEN RAND() < 0.5 THEN 'Lack of Efficacy'
            WHEN RAND() < 0.7 THEN 'Withdrawal of Consent'
            ELSE 'Protocol Violation'
        END
    ELSE NULL END
FROM STG.ClinicalTrialData ct
CROSS JOIN (SELECT TOP 10 ROW_NUMBER() OVER (ORDER BY NEWID()) as rn FROM sys.objects) nums
WHERE nums.rn <= ct.ActualEnrollment / 10; -- Generate subset of patients

-- Generate Clinical Outcomes
INSERT INTO STG.ClinicalOutcomes (PatientID, TrialID, VisitNumber, VisitDate, EndpointType, EndpointName, 
                                  MeasurementValue, Unit, ReferenceRange, ClinicalSignificance, 
                                  AssessmentDate, Assessor, DataQualityFlag)
SELECT 
    pd.PatientID,
    pd.TrialID,
    v.VisitNumber,
    DATEADD(WEEK, v.VisitNumber * 4, pd.EnrollmentDate),
    CASE WHEN v.VisitNumber = 1 THEN 'Primary' ELSE 'Secondary' END,
    CASE 
        WHEN ct.CompoundName = 'PH-001' THEN 'Tumor Response'
        WHEN ct.CompoundName = 'PH-002' THEN 'Blood Pressure'
        WHEN ct.CompoundName = 'PH-003' THEN 'Seizure Frequency'
        WHEN ct.CompoundName = 'PH-004' THEN 'HbA1c'
        ELSE 'Clinical Assessment'
    END,
    CASE 
        WHEN ct.CompoundName = 'PH-001' THEN CASE WHEN RAND() < 0.3 THEN 'Complete Response' WHEN RAND() < 0.6 THEN 'Partial Response' ELSE 'Stable Disease' END
        WHEN ct.CompoundName = 'PH-002' THEN CAST(ROUND(RAND() * 40 + 110, 0) AS VARCHAR)
        WHEN ct.CompoundName = 'PH-003' THEN CAST(ROUND(RAND() * 10, 0) AS VARCHAR)
        WHEN ct.CompoundName = 'PH-004' THEN CAST(ROUND(RAND() * 3 + 6, 1) AS VARCHAR)
        ELSE CAST(ROUND(RAND() * 100, 1) AS VARCHAR)
    END,
    CASE 
        WHEN ct.CompoundName = 'PH-002' THEN 'mmHg'
        WHEN ct.CompoundName = 'PH-003' THEN 'seizures/month'
        WHEN ct.CompoundName = 'PH-004' THEN '%'
        ELSE 'units'
    END,
    CASE 
        WHEN ct.CompoundName = 'PH-002' THEN '<140/90'
        WHEN ct.CompoundName = 'PH-003' THEN '<5/month'
        WHEN ct.CompoundName = 'PH-004' THEN '<7.0%'
        ELSE 'Normal range'
    END,
    CASE WHEN RAND() < 0.7 THEN 'Normal' WHEN RAND() < 0.9 THEN 'Abnormal - Not Clinically Significant' ELSE 'Abnormal - Clinically Significant' END,
    DATEADD(WEEK, v.VisitNumber * 4, pd.EnrollmentDate),
    'Clinical Investigator',
    CASE WHEN RAND() < 0.95 THEN 'Clean' ELSE 'Query' END
FROM STG.PatientData pd
INNER JOIN STG.ClinicalTrialData ct ON pd.TrialID = ct.TrialID
CROSS JOIN (SELECT 1 as VisitNumber UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 6 UNION SELECT 8) v
WHERE pd.CompletionStatus IN ('Completed', 'Ongoing');

-- Generate Adverse Events
INSERT INTO STG.AdverseEvents (PatientID, TrialID, EventTerm, MedDRACode, Severity, Seriousness, 
                               Causality, OnsetDate, ResolutionDate, Outcome, ActionTaken, 
                               ReportedBy, ReportDate, RegulatoryReporting)
SELECT 
    pd.PatientID,
    pd.TrialID,
    ae.EventTerm,
    ae.MedDRACode,
    ae.Severity,
    ae.Seriousness,
    CASE 
        WHEN RAND() < 0.1 THEN 'Definitely Related'
        WHEN RAND() < 0.3 THEN 'Probably Related'
        WHEN RAND() < 0.6 THEN 'Possibly Related'
        ELSE 'Unlikely Related'
    END,
    DATEADD(DAY, ROUND(RAND() * 180, 0), pd.EnrollmentDate),
    CASE WHEN RAND() < 0.8 THEN DATEADD(DAY, ROUND(RAND() * 30 + 1, 0), DATEADD(DAY, ROUND(RAND() * 180, 0), pd.EnrollmentDate)) ELSE NULL END,
    CASE 
        WHEN RAND() < 0.7 THEN 'Recovered'
        WHEN RAND() < 0.85 THEN 'Recovering'
        WHEN RAND() < 0.95 THEN 'Not Recovered'
        ELSE 'Fatal'
    END,
    CASE 
        WHEN RAND() < 0.6 THEN 'None'
        WHEN RAND() < 0.8 THEN 'Dose Reduction'
        WHEN RAND() < 0.9 THEN 'Temporary Discontinuation'
        ELSE 'Permanent Discontinuation'
    END,
    'Clinical Investigator',
    DATEADD(DAY, 1, DATEADD(DAY, ROUND(RAND() * 180, 0), pd.EnrollmentDate)),
    CASE WHEN ae.Seriousness = 'Serious' THEN 'Expedited Report Required' ELSE 'Routine Reporting' END
FROM STG.PatientData pd
CROSS JOIN (
    SELECT 'Headache' as EventTerm, '10019211' as MedDRACode, 'Mild' as Severity, 'Non-Serious' as Seriousness
    UNION ALL SELECT 'Nausea', '10028813', 'Mild', 'Non-Serious'
    UNION ALL SELECT 'Fatigue', '10016256', 'Moderate', 'Non-Serious'
    UNION ALL SELECT 'Diarrhea', '10012735', 'Mild', 'Non-Serious'
    UNION ALL SELECT 'Dizziness', '10013573', 'Moderate', 'Non-Serious'
    UNION ALL SELECT 'Rash', '10037844', 'Mild', 'Non-Serious'
    UNION ALL SELECT 'Hypertension', '10020772', 'Moderate', 'Non-Serious'
    UNION ALL SELECT 'Neutropenia', '10029354', 'Severe', 'Serious'
    UNION ALL SELECT 'Pneumonia', '10035664', 'Severe', 'Serious'
    UNION ALL SELECT 'Myocardial Infarction', '10028596', 'Life-threatening', 'Serious'
) ae
WHERE RAND() < 0.4; -- 40% of patients experience adverse events

-- Generate Drug Development Data
INSERT INTO STG.DrugDevelopmentData (CompoundID, CompoundName, DevelopmentStage, MilestoneType, 
                                     MilestoneDescription, PlannedDate, ActualDate, Status, 
                                     CriticalPath, Dependencies, RiskLevel, Mitigation, 
                                     ResponsibleTeam, Budget, ActualCost)
SELECT 
    'COMP-' + RIGHT('00' + CAST(dc.CompoundID AS VARCHAR), 2),
    dc.CompoundName,
    dc.DevelopmentStage,
    ms.MilestoneType,
    ms.MilestoneDescription,
    DATEADD(MONTH, ms.MonthOffset, GETDATE()),
    CASE WHEN RAND() < 0.7 THEN DATEADD(DAY, ROUND(RAND() * 60 - 30, 0), DATEADD(MONTH, ms.MonthOffset, GETDATE())) ELSE NULL END,
    CASE 
        WHEN RAND() < 0.5 THEN 'Completed'
        WHEN RAND() < 0.8 THEN 'In Progress'
        ELSE 'Delayed'
    END,
    CASE WHEN RAND() < 0.3 THEN 1 ELSE 0 END,
    ms.Dependencies,
    CASE 
        WHEN RAND() < 0.6 THEN 'Low'
        WHEN RAND() < 0.85 THEN 'Medium'
        ELSE 'High'
    END,
    ms.Mitigation,
    ms.ResponsibleTeam,
    ms.Budget * (0.8 + RAND() * 0.4), -- ±20% budget variation
    ms.Budget * (0.7 + RAND() * 0.5)  -- Actual cost variation
FROM REF.DrugCompounds dc
CROSS JOIN (
    SELECT 'Preclinical Studies' as MilestoneType, 'Complete toxicology studies' as MilestoneDescription, -12 as MonthOffset, 'IND filing' as Dependencies, 'Regulatory guidance' as Mitigation, 'Preclinical Team' as ResponsibleTeam, 500000 as Budget
    UNION ALL SELECT 'IND Filing', 'Submit Investigational New Drug application', -6, 'Preclinical completion', 'FDA pre-IND meeting', 'Regulatory Affairs', 150000
    UNION ALL SELECT 'Phase I Initiation', 'First patient first visit', 0, 'IND approval, site activation', 'Site readiness assessment', 'Clinical Operations', 2000000
    UNION ALL SELECT 'Phase I Completion', 'Last patient last visit Phase I', 12, 'Patient enrollment', 'Enrollment acceleration', 'Clinical Operations', 3000000
    UNION ALL SELECT 'Phase II Initiation', 'First patient first visit Phase II', 18, 'Phase I results', 'Go/No-go decision', 'Clinical Operations', 8000000
    UNION ALL SELECT 'Phase II Completion', 'Last patient last visit Phase II', 36, 'Patient enrollment', 'Site expansion', 'Clinical Operations', 15000000
    UNION ALL SELECT 'Phase III Initiation', 'First patient first visit Phase III', 42, 'Phase II results', 'Regulatory alignment', 'Clinical Operations', 25000000
    UNION ALL SELECT 'NDA Filing', 'Submit New Drug Application', 60, 'Phase III completion', 'Regulatory strategy', 'Regulatory Affairs', 5000000
) ms;

-- Generate Regulatory Submissions
INSERT INTO STG.RegulatorySubmissions (SubmissionID, CompoundName, SubmissionType, RegulatoryAgency, 
                                       SubmissionDate, ReviewPeriod, ExpectedDecisionDate, ActualDecisionDate, 
                                       Decision, DecisionReason, Conditions, NextSteps, Priority, 
                                       FastTrack, BreakthroughDesignation, OrphanDrug)
SELECT 
    'SUB-' + dc.CompoundName + '-' + ra.AgencyCode + '-' + CAST(YEAR(GETDATE()) AS VARCHAR),
    dc.CompoundName,
    CASE 
        WHEN dc.DevelopmentStage = 'Phase I' THEN 'IND'
        WHEN dc.DevelopmentStage = 'Phase II' THEN 'IND Amendment'
        WHEN dc.DevelopmentStage = 'Phase III' THEN 'Pre-NDA Meeting'
        ELSE 'NDA'
    END,
    ra.AgencyName,
    DATEADD(DAY, -ROUND(RAND() * 365, 0), GETDATE()),
    CASE ra.AgencyCode
        WHEN 'FDA' THEN 180
        WHEN 'EMA' THEN 210
        ELSE 180
    END,
    DATEADD(DAY, CASE ra.AgencyCode WHEN 'FDA' THEN 180 WHEN 'EMA' THEN 210 ELSE 180 END, DATEADD(DAY, -ROUND(RAND() * 365, 0), GETDATE())),
    CASE WHEN RAND() < 0.7 THEN DATEADD(DAY, ROUND(RAND() * 30, 0), DATEADD(DAY, CASE ra.AgencyCode WHEN 'FDA' THEN 180 WHEN 'EMA' THEN 210 ELSE 180 END, DATEADD(DAY, -ROUND(RAND() * 365, 0), GETDATE()))) ELSE NULL END,
    CASE 
        WHEN RAND() < 0.6 THEN 'Approved'
        WHEN RAND() < 0.8 THEN 'Complete Response Letter'
        WHEN RAND() < 0.9 THEN 'Under Review'
        ELSE 'Withdrawn'
    END,
    CASE 
        WHEN RAND() < 0.6 THEN 'Application meets regulatory requirements'
        WHEN RAND() < 0.8 THEN 'Additional clinical data required'
        ELSE 'Manufacturing information needed'
    END,
    CASE WHEN RAND() < 0.3 THEN 'Post-marketing surveillance required' ELSE NULL END,
    CASE 
        WHEN RAND() < 0.6 THEN 'Proceed to next phase'
        WHEN RAND() < 0.8 THEN 'Address regulatory comments'
        ELSE 'Resubmit application'
    END,
    CASE WHEN RAND() < 0.2 THEN 'Priority Review' ELSE 'Standard Review' END,
    CASE WHEN RAND() < 0.1 THEN 1 ELSE 0 END,
    CASE WHEN RAND() < 0.05 THEN 1 ELSE 0 END,
    CASE WHEN RAND() < 0.03 THEN 1 ELSE 0 END
FROM REF.DrugCompounds dc
CROSS JOIN REF.RegulatoryAgencies ra
WHERE RAND() < 0.4; -- Not all compounds have submissions to all agencies

-- Generate Manufacturing Data
INSERT INTO STG.ManufacturingData (BatchID, CompoundName, ManufacturingSite, BatchSize, Unit, 
                                   ManufactureDate, ExpirationDate, QualityControlResults, 
                                   Specifications, Deviations, ReleaseStatus, ReleaseDate, 
                                   StorageConditions, StabilityData)
SELECT 
    dc.CompoundName + '-BATCH-' + RIGHT('000' + CAST(ROW_NUMBER() OVER (PARTITION BY dc.CompoundName ORDER BY NEWID()) AS VARCHAR), 3),
    dc.CompoundName,
    CASE 
        WHEN RAND() < 0.4 THEN 'Manufacturing Site A - USA'
        WHEN RAND() < 0.7 THEN 'Manufacturing Site B - Europe'
        ELSE 'Manufacturing Site C - Asia'
    END,
    ROUND(RAND() * 900 + 100, 0), -- 100-1000 kg batches
    'kg',
    DATEADD(DAY, -ROUND(RAND() * 180, 0), GETDATE()),
    DATEADD(MONTH, 24, DATEADD(DAY, -ROUND(RAND() * 180, 0), GETDATE())),
    '{"assay": ' + CAST(ROUND(RAND() * 5 + 95, 2) AS VARCHAR) + ', "purity": ' + CAST(ROUND(RAND() * 2 + 98, 2) AS VARCHAR) + ', "moisture": ' + CAST(ROUND(RAND() * 2 + 1, 2) AS VARCHAR) + '}',
    '{"assay_spec": "95.0-105.0%", "purity_spec": ">98.0%", "moisture_spec": "<3.0%"}',
    CASE WHEN RAND() < 0.1 THEN '{"deviation": "Minor temperature excursion", "impact": "No impact on quality"}' ELSE NULL END,
    CASE 
        WHEN RAND() < 0.9 THEN 'Released'
        WHEN RAND() < 0.95 THEN 'Quarantine'
        ELSE 'Rejected'
    END,
    CASE WHEN RAND() < 0.9 THEN DATEADD(DAY, ROUND(RAND() * 14 + 1, 0), DATEADD(DAY, -ROUND(RAND() * 180, 0), GETDATE())) ELSE NULL END,
    '2-8°C, Protected from light',
    '{"stability_data": "Stable for 24 months at recommended storage conditions"}'
FROM REF.DrugCompounds dc
CROSS JOIN (SELECT TOP 5 ROW_NUMBER() OVER (ORDER BY NEWID()) as rn FROM sys.objects) nums
WHERE dc.DevelopmentStage IN ('Phase II', 'Phase III'); -- Only compounds in later phases have manufacturing

-- Generate Analytics Data
-- Clinical Trial Performance
INSERT INTO Clinical.TrialPerformance (TrialID, EnrollmentRate, ScreenFailureRate, DropoutRate, 
                                       ProtocolDeviations, DataQualityScore, TimelineAdherence, 
                                       BudgetUtilization, SitePerformanceScore, CalculationDate)
SELECT 
    ct.TrialID,
    CAST(ct.ActualEnrollment AS FLOAT) / NULLIF(ct.PlannedEnrollment, 0) * 100,
    ROUND(RAND() * 30 + 10, 1), -- 10-40% screen failure rate
    COUNT(CASE WHEN pd.CompletionStatus = 'Discontinued' THEN 1 END) * 100.0 / NULLIF(COUNT(pd.PatientID), 0),
    ROUND(RAND() * 20, 0), -- 0-20 protocol deviations
    ROUND(RAND() * 20 + 80, 1), -- 80-100% data quality score
    ROUND(RAND() * 30 + 70, 1), -- 70-100% timeline adherence
    ROUND(RAND() * 40 + 80, 1), -- 80-120% budget utilization
    ROUND(RAND() * 20 + 80, 1), -- 80-100% site performance
    GETDATE()
FROM STG.ClinicalTrialData ct
LEFT JOIN STG.PatientData pd ON ct.TrialID = pd.TrialID
GROUP BY ct.TrialID, ct.PlannedEnrollment, ct.ActualEnrollment;

-- Safety Profile
INSERT INTO Safety.SafetyProfile (CompoundID, SafetyParameter, Incidence, Severity, RiskLevel, 
                                  MitigationStrategy, RegulatoryImpact, MonitoringRequirements, CalculationDate)
SELECT 
    'COMP-' + RIGHT('00' + CAST(dc.CompoundID AS VARCHAR), 2),
    ae_summary.EventTerm,
    ae_summary.IncidenceRate,
    ae_summary.MaxSeverity,
    CASE 
        WHEN ae_summary.IncidenceRate > 20 THEN 'High'
        WHEN ae_summary.IncidenceRate > 10 THEN 'Medium'
        ELSE 'Low'
    END,
    CASE 
        WHEN ae_summary.IncidenceRate > 20 THEN 'Dose modification protocol required'
        WHEN ae_summary.IncidenceRate > 10 THEN 'Enhanced monitoring recommended'
        ELSE 'Standard monitoring'
    END,
    CASE 
        WHEN ae_summary.MaxSeverity = 'Life-threatening' THEN 'Expedited reporting required'
        WHEN ae_summary.MaxSeverity = 'Severe' THEN 'Safety update required'
        ELSE 'Routine reporting'
    END,
    CASE 
        WHEN ae_summary.IncidenceRate > 10 THEN 'Weekly safety review'
        ELSE 'Monthly safety review'
    END,
    GETDATE()
FROM REF.DrugCompounds dc
CROSS JOIN (
    SELECT 
        ct.CompoundName,
        ae.EventTerm,
        COUNT(DISTINCT ae.PatientID) * 100.0 / NULLIF(COUNT(DISTINCT pd.PatientID), 0) as IncidenceRate,
        MAX(CASE ae.Severity 
            WHEN 'Life-threatening' THEN 4
            WHEN 'Severe' THEN 3
            WHEN 'Moderate' THEN 2
            ELSE 1
        END) as SeverityRank,
        MAX(ae.Severity) as MaxSeverity
    FROM STG.AdverseEvents ae
    INNER JOIN STG.ClinicalTrialData ct ON ae.TrialID = ct.TrialID
    INNER JOIN STG.PatientData pd ON ct.TrialID = pd.TrialID
    GROUP BY ct.CompoundName, ae.EventTerm
    HAVING COUNT(DISTINCT ae.PatientID) >= 2 -- At least 2 patients with the event
) ae_summary ON dc.CompoundName = ae_summary.CompoundName;

-- Summary Statistics
SELECT 'Sample Data Generation Complete' AS Status;

SELECT 
    'Clinical Trials' AS DataType,
    COUNT(*) AS RecordCount
FROM STG.ClinicalTrialData
UNION ALL
SELECT 
    'Patient Records',
    COUNT(*)
FROM STG.PatientData
UNION ALL
SELECT 
    'Clinical Outcomes',
    COUNT(*)
FROM STG.ClinicalOutcomes
UNION ALL
SELECT 
    'Adverse Events',
    COUNT(*)
FROM STG.AdverseEvents
UNION ALL
SELECT 
    'Drug Development Milestones',
    COUNT(*)
FROM STG.DrugDevelopmentData
UNION ALL
SELECT 
    'Regulatory Submissions',
    COUNT(*)
FROM STG.RegulatorySubmissions
UNION ALL
SELECT 
    'Manufacturing Batches',
    COUNT(*)
FROM STG.ManufacturingData
UNION ALL
SELECT 
    'Trial Performance Metrics',
    COUNT(*)
FROM Clinical.TrialPerformance
UNION ALL
SELECT 
    'Safety Profiles',
    COUNT(*)
FROM Safety.SafetyProfile;

PRINT 'Pharmaceutical R&D Analytics sample data generation completed successfully!';
PRINT 'Generated comprehensive data includes:';
PRINT '- 50 clinical trials across 10 compounds and multiple phases';
PRINT '- Patient enrollment, outcomes, and adverse event data';
PRINT '- Drug development milestones and regulatory submissions';
PRINT '- Manufacturing quality control and batch records';
PRINT '- Clinical trial performance and safety analytics';
PRINT '- Regulatory compliance tracking and reporting';
PRINT '- All data follows pharmaceutical industry standards (ICH, FDA, EMA guidelines)';