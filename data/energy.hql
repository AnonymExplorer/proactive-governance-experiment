-- =============================================================================
-- Domain: Energy
-- =============================================================================

-- Database: utility_accounts
CREATE DATABASE IF NOT EXISTS utility_accounts;
USE utility_accounts;

CREATE TABLE utility_accounts.customer_accounts (
  `account_id` INT COMMENT 'Account ID',
  `customer_name` STRING COMMENT 'Customer name',
  `service_address` STRING COMMENT 'Service location',
  `city` STRING COMMENT 'City',
  `account_type` STRING COMMENT 'Residential Commercial Industrial',
  `meter_number` STRING COMMENT 'Meter ID',
  `rate_tier` STRING COMMENT 'Rate classification',
  `balance_owed` DECIMAL(10,2) COMMENT 'Outstanding balance',
  `account_open_date` DATE COMMENT 'Account start date'
);

CREATE TABLE utility_accounts.consumption_records (
  `reading_id` INT COMMENT 'Reading ID',
  `account_id` INT COMMENT 'Account reference',
  `meter_read_date` DATE COMMENT 'Read date',
  `usage_kwh` DECIMAL(10,2) COMMENT 'Kilowatt hours used',
  `total_charge` DECIMAL(10,2) COMMENT 'Bill amount'
);

-- Database: infrastructure
CREATE DATABASE IF NOT EXISTS infrastructure;
USE infrastructure;

CREATE TABLE infrastructure.power_plants (
  `plant_id` INT COMMENT 'Plant ID',
  `plant_name` STRING COMMENT 'Plant name',
  `plant_type` STRING COMMENT 'Coal Gas Solar Wind Nuclear',
  `capacity_mw` DECIMAL(10,2) COMMENT 'Capacity in MW',
  `location` STRING COMMENT 'Location',
  `commission_date` DATE COMMENT 'Commission date',
  `is_active` BOOLEAN COMMENT 'Operating status'
);

CREATE TABLE infrastructure.transmission_lines (
  `line_id` INT COMMENT 'Line ID',
  `line_name` STRING COMMENT 'Line identifier',
  `voltage_kv` INT COMMENT 'Voltage class',
  `origin_substation` STRING COMMENT 'Start point',
  `destination_substation` STRING COMMENT 'End point',
  `length_km` DECIMAL(6,2) COMMENT 'Line length',
  `is_operational` BOOLEAN COMMENT 'Operational flag'
);

CREATE TABLE infrastructure.substation_monitoring (
  `substation_id` INT COMMENT 'Substation ID',
  `substation_name` STRING COMMENT 'Name',
  `location` STRING COMMENT 'Location',
  `load_percent` DECIMAL(5,2) COMMENT 'Current load',
  `is_online` BOOLEAN COMMENT 'Online status'
);