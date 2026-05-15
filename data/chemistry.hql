-- =============================================================================
-- Domain: Chemistry
-- =============================================================================

-- Database: element_properties
CREATE DATABASE IF NOT EXISTS element_properties;
USE element_properties;

CREATE TABLE element_properties.periodic_table (
  `element_id` INT COMMENT 'Element atomic number',
  `element_name` STRING COMMENT 'Element name',
  `symbol` STRING COMMENT 'Chemical symbol',
  `atomic_mass` DECIMAL(7,3) COMMENT 'Atomic mass',
  `category` STRING COMMENT 'Metal Nonmetal Noble',
  `group_number` INT COMMENT 'Periodic group',
  `period` INT COMMENT 'Period number',
  `melting_point_celsius` INT COMMENT 'Melting point'
);

CREATE TABLE element_properties.compound_database (
  `compound_id` INT COMMENT 'Compound ID',
  `compound_name` STRING COMMENT 'Name',
  `formula` STRING COMMENT 'Chemical formula',
  `molecular_weight` DECIMAL(8,3) COMMENT 'Molecular weight',
  `state_at_room_temp` STRING COMMENT 'Solid Liquid Gas',
  `hazard_class` STRING COMMENT 'Flammable Toxic Corrosive'
);

-- Database: laboratory_operations
CREATE DATABASE IF NOT EXISTS laboratory_operations;
USE laboratory_operations;

CREATE TABLE laboratory_operations.chemical_inventory (
  `chemical_name` STRING COMMENT 'Chemical name',
  `cas_number` STRING COMMENT 'CAS registry number',
  `quantity_grams` DECIMAL(10,2) COMMENT 'Amount in grams',
  `purity_percent` DECIMAL(5,2) COMMENT 'Purity level',
  `storage_location` STRING COMMENT 'Shelf location',
  `expiration_date` DATE COMMENT 'Expiration date'
);