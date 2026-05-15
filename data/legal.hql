-- =============================================================================
-- Domain: Legal
-- =============================================================================

-- Database: client_cases
CREATE DATABASE IF NOT EXISTS client_cases;
USE client_cases;

CREATE TABLE client_cases.client_matter (
  `matter_id` INT COMMENT 'Unique matter identifier',
  `client_name` STRING COMMENT 'Client full name',
  `client_email` STRING COMMENT 'Client email address',
  `client_phone` STRING COMMENT 'Client phone number',
  `client_address` STRING COMMENT 'Client address',
  `case_number` STRING COMMENT 'Court case number',
  `case_type` STRING COMMENT 'Civil Criminal Family Probate',
  `case_status` STRING COMMENT 'Active Closed Pending',
  `attorney_id` INT COMMENT 'Lead attorney ID',
  `opened_date` DATE COMMENT 'Matter open date',
  `closed_date` DATE COMMENT 'Matter close date',
  `jurisdiction` STRING COMMENT 'Court jurisdiction',
  `case_description` STRING COMMENT 'Brief description'
);

CREATE TABLE client_cases.legal_documents (
  `doc_id` INT COMMENT 'Document ID',
  `matter_id` INT COMMENT 'Associated matter',
  `doc_type` STRING COMMENT 'Contract Motion Brief Deposition',
  `doc_title` STRING COMMENT 'Document title',
  `author_name` STRING COMMENT 'Document author',
  `created_date` DATE COMMENT 'Creation date',
  `file_path` STRING COMMENT 'Storage location',
  `is_confidential` BOOLEAN COMMENT 'Confidential flag',
  `version_number` INT COMMENT 'Document version'
);

CREATE TABLE client_cases.billing_entries (
  `invoice_id` INT COMMENT 'Invoice ID',
  `matter_id` INT COMMENT 'Matter reference',
  `attorney_id` INT COMMENT 'Billing attorney',
  `billing_date` DATE COMMENT 'Invoice date',
  `hours_worked` DECIMAL(6,2) COMMENT 'Billable hours',
  `hourly_rate` DECIMAL(10,2) COMMENT 'Rate charged',
  `description` STRING COMMENT 'Work description',
  `total_amount` DECIMAL(10,2) COMMENT 'Line total',
  `status` STRING COMMENT 'Draft Sent Paid'
);

-- Database: court_records
CREATE DATABASE IF NOT EXISTS court_records;
USE court_records;

CREATE TABLE court_records.hearing_schedule (
  `hearing_id` INT COMMENT 'Hearing ID',
  `case_number` STRING COMMENT 'Case reference',
  `court_name` STRING COMMENT 'Court name',
  `courtroom` STRING COMMENT 'Courtroom number',
  `hearing_type` STRING COMMENT 'Motion Trial Conference',
  `scheduled_date` TIMESTAMP COMMENT 'Hearing date time',
  `judge_name` STRING COMMENT 'Assigned judge',
  `attorney_present` INT COMMENT 'Attorney attending',
  `notes` STRING COMMENT 'Hearing notes'
);

CREATE TABLE court_records.judgment_entries (
  `judgment_id` INT COMMENT 'Judgment ID',
  `case_number` STRING COMMENT 'Case reference',
  `judgment_date` DATE COMMENT 'Judgment date',
  `judgment_amount` DECIMAL(12,2) COMMENT 'Judgment amount',
  `prevailing_party` STRING COMMENT 'Winning party',
  `judgment_type` STRING COMMENT 'Final Interlocutory',
  `status` STRING COMMENT 'Paid Pending Appealed'
);

-- Database: compliance_tracking
CREATE DATABASE IF NOT EXISTS compliance_tracking;
USE compliance_tracking;

CREATE TABLE compliance_tracking.regulatory_filings (
  `filing_id` INT COMMENT 'Filing ID',
  `entity_name` STRING COMMENT 'Filing entity',
  `regulatory_body` STRING COMMENT 'Agency name',
  `filing_type` STRING COMMENT 'Annual Quarterly Special',
  `due_date` DATE COMMENT 'Filing deadline',
  `submitted_date` DATE COMMENT 'Submission date',
  `status` STRING COMMENT 'Pending Submitted Approved',
  `preparer_name` STRING COMMENT 'Preparer',
  `reviewer_name` STRING COMMENT 'Reviewer'
);

CREATE TABLE compliance_tracking.ethics_complaints (
  `complaint_id` INT COMMENT 'Complaint ID',
  `reporter_name` STRING COMMENT 'Reporter name',
  `reporter_email` STRING COMMENT 'Reporter email',
  `complaint_date` DATE COMMENT 'Date received',
  `subject` STRING COMMENT 'Complaint subject',
  `description` STRING COMMENT 'Complaint details',
  `assigned_investigator` INT COMMENT 'Investigator ID',
  `status` STRING COMMENT 'Open Investigating Resolved',
  `resolution_date` DATE COMMENT 'Close date'
);