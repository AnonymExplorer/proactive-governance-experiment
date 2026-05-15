-- =============================================================================
-- Domain: Real Estate
-- =============================================================================

-- Database: property_listings
CREATE DATABASE IF NOT EXISTS property_listings;
USE property_listings;

CREATE TABLE property_listings.residential_listings (
  `listing_id` INT COMMENT 'Listing ID',
  `property_address` STRING COMMENT 'Street address',
  `city` STRING COMMENT 'City',
  `state` STRING COMMENT 'State',
  `listing_price` DECIMAL(12,2) COMMENT 'Asking price',
  `bedrooms` INT COMMENT 'Number of bedrooms',
  `bathrooms` DECIMAL(3,1) COMMENT 'Number of bathrooms',
  `square_feet` INT COMMENT 'Living area sqft',
  `year_built` INT COMMENT 'Year built',
  `property_type` STRING COMMENT 'Single Condo Townhouse',
  `listing_agent_id` INT COMMENT 'Agent ID',
  `mls_number` STRING COMMENT 'MLS listing number',
  `status` STRING COMMENT 'Active Pending Sold'
);

CREATE TABLE property_listings.commercial_listings (
  `listing_id` INT COMMENT 'Listing ID',
  `property_name` STRING COMMENT 'Property name',
  `address` STRING COMMENT 'Street address',
  `property_type` STRING COMMENT 'Office Retail Industrial',
  `square_feet` INT COMMENT 'Total area',
  `lease_rate` DECIMAL(10,2) COMMENT 'Monthly lease rate',
  `zoning_type` STRING COMMENT 'Zoning classification',
  `is_available` BOOLEAN COMMENT 'Availability flag'
);

-- Database: agent_directory
CREATE DATABASE IF NOT EXISTS agent_directory;
USE agent_directory;

CREATE TABLE agent_directory.agent_profiles (
  `agent_id` INT COMMENT 'Agent ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone` STRING COMMENT 'Phone number',
  `license_number` STRING COMMENT 'License number',
  `license_expiry` DATE COMMENT 'Expiration date',
  `specialization` STRING COMMENT 'Residential Commercial',
  `brokerage_name` STRING COMMENT 'Brokerage'
);

CREATE TABLE agent_directory.transaction_history (
  `transaction_id` INT COMMENT 'Transaction ID',
  `agent_id` INT COMMENT 'Agent reference',
  `property_address` STRING COMMENT 'Property address',
  `sale_price` DECIMAL(12,2) COMMENT 'Sale price',
  `commission_amount` DECIMAL(10,2) COMMENT 'Commission earned',
  `sale_date` DATE COMMENT 'Sale date'
);

-- Database: property_management
CREATE DATABASE IF NOT EXISTS property_management;
USE property_management;

CREATE TABLE property_management.tenant_records (
  `tenant_id` INT COMMENT 'Tenant ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone` STRING COMMENT 'Phone number',
  `unit_number` STRING COMMENT 'Unit assigned',
  `lease_start` DATE COMMENT 'Lease start date',
  `lease_end` DATE COMMENT 'Lease end date',
  `monthly_rent` DECIMAL(10,2) COMMENT 'Monthly rent',
  `balance_due` DECIMAL(10,2) COMMENT 'Outstanding balance'
);

CREATE TABLE property_management.maintenance_requests (
  `request_id` INT COMMENT 'Request ID',
  `unit_number` STRING COMMENT 'Unit reference',
  `tenant_name` STRING COMMENT 'Tenant name',
  `issue_type` STRING COMMENT 'Plumbing Electrical HVAC',
  `description` STRING COMMENT 'Issue description',
  `priority` STRING COMMENT 'Low Medium High',
  `status` STRING COMMENT 'Open Assigned Complete'
);