-- =============================================================================
-- Domain: Government
-- =============================================================================

-- Database: citizen_registry
CREATE DATABASE IF NOT EXISTS citizen_registry;
USE citizen_registry;

CREATE TABLE citizen_registry.civil_registry (
  `citizen_id` INT COMMENT 'Unique citizen ID',
  `first_name` STRING COMMENT 'Citizen first name',
  `last_name` STRING COMMENT 'Citizen last name',
  `date_of_birth` DATE COMMENT 'Birth date',
  `ssn` STRING COMMENT 'Social Security Number',
  `home_address` STRING COMMENT 'Residential address',
  `city` STRING COMMENT 'City of residence',
  `state` STRING COMMENT 'State',
  `zip_code` STRING COMMENT 'Postal code',
  `email_address` STRING COMMENT 'Email address',
  `phone_number` STRING COMMENT 'Contact phone',
  `voter_id` STRING COMMENT 'Voter registration ID',
  `registration_date` DATE COMMENT 'Registration date',
  `is_active` BOOLEAN COMMENT 'Active voter flag'
);

CREATE TABLE citizen_registry.property_tax_records (
  `parcel_id` STRING COMMENT 'Property parcel ID',
  `owner_name` STRING COMMENT 'Property owner name',
  `owner_ssn` STRING COMMENT 'Owner SSN',
  `property_address` STRING COMMENT 'Property address',
  `assessed_value` DECIMAL(12,2) COMMENT 'Assessed property value',
  `tax_rate` DECIMAL(6,4) COMMENT 'Tax rate applied',
  `annual_tax` DECIMAL(10,2) COMMENT 'Annual tax amount',
  `amount_paid` DECIMAL(10,2) COMMENT 'Tax paid',
  `due_date` DATE COMMENT 'Tax due date',
  `payment_status` STRING COMMENT 'Paid Delinquent'
);

-- Database: public_safety
CREATE DATABASE IF NOT EXISTS public_safety;
USE public_safety;

CREATE TABLE public_safety.incident_reports (
  `incident_id` INT COMMENT 'Unique incident ID',
  `report_number` STRING COMMENT 'Official report number',
  `incident_date` TIMESTAMP COMMENT 'Date and time',
  `incident_type` STRING COMMENT 'Type of incident',
  `location` STRING COMMENT 'Incident location',
  `reporting_officer_id` INT COMMENT 'Officer badge number',
  `officer_name` STRING COMMENT 'Officer name',
  `suspect_name` STRING COMMENT 'Suspect name if known',
  `victim_name` STRING COMMENT 'Victim name if applicable',
  `description` STRING COMMENT 'Incident description',
  `status` STRING COMMENT 'Open UnderReview Closed'
);

CREATE TABLE public_safety.vehicle_registrations (
  `registration_id` INT COMMENT 'Registration ID',
  `owner_first_name` STRING COMMENT 'Owner first name',
  `owner_last_name` STRING COMMENT 'Owner last name',
  `ssn_last_four` STRING COMMENT 'SSN last 4 digits',
  `address` STRING COMMENT 'Owner address',
  `vin` STRING COMMENT 'Vehicle VIN',
  `make` STRING COMMENT 'Vehicle manufacturer',
  `model` STRING COMMENT 'Vehicle model',
  `year` INT COMMENT 'Vehicle year',
  `registration_date` DATE COMMENT 'Registration date',
  `expiration_date` DATE COMMENT 'Expiry date',
  `plate_number` STRING COMMENT 'License plate'
);

-- Database: municipal_services
CREATE DATABASE IF NOT EXISTS municipal_services;
USE municipal_services;

CREATE TABLE municipal_services.service_requests (
  `request_id` INT COMMENT 'Service request ID',
  `citizen_id` INT COMMENT 'Requester citizen ID',
  `citizen_name` STRING COMMENT 'Requester name',
  `citizen_phone` STRING COMMENT 'Contact phone',
  `citizen_email` STRING COMMENT 'Contact email',
  `service_type` STRING COMMENT 'Type of service',
  `location` STRING COMMENT 'Service location',
  `description` STRING COMMENT 'Request description',
  `priority` STRING COMMENT 'Low Medium High',
  `status` STRING COMMENT 'Submitted Assigned Resolved'
);

CREATE TABLE municipal_services.business_licenses (
  `license_id` INT COMMENT 'License number',
  `business_name` STRING COMMENT 'Business name',
  `owner_name` STRING COMMENT 'Owner name',
  `owner_ssn` STRING COMMENT 'Owner SSN',
  `business_type` STRING COMMENT 'Type of business',
  `address` STRING COMMENT 'Business address',
  `license_type` STRING COMMENT 'General Health Alcohol',
  `issue_date` DATE COMMENT 'Issue date',
  `expiration_date` DATE COMMENT 'Expiry date',
  `is_active` BOOLEAN COMMENT 'Active license flag'
);

CREATE TABLE municipal_services.building_permits (
  `permit_id` STRING COMMENT 'Permit number',
  `applicant_name` STRING COMMENT 'Applicant name',
  `applicant_email` STRING COMMENT 'Applicant email',
  `applicant_phone` STRING COMMENT 'Phone number',
  `property_address` STRING COMMENT 'Property address',
  `permit_type` STRING COMMENT 'Build Renovate Demolish',
  `estimated_cost` DECIMAL(12,2) COMMENT 'Project cost',
  `application_date` DATE COMMENT 'Submission date',
  `approval_date` DATE COMMENT 'Approval date',
  `status` STRING COMMENT 'Pending Approved Denied'
);