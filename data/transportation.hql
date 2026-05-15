-- =============================================================================
-- Domain: Transportation
-- =============================================================================

-- Database: fleet_management
CREATE DATABASE IF NOT EXISTS fleet_management;
USE fleet_management;

CREATE TABLE fleet_management.vehicle_inventory (
  `vehicle_id` INT COMMENT 'Vehicle ID',
  `vin_number` STRING COMMENT 'Vehicle VIN',
  `make` STRING COMMENT 'Manufacturer',
  `model` STRING COMMENT 'Model name',
  `year` INT COMMENT 'Model year',
  `vehicle_type` STRING COMMENT 'Sedan Truck Van',
  `purchase_date` DATE COMMENT 'Purchase date',
  `mileage` INT COMMENT 'Current mileage',
  `assigned_driver_id` INT COMMENT 'Assigned driver',
  `status` STRING COMMENT 'Active Maintenance Retired'
);

CREATE TABLE fleet_management.driver_records (
  `driver_id` INT COMMENT 'Driver ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `license_number` STRING COMMENT 'License plate',
  `license_class` STRING COMMENT 'License class',
  `license_expiry` DATE COMMENT 'Expiration date',
  `phone_number` STRING COMMENT 'Contact phone',
  `hire_date` DATE COMMENT 'Hire date',
  `accident_count` INT COMMENT 'Accidents on record'
);

-- Database: public_transit
CREATE DATABASE IF NOT EXISTS public_transit;
USE public_transit;

CREATE TABLE public_transit.transit_routes (
  `route_id` STRING COMMENT 'Route identifier',
  `route_name` STRING COMMENT 'Route name',
  `mode` STRING COMMENT 'Bus Train Tram',
  `operator` STRING COMMENT 'Transit agency',
  `start_stop` STRING COMMENT 'First stop',
  `end_stop` STRING COMMENT 'Last stop',
  `stops_count` INT COMMENT 'Number of stops'
);

CREATE TABLE public_transit.ridership_data (
  `record_id` INT COMMENT 'Record ID',
  `route_id` STRING COMMENT 'Route reference',
  `date` DATE COMMENT 'Date',
  `boarding_count` INT COMMENT 'Boardings',
  `alighting_count` INT COMMENT 'Alightings'
);