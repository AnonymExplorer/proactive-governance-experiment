-- =============================================================================
-- Domain: Pharmacy
-- =============================================================================

-- Database: prescription_management
CREATE DATABASE IF NOT EXISTS prescription_management;
USE prescription_management;

CREATE TABLE prescription_management.prescriptions (
  `rx_id` INT COMMENT 'Prescription ID',
  `patient_first_name` STRING COMMENT 'Patient first name',
  `patient_last_name` STRING COMMENT 'Patient last name',
  `date_of_birth` DATE COMMENT 'Patient DOB',
  `prescribing_physician` STRING COMMENT 'Doctor name',
  `medication_name` STRING COMMENT 'Drug name',
  `ndc_code` STRING COMMENT 'National drug code',
  `dosage` STRING COMMENT 'Dosage instructions',
  `quantity` INT COMMENT 'Quantity prescribed',
  `refills_remaining` INT COMMENT 'Refills left',
  `date_written` DATE COMMENT 'Prescription date',
  `is_controlled` BOOLEAN COMMENT 'Controlled substance flag'
);

CREATE TABLE prescription_management.patient_allergies (
  `allergy_id` INT COMMENT 'Allergy record ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `allergen` STRING COMMENT 'Allergen name'
);

-- Database: inventory_management
CREATE DATABASE IF NOT EXISTS inventory_management;
USE inventory_management;

CREATE TABLE inventory_management.medication_inventory (
  `drug_id` INT COMMENT 'Drug ID',
  `drug_name` STRING COMMENT 'Brand name',
  `ndc_code` STRING COMMENT 'National drug code',
  `strength` STRING COMMENT 'Dosage strength',
  `form` STRING COMMENT 'Tablet Capsule Liquid',
  `quantity_on_hand` INT COMMENT 'Stock count',
  `is_controlled` BOOLEAN COMMENT 'Schedule drug flag'
);