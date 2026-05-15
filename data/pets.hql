-- =============================================================================
-- Domain: Pets
-- =============================================================================

-- Database: pet_owners
CREATE DATABASE IF NOT EXISTS pet_owners;
USE pet_owners;

CREATE TABLE pet_owners.owner_registration (
  `owner_id` INT COMMENT 'Owner ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone` STRING COMMENT 'Phone number',
  `address` STRING COMMENT 'Street address',
  `license_number` STRING COMMENT 'License number'
);

CREATE TABLE pet_owners.pet_records (
  `pet_id` INT COMMENT 'Pet ID',
  `owner_id` INT COMMENT 'Owner reference',
  `pet_name` STRING COMMENT 'Pet name',
  `species` STRING COMMENT 'Dog Cat Bird',
  `breed` STRING COMMENT 'Breed name',
  `date_of_birth` DATE COMMENT 'Birth date',
  `microchip_id` STRING COMMENT 'Microchip number',
  `spayed_neutered` BOOLEAN COMMENT 'Neutered flag',
  `vaccinations_current` BOOLEAN COMMENT 'Vaccinated flag'
);

-- Database: veterinary_clinic
CREATE DATABASE IF NOT EXISTS veterinary_clinic;
USE veterinary_clinic;

CREATE TABLE veterinary_clinic.appointment_schedule (
  `appointment_id` INT COMMENT 'Appointment ID',
  `pet_id` INT COMMENT 'Pet reference',
  `owner_name` STRING COMMENT 'Owner name',
  `owner_phone` STRING COMMENT 'Owner phone',
  `doctor_name` STRING COMMENT 'Veterinarian',
  `status` STRING COMMENT 'Scheduled Completed Cancelled'
);

CREATE TABLE veterinary_clinic.medical_history (
  `record_id` INT COMMENT 'Record ID',
  `pet_id` INT COMMENT 'Pet reference',
  `diagnosis` STRING COMMENT 'Diagnosis',
  `treatment` STRING COMMENT 'Treatment prescribed',
  `total_charge` DECIMAL(10,2) COMMENT 'Charge amount'
);