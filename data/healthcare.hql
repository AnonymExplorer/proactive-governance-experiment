-- =============================================================================
-- Domain: Healthcare
-- =============================================================================

-- Database: patient_records
CREATE DATABASE IF NOT EXISTS patient_records;
USE patient_records;

CREATE TABLE patient_records.patient_master (
  `patient_id` INT COMMENT 'Unique identifier for the patient',
  `first_name` STRING COMMENT 'Patient first name',
  `last_name` STRING COMMENT 'Patient last name',
  `date_of_birth` DATE COMMENT 'Patient date of birth',
  `social_security_number` STRING COMMENT 'Patient SSN for insurance',
  `home_address` STRING COMMENT 'Patient residential address',
  `phone_number` STRING COMMENT 'Patient contact phone',
  `emergency_contact_name` STRING COMMENT 'Emergency contact full name',
  `emergency_contact_phone` STRING COMMENT 'Emergency contact phone number',
  `primary_insurance_id` STRING COMMENT 'Primary insurance member ID',
  `blood_type` STRING COMMENT 'Patient blood type',
  `allergies` STRING COMMENT 'Known allergies list',
  `primary_physician_id` INT COMMENT 'ID of primary care physician'
);

CREATE TABLE patient_records.medical_history (
  `record_id` INT COMMENT 'Unique medical record ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `diagnosis_code` STRING COMMENT 'ICD-10 diagnosis code',
  `diagnosis_description` STRING COMMENT 'Description of diagnosis',
  `date_diagnosed` DATE COMMENT 'Date of diagnosis',
  `treating_physician_id` INT COMMENT 'ID of treating physician',
  `treatment_plan` STRING COMMENT 'Prescribed treatment plan',
  `prescribed_medications` STRING COMMENT 'List of prescribed meds',
  `lab_results_summary` STRING COMMENT 'Summary of lab results',
  `follow_up_date` DATE COMMENT 'Scheduled follow up',
  `hospital_name` STRING COMMENT 'Name of hospital',
  `notes` STRING COMMENT 'Additional clinical notes'
);

CREATE TABLE patient_records.billing_records (
  `invoice_id` STRING COMMENT 'Unique billing invoice ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `service_date` DATE COMMENT 'Date of service',
  `procedure_code` STRING COMMENT 'CPT procedure code',
  `procedure_description` STRING COMMENT 'Description of procedure',
  `billed_amount` DECIMAL(10,2) COMMENT 'Amount billed',
  `insurance_coverage` DECIMAL(10,2) COMMENT 'Insurance payment',
  `patient_responsibility` DECIMAL(10,2) COMMENT 'Amount owed by patient',
  `payment_status` STRING COMMENT 'Payment status'
);

-- Database: medical_services
CREATE DATABASE IF NOT EXISTS medical_services;
USE medical_services;

CREATE TABLE medical_services.appointment_schedule (
  `appointment_id` INT COMMENT 'Unique appointment ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `physician_id` INT COMMENT 'ID of assigned physician',
  `appointment_date` TIMESTAMP COMMENT 'Scheduled appointment time',
  `department` STRING COMMENT 'Medical department',
  `room_number` STRING COMMENT 'Exam room number',
  `appointment_type` STRING COMMENT 'Type of visit',
  `status` STRING COMMENT 'Appointment status',
  `check_in_time` TIMESTAMP COMMENT 'Patient check in time',
  `notes` STRING COMMENT 'Pre-appointment notes'
);

CREATE TABLE medical_services.prescription_records (
  `prescription_id` INT COMMENT 'Unique prescription ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `prescribing_physician_id` INT COMMENT 'ID of prescribing doctor',
  `medication_name` STRING COMMENT 'Name of medication',
  `dosage` STRING COMMENT 'Dosage instructions',
  `frequency` STRING COMMENT 'Frequency of dose',
  `quantity` INT COMMENT 'Quantity prescribed',
  `refills_remaining` INT COMMENT 'Number of refills left',
  `pharmacy_id` INT COMMENT 'Dispensing pharmacy ID',
  `date_prescribed` DATE COMMENT 'Date prescription was written',
  `expiration_date` DATE COMMENT 'Prescription expiration'
);

CREATE TABLE medical_services.lab_test_results (
  `test_id` INT COMMENT 'Unique lab test ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `test_type` STRING COMMENT 'Type of lab test',
  `test_code` STRING COMMENT 'Standard test code',
  `result_value` STRING COMMENT 'Test result value',
  `reference_range` STRING COMMENT 'Normal reference range',
  `unit` STRING COMMENT 'Unit of measurement',
  `is_abnormal` BOOLEAN COMMENT 'Flag for abnormal results',
  `ordered_by` INT COMMENT 'Physician who ordered test',
  `collected_date` TIMESTAMP COMMENT 'Sample collection time',
  `results_reported_date` TIMESTAMP COMMENT 'When results were reported'
);

-- Database: insurance_claims
CREATE DATABASE IF NOT EXISTS insurance_claims;
USE insurance_claims;

CREATE TABLE insurance_claims.claims_submissions (
  `claim_id` STRING COMMENT 'Unique claim ID',
  `patient_id` INT COMMENT 'Reference to patient',
  `provider_id` INT COMMENT 'Healthcare provider ID',
  `submission_date` DATE COMMENT 'Date claim submitted',
  `service_date` DATE COMMENT 'Date of service',
  `diagnosis_codes` STRING COMMENT 'ICD-10 codes',
  `procedure_codes` STRING COMMENT 'CPT codes',
  `total_charge` DECIMAL(10,2) COMMENT 'Total charge amount',
  `allowed_amount` DECIMAL(10,2) COMMENT 'Insurance allowed amount',
  `paid_amount` DECIMAL(10,2) COMMENT 'Amount paid by insurance',
  `patient_copay` DECIMAL(10,2) COMMENT 'Patient copay amount',
  `denial_reason` STRING COMMENT 'Reason for denial if applicable',
  `status` STRING COMMENT 'Claim status'
);

CREATE TABLE insurance_claims.policy_holders (
  `policy_id` STRING COMMENT 'Insurance policy number',
  `holder_first_name` STRING COMMENT 'Policy holder first name',
  `holder_last_name` STRING COMMENT 'Policy holder last name',
  `holder_dob` DATE COMMENT 'Policy holder date of birth',
  `holder_ssn` STRING COMMENT 'Policy holder SSN',
  `group_number` STRING COMMENT 'Employer group number',
  `plan_type` STRING COMMENT 'Type of insurance plan',
  `effective_date` DATE COMMENT 'Policy start date',
  `termination_date` DATE COMMENT 'Policy end date',
  `premium_amount` DECIMAL(10,2) COMMENT 'Monthly premium',
  `deductible_remaining` DECIMAL(10,2) COMMENT 'Remaining deductible',
  `status` STRING COMMENT 'Policy status'
);

-- Database: hospital_operations
CREATE DATABASE IF NOT EXISTS hospital_operations;
USE hospital_operations;

CREATE TABLE hospital_operations.staff_schedule (
  `shift_id` INT COMMENT 'Unique shift ID',
  `employee_id` INT COMMENT 'Staff member ID',
  `employee_name` STRING COMMENT 'Staff member name',
  `department` STRING COMMENT 'Department name',
  `shift_start` TIMESTAMP COMMENT 'Shift start time',
  `shift_end` TIMESTAMP COMMENT 'Shift end time',
  `role` STRING COMMENT 'Job role',
  `is_supervisor` BOOLEAN COMMENT 'Supervisor flag'
);

CREATE TABLE hospital_operations.equipment_inventory (
  `equipment_id` STRING COMMENT 'Unique equipment ID',
  `equipment_name` STRING COMMENT 'Name of equipment',
  `serial_number` STRING COMMENT 'Equipment serial number',
  `purchase_date` DATE COMMENT 'Purchase date',
  `location` STRING COMMENT 'Current location',
  `status` STRING COMMENT 'Operational status',
  `maintenance_due_date` DATE COMMENT 'Next maintenance date'
);

CREATE TABLE hospital_operations.room_availability (
  `room_id` STRING COMMENT 'Room identifier',
  `room_type` STRING COMMENT 'Type of room',
  `floor` INT COMMENT 'Floor number',
  `building` STRING COMMENT 'Building name',
  `is_occupied` BOOLEAN COMMENT 'Occupancy status',
  `current_patient_id` INT COMMENT 'Current patient if occupied'
);