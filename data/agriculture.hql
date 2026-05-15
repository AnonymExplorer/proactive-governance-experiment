-- =============================================================================
-- Domain: Agriculture
-- =============================================================================

-- Database: farm_operations
CREATE DATABASE IF NOT EXISTS farm_operations;
USE farm_operations;

CREATE TABLE farm_operations.field_inventory (
  `field_id` INT COMMENT 'Field ID',
  `field_name` STRING COMMENT 'Field name',
  `acres` DECIMAL(8,2) COMMENT 'Size in acres',
  `soil_type` STRING COMMENT 'Soil classification',
  `irrigation_type` STRING COMMENT 'Drip Sprinkler Flood',
  `crop_current` STRING COMMENT 'Current crop',
  `planting_date` DATE COMMENT 'Plant date',
  `expected_harvest` DATE COMMENT 'Harvest date',
  `yield_estimate_bushels` INT COMMENT 'Estimated yield',
  `is_organic` BOOLEAN COMMENT 'Organic certification'
);

CREATE TABLE farm_operations.harvest_records (
  `harvest_id` INT COMMENT 'Harvest record ID',
  `field_id` INT COMMENT 'Field reference',
  `crop_type` STRING COMMENT 'Crop harvested',
  `harvest_date` DATE COMMENT 'Harvest date',
  `quantity_bushels` INT COMMENT 'Amount harvested',
  `moisture_percent` DECIMAL(5,2) COMMENT 'Moisture content',
  `quality_grade` STRING COMMENT 'A B C',
  `buyer_name` STRING COMMENT 'Purchaser',
  `sale_price_per_bushel` DECIMAL(6,2) COMMENT 'Price received',
  `total_revenue` DECIMAL(10,2) COMMENT 'Total sale'
);

-- Database: livestock_management
CREATE DATABASE IF NOT EXISTS livestock_management;
USE livestock_management;

CREATE TABLE livestock_management.animal_herd (
  `animal_id` INT COMMENT 'Animal tag ID',
  `species` STRING COMMENT 'Cattle Pig Sheep Goat',
  `breed` STRING COMMENT 'Breed name',
  `birth_date` DATE COMMENT 'Date of birth',
  `gender` STRING COMMENT 'Male Female',
  `current_pasture` STRING COMMENT 'Pasture location',
  `weight_lbs` INT COMMENT 'Current weight',
  `health_status` STRING COMMENT 'Healthy Sick',
  `vaccinations_current` BOOLEAN COMMENT 'Up to date flag'
);

CREATE TABLE livestock_management.feeding_schedules (
  `schedule_id` INT COMMENT 'Schedule ID',
  `animal_id` INT COMMENT 'Animal reference',
  `feed_type` STRING COMMENT 'Grain Hay Silage',
  `quantity_lbs` DECIMAL(8,2) COMMENT 'Amount fed',
  `feeding_time` TIMESTAMP COMMENT 'Feeding time',
  `feeding_method` STRING COMMENT 'Manual Automated',
  `cost_per_feeding` DECIMAL(8,2) COMMENT 'Cost'
);

-- Database: agricultural_inventory
CREATE DATABASE IF NOT EXISTS agricultural_inventory;
USE agricultural_inventory;

CREATE TABLE agricultural_inventory.equipment_registry (
  `equipment_id` INT COMMENT 'Equipment ID',
  `equipment_name` STRING COMMENT 'Name',
  `equipment_type` STRING COMMENT 'Tractor Harvester Sprayer',
  `manufacturer` STRING COMMENT 'Brand',
  `model_number` STRING COMMENT 'Model',
  `year_purchased` INT COMMENT 'Purchase year',
  `purchase_price` DECIMAL(10,2) COMMENT 'Cost',
  `current_value` DECIMAL(10,2) COMMENT 'Present value',
  `hours_used` INT COMMENT 'Hours operated',
  `is_functional` BOOLEAN COMMENT 'Working flag'
);

CREATE TABLE agricultural_inventory.chemical_storage (
  `chemical_id` INT COMMENT 'Chemical ID',
  `chemical_name` STRING COMMENT 'Product name',
  `chemical_type` STRING COMMENT 'Fertilizer Pesticide Herbicide',
  `quantity_gallons` DECIMAL(10,2) COMMENT 'Amount stored',
  `storage_location` STRING COMMENT 'Shed Tank',
  `purchase_date` DATE COMMENT 'Purchase date',
  `expiration_date` DATE COMMENT 'Expiry date',
  `requires_special_handling` BOOLEAN COMMENT 'Hazmat flag'
);