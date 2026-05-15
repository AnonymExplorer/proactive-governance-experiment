-- =============================================================================
-- Domain: Manufacturing
-- =============================================================================

-- Database: production_floor
CREATE DATABASE IF NOT EXISTS production_floor;
USE production_floor;

CREATE TABLE production_floor.assembly_lines (
  `line_id` INT COMMENT 'Line ID',
  `line_name` STRING COMMENT 'Line identifier',
  `product_type` STRING COMMENT 'Product being made',
  `location` STRING COMMENT 'Building Zone',
  `shift_schedule` STRING COMMENT 'Shift pattern',
  `hourly_capacity` INT COMMENT 'Units per hour',
  `status` STRING COMMENT 'Running Idle Maintenance',
  `last_maintenance` DATE COMMENT 'Maintenance date'
);

CREATE TABLE production_floor.employee_shifts (
  `shift_id` INT COMMENT 'Shift ID',
  `employee_id` INT COMMENT 'Employee ID',
  `employee_name` STRING COMMENT 'Employee name',
  `line_id` INT COMMENT 'Assigned line',
  `shift_date` DATE COMMENT 'Work date',
  `shift_start` TIMESTAMP COMMENT 'Clock in',
  `shift_end` TIMESTAMP COMMENT 'Clock out',
  `position` STRING COMMENT 'Operator Supervisor',
  `is_supervisor` BOOLEAN COMMENT 'Supervisor flag'
);

-- Database: quality_control
CREATE DATABASE IF NOT EXISTS quality_control;
USE quality_control;

CREATE TABLE quality_control.inspection_records (
  `inspection_id` INT COMMENT 'Inspection ID',
  `batch_number` STRING COMMENT 'Batch ID',
  `product_id` INT COMMENT 'Product reference',
  `inspection_date` TIMESTAMP COMMENT 'Inspection time',
  `quantity_inspected` INT COMMENT 'Qty checked',
  `quantity_passed` INT COMMENT 'Passed count',
  `quantity_failed` INT COMMENT 'Failed count',
  `defect_types` STRING COMMENT 'Defect descriptions',
  `inspector_name` STRING COMMENT 'Inspector',
  `result` STRING COMMENT 'Pass Fail Hold'
);

CREATE TABLE quality_control.equipment_maintenance (
  `equipment_id` INT COMMENT 'Equipment ID',
  `equipment_name` STRING COMMENT 'Name',
  `serial_number` STRING COMMENT 'Serial number',
  `location` STRING COMMENT 'Location',
  `last_maintenance_date` DATE COMMENT 'Last service',
  `next_maintenance_date` DATE COMMENT 'Next due',
  `maintenance_vendor` STRING COMMENT 'Vendor name',
  `maintenance_cost` DECIMAL(10,2) COMMENT 'Cost'
);

-- Database: supply_chain
CREATE DATABASE IF NOT EXISTS supply_chain;
USE supply_chain;

CREATE TABLE supply_chain.purchase_orders (
  `po_id` INT COMMENT 'PO number',
  `supplier_name` STRING COMMENT 'Supplier',
  `order_date` DATE COMMENT 'Order date',
  `expected_delivery` DATE COMMENT 'Expected date',
  `status` STRING COMMENT 'Pending Shipped Received',
  `total_amount` DECIMAL(12,2) COMMENT 'Order total'
);

CREATE TABLE supply_chain.warehouse_inventory (
  `warehouse_id` INT COMMENT 'Warehouse ID',
  `warehouse_location` STRING COMMENT 'Location',
  `product_sku` STRING COMMENT 'Product SKU',
  `product_name` STRING COMMENT 'Product name',
  `quantity_on_hand` INT COMMENT 'Stock count',
  `quantity_reserved` INT COMMENT 'Reserved qty',
  `reorder_point` INT COMMENT 'Reorder threshold',
  `last_received_date` DATE COMMENT 'Last receipt'
);