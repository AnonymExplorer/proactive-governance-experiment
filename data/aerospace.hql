-- =============================================================================
-- Domain: Aerospace
-- =============================================================================

-- Database: aircraft_missions
CREATE DATABASE IF NOT EXISTS aircraft_missions;
USE aircraft_missions;

CREATE TABLE aircraft_missions.spacecraft_registry (
  `craft_id` INT COMMENT 'Spacecraft ID',
  `craft_name` STRING COMMENT 'Spacecraft name',
  `craft_type` STRING COMMENT 'Satellite Probe Station',
  `launch_date` DATE COMMENT 'Launch date',
  `operator_name` STRING COMMENT 'Operating agency',
  `orbit_type` STRING COMMENT 'LEO GEO MEO',
  `altitude_km` DECIMAL(10,2) COMMENT 'Orbit altitude',
  `expected_lifetime_years` INT COMMENT 'Design life',
  `status` STRING COMMENT 'Active Decommissioned',
  `mission_objectives` STRING COMMENT 'Mission goals'
);

CREATE TABLE aircraft_missions.launch_operations (
  `launch_id` INT COMMENT 'Launch ID',
  `launch_date` TIMESTAMP COMMENT 'Launch datetime',
  `launch_site` STRING COMMENT 'Launch facility',
  `rocket_type` STRING COMMENT 'Rocket model',
  `payload_name` STRING COMMENT 'Payload spacecraft',
  `mission_success` BOOLEAN COMMENT 'Success flag',
  `apogee_km` DECIMAL(12,2) COMMENT 'Max altitude',
  `customer_name` STRING COMMENT 'Customer',
  `contract_value` DECIMAL(15,2) COMMENT 'Contract amount'
);

-- Database: aviation_fleet
CREATE DATABASE IF NOT EXISTS aviation_fleet;
USE aviation_fleet;

CREATE TABLE aviation_fleet.airplane_inventory (
  `airplane_id` INT COMMENT 'Airplane tail number',
  `registration` STRING COMMENT 'Registration mark',
  `model_name` STRING COMMENT 'Aircraft model',
  `manufacturer` STRING COMMENT 'Builder',
  `year_built` INT COMMENT 'Year manufactured',
  `total_hours` INT COMMENT 'Total flight hours',
  `cycles` INT COMMENT 'Flight cycles',
  `last_inspection` DATE COMMENT 'Last inspection date',
  `next_inspection_due` DATE COMMENT 'Next inspection',
  `configuration` STRING COMMENT 'Seating config',
  `operator` STRING COMMENT 'Airline operator'
);

CREATE TABLE aviation_fleet.flight_plans (
  `flight_id` INT COMMENT 'Flight number',
  `airplane_id` STRING COMMENT 'Aircraft registration',
  `origin_airport` STRING COMMENT 'Departure airport',
  `destination_airport` STRING COMMENT 'Arrival airport',
  `scheduled_departure` TIMESTAMP COMMENT 'Scheduled departure',
  `scheduled_arrival` TIMESTAMP COMMENT 'Scheduled arrival',
  `pilot_name` STRING COMMENT 'Pilot in command',
  `copilot_name` STRING COMMENT 'First officer',
  `fuel_needed_lbs` INT COMMENT 'Fuel requirement'
);

CREATE TABLE aviation_fleet.pilot_certifications (
  `cert_id` INT COMMENT 'Certification ID',
  `pilot_name` STRING COMMENT 'Pilot name',
  `license_number` STRING COMMENT 'License number',
  `license_type` STRING COMMENT 'ATP Commercial Student',
  `ratings` STRING COMMENT 'Type ratings',
  `medical_class` STRING COMMENT 'Medical certificate class',
  `medical_expiry` DATE COMMENT 'Medical expiration',
  `total_flight_hours` INT COMMENT 'Flight hours',
  `is_active` BOOLEAN COMMENT 'Current status'
);