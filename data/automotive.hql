-- =============================================================================
-- Domain: Automotive
-- =============================================================================

-- Database: vehicle_sales
CREATE DATABASE IF NOT EXISTS vehicle_sales;
USE vehicle_sales;

CREATE TABLE vehicle_sales.dealer_inventory (
  `vehicle_id` INT COMMENT 'Vehicle ID',
  `vin` STRING COMMENT 'Vehicle VIN',
  `make` STRING COMMENT 'Manufacturer',
  `model` STRING COMMENT 'Model name',
  `year` INT COMMENT 'Model year',
  `trim_level` STRING COMMENT 'Trim package',
  `color` STRING COMMENT 'Exterior color',
  `mileage` INT COMMENT 'Odometer reading',
  `msrp` DECIMAL(10,2) COMMENT 'Manufacturer price',
  `selling_price` DECIMAL(10,2) COMMENT 'Dealer price',
  `condition` STRING COMMENT 'New Used Certified',
  `is_sold` BOOLEAN COMMENT 'Sold flag',
  `dealership_id` INT COMMENT 'Dealer ID'
);

CREATE TABLE vehicle_sales.customer_leads (
  `lead_id` INT COMMENT 'Lead ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone` STRING COMMENT 'Phone number',
  `vehicle_interest` STRING COMMENT 'Vehicle of interest',
  `trade_in_vin` STRING COMMENT 'Trade-in VIN',
  `preferred_contact_method` STRING COMMENT 'Email Phone Text',
  `lead_source` STRING COMMENT 'Website WalkIn Ad',
  `lead_date` DATE COMMENT 'Lead received date',
  `salesperson_id` INT COMMENT 'Assigned salesperson'
);

-- Database: service_department
CREATE DATABASE IF NOT EXISTS service_department;
USE service_department;

CREATE TABLE service_department.service_tickets (
  `ticket_id` INT COMMENT 'Service ticket ID',
  `customer_name` STRING COMMENT 'Customer name',
  `phone` STRING COMMENT 'Contact phone',
  `vehicle_vin` STRING COMMENT 'Vehicle VIN',
  `mileage` INT COMMENT 'Current mileage',
  `service_type` STRING COMMENT 'Oil Tire Brakes Engine',
  `description` STRING COMMENT 'Issue description',
  `estimated_cost` DECIMAL(10,2) COMMENT 'Estimate',
  `actual_cost` DECIMAL(10,2) COMMENT 'Final cost',
  `technician_id` INT COMMENT 'Technician ID',
  `service_date` DATE COMMENT 'Service date',
  `warranty_work` BOOLEAN COMMENT 'Warranty flag'
);

CREATE TABLE service_department.parts_inventory (
  `part_id` INT COMMENT 'Part number',
  `part_name` STRING COMMENT 'Part description',
  `part_number_oem` STRING COMMENT 'OEM part number',
  `vehicle_model_fit` STRING COMMENT 'Compatible models',
  `cost` DECIMAL(8,2) COMMENT 'Part cost',
  `list_price` DECIMAL(8,2) COMMENT 'Retail price',
  `quantity_on_hand` INT COMMENT 'Stock count',
  `reorder_point` INT COMMENT 'Reorder level',
  `supplier_name` STRING COMMENT 'Supplier'
);