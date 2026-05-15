-- =============================================================================
-- Domain: Insurance
-- =============================================================================

-- Database: life_insurance
CREATE DATABASE IF NOT EXISTS life_insurance;
USE life_insurance;

CREATE TABLE life_insurance.policy_contracts (
  `policy_number` STRING COMMENT 'Unique policy number',
  `insured_first_name` STRING COMMENT 'Insured person first name',
  `insured_last_name` STRING COMMENT 'Insured person last name',
  `insured_dob` DATE COMMENT 'Date of birth',
  `beneficiary_name` STRING COMMENT 'Primary beneficiary name',
  `relationship` STRING COMMENT 'Relationship to insured',
  `policy_type` STRING COMMENT 'Term Whole Life Universal',
  `coverage_amount` DECIMAL(15,2) COMMENT 'Face value amount',
  `annual_premium` DECIMAL(10,2) COMMENT 'Annual premium amount',
  `issue_date` DATE COMMENT 'Policy issue date',
  `expiration_date` DATE COMMENT 'Policy expiration date',
  `agent_id` INT COMMENT 'Issuing agent ID',
  `agent_name` STRING COMMENT 'Agent full name',
  `status` STRING COMMENT 'Active Lapsed Surrendered'
);

CREATE TABLE life_insurance.claims_history (
  `claim_id` STRING COMMENT 'Unique claim reference',
  `policy_number` STRING COMMENT 'Associated policy',
  `claimant_name` STRING COMMENT 'Name of claimant',
  `claim_type` STRING COMMENT 'Death Accidental Benefit',
  `incident_date` DATE COMMENT 'Date of incident',
  `claim_filed_date` DATE COMMENT 'Filing date',
  `claim_amount` DECIMAL(12,2) COMMENT 'Amount claimed',
  `approved_amount` DECIMAL(12,2) COMMENT 'Amount approved',
  `investigator_id` INT COMMENT 'Assigned investigator',
  `decision_date` DATE COMMENT 'Decision date',
  `status` STRING COMMENT 'Pending Approved Denied'
);

-- Database: auto_insurance
CREATE DATABASE IF NOT EXISTS auto_insurance;
USE auto_insurance;

CREATE TABLE auto_insurance.vehicle_policies (
  `policy_id` INT COMMENT 'Policy ID',
  `customer_id` INT COMMENT 'Customer ID',
  `customer_name` STRING COMMENT 'Policyholder name',
  `customer_address` STRING COMMENT 'Customer address',
  `customer_phone` STRING COMMENT 'Customer phone',
  `vin_number` STRING COMMENT 'Vehicle identification number',
  `make` STRING COMMENT 'Vehicle manufacturer',
  `model` STRING COMMENT 'Vehicle model',
  `year` INT COMMENT 'Vehicle year',
  `coverage_type` STRING COMMENT 'Liability Collision Comprehensive',
  `premium_amount` DECIMAL(10,2) COMMENT 'Premium payment',
  `deductible` DECIMAL(8,2) COMMENT 'Policy deductible',
  `effective_date` DATE COMMENT 'Policy start date',
  `expiration_date` DATE COMMENT 'Policy end date',
  `status` STRING COMMENT 'Active Cancelled Expired'
);

CREATE TABLE auto_insurance.accident_reports (
  `report_id` STRING COMMENT 'Accident report number',
  `policy_id` INT COMMENT 'Associated policy',
  `accident_date` TIMESTAMP COMMENT 'Date and time of accident',
  `location` STRING COMMENT 'Accident location',
  `other_party_name` STRING COMMENT 'Other driver name',
  `other_party_insurance` STRING COMMENT 'Other party insurance',
  `police_report_number` STRING COMMENT 'Police report ID',
  `damage_estimate` DECIMAL(10,2) COMMENT 'Estimated damage',
  `injury_description` STRING COMMENT 'Description of injuries',
  `claim_filed` BOOLEAN COMMENT 'Claim filed flag',
  `status` STRING COMMENT 'Investigation status'
);

-- Database: property_insurance
CREATE DATABASE IF NOT EXISTS property_insurance;
USE property_insurance;

CREATE TABLE property_insurance.home_policies (
  `policy_id` STRING COMMENT 'Home policy number',
  `owner_name` STRING COMMENT 'Homeowner name',
  `owner_ssn` STRING COMMENT 'Owner SSN',
  `property_address` STRING COMMENT 'Insured property address',
  `property_value` DECIMAL(15,2) COMMENT 'Property assessed value',
  `construction_type` STRING COMMENT 'Wood Brick Concrete',
  `year_built` INT COMMENT 'Year property built',
  `coverage_limit` DECIMAL(15,2) COMMENT 'Coverage limit',
  `annual_premium` DECIMAL(10,2) COMMENT 'Annual premium',
  `deductible` DECIMAL(8,2) COMMENT 'Policy deductible',
  `policy_start` DATE COMMENT 'Policy start date',
  `policy_end` DATE COMMENT 'Policy end date',
  `home_features` STRING COMMENT 'Pool Fireplace Security'
);