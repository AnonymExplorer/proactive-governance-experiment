-- =============================================================================
-- Domain: Astronomy
-- =============================================================================

-- Database: celestial_catalog
CREATE DATABASE IF NOT EXISTS celestial_catalog;
USE celestial_catalog;

CREATE TABLE celestial_catalog.star_systems (
  `system_id` INT COMMENT 'System ID',
  `system_name` STRING COMMENT 'System name',
  `galaxy` STRING COMMENT 'Galaxy name',
  `distance_light_years` DECIMAL(12,2) COMMENT 'Distance from Earth',
  `number_of_planets` INT COMMENT 'Planet count',
  `primary_star_type` STRING COMMENT 'Star classification',
  `right_ascension` DECIMAL(10,6) COMMENT 'RA coordinate',
  `declination` DECIMAL(10,6) COMMENT 'Dec coordinate',
  `discovered_by` STRING COMMENT 'Discovered by',
  `discovery_year` INT COMMENT 'Year discovered'
);

CREATE TABLE celestial_catalog.exoplanets (
  `planet_id` INT COMMENT 'Planet ID',
  `planet_name` STRING COMMENT 'Planet name',
  `host_star` STRING COMMENT 'Host star name',
  `discovery_method` STRING COMMENT 'Transit RadialVelocity',
  `discovery_year` INT COMMENT 'Year discovered',
  `orbital_period_days` DECIMAL(10,2) COMMENT 'Year length',
  `planet_mass_earth` DECIMAL(8,2) COMMENT 'Mass in Earth units',
  `planet_radius_earth` DECIMAL(6,2) COMMENT 'Radius',
  `equilibrium_temp_k` INT COMMENT 'Temperature',
  `is_habitable` BOOLEAN COMMENT 'Habitable zone flag'
);

CREATE TABLE celestial_catalog.moon_catalog (
  `moon_id` INT COMMENT 'Moon ID',
  `moon_name` STRING COMMENT 'Moon name',
  `planet_id` INT COMMENT 'Host planet ID',
  `diameter_km` INT COMMENT 'Diameter',
  `orbital_period_hours` DECIMAL(10,2) COMMENT 'Orbit time',
  `has_atmosphere` BOOLEAN COMMENT 'Atmosphere flag',
  `surface_temp_celsius` INT COMMENT 'Surface temperature'
);

-- Database: observation_logs
CREATE DATABASE IF NOT EXISTS observation_logs;
USE observation_logs;

CREATE TABLE observation_logs.telescope_sessions (
  `session_id` INT COMMENT 'Session ID',
  `telescope_name` STRING COMMENT 'Telescope used',
  `location` STRING COMMENT 'Observatory location',
  `observation_date` DATE COMMENT 'Date',
  `start_time` TIMESTAMP COMMENT 'Start',
  `end_time` TIMESTAMP COMMENT 'End',
  `target_object` STRING COMMENT 'Object observed',
  `observer_name` STRING COMMENT 'Observer',
  `weather_conditions` STRING COMMENT 'Sky condition'
);

CREATE TABLE observation_logs.image_archive (
  `image_id` INT COMMENT 'Image ID',
  `session_id` INT COMMENT 'Session reference',
  `target_name` STRING COMMENT 'Target object',
  `filter_used` STRING COMMENT 'Light filter',
  `exposure_seconds` INT COMMENT 'Exposure time',
  `file_path` STRING COMMENT 'File location',
  `file_size_mb` INT COMMENT 'File size',
  `is_calibrated` BOOLEAN COMMENT 'Calibrated flag'
);