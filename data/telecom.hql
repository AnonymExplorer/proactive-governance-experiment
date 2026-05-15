-- =============================================================================
-- Domain: Telecom
-- =============================================================================

-- Database: customer_accounts
CREATE DATABASE IF NOT EXISTS customer_accounts;
USE customer_accounts;

CREATE TABLE customer_accounts.subscriber_profiles (
  `subscriber_id` INT COMMENT 'Subscriber ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone_number` STRING COMMENT 'Phone number',
  `date_of_birth` DATE COMMENT 'Birth date',
  `service_address` STRING COMMENT 'Service address',
  `plan_name` STRING COMMENT 'Service plan name',
  `monthly_rate` DECIMAL(8,2) COMMENT 'Monthly charge',
  `is_active` BOOLEAN COMMENT 'Active flag'
);

CREATE TABLE customer_accounts.billing_history (
  `invoice_id` INT COMMENT 'Invoice ID',
  `subscriber_id` INT COMMENT 'Subscriber reference',
  `billing_period` STRING COMMENT 'Month Year',
  `total_amount` DECIMAL(10,2) COMMENT 'Invoice total',
  `amount_paid` DECIMAL(10,2) COMMENT 'Payment amount',
  `status` STRING COMMENT 'Paid Due Overdue'
);

-- Database: network_monitoring
CREATE DATABASE IF NOT EXISTS network_monitoring;
USE network_monitoring;

CREATE TABLE network_monitoring.tower_sites (
  `site_id` INT COMMENT 'Tower site ID',
  `site_name` STRING COMMENT 'Site name',
  `latitude` DECIMAL(9,6) COMMENT 'Latitude',
  `longitude` DECIMAL(9,6) COMMENT 'Longitude',
  `tower_height_ft` INT COMMENT 'Tower height',
  `is_active` BOOLEAN COMMENT 'Active status'
);

CREATE TABLE network_monitoring.signal_readings (
  `reading_id` INT COMMENT 'Reading ID',
  `site_id` INT COMMENT 'Tower site reference',
  `signal_strength_dbm` INT COMMENT 'Signal strength',
  `connected_users` INT COMMENT 'Active users',
  `latency_ms` INT COMMENT 'Network latency'
);