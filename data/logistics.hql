-- =============================================================================
-- Domain: Logistics
-- =============================================================================

-- Database: shipping_operations
CREATE DATABASE IF NOT EXISTS shipping_operations;
USE shipping_operations;

CREATE TABLE shipping_operations.shipment_tracking (
  `shipment_id` INT COMMENT 'Shipment ID',
  `order_number` STRING COMMENT 'Order reference',
  `customer_name` STRING COMMENT 'Customer name',
  `customer_address` STRING COMMENT 'Delivery address',
  `carrier` STRING COMMENT 'Shipping carrier',
  `tracking_number` STRING COMMENT 'Tracking number',
  `status` STRING COMMENT 'Pending Shipped Delivered',
  `ship_date` DATE COMMENT 'Ship date',
  `estimated_delivery` DATE COMMENT 'ETA',
  `actual_delivery` DATE COMMENT 'Delivered date',
  `shipping_cost` DECIMAL(8,2) COMMENT 'Shipping charge'
);

CREATE TABLE shipping_operations.warehouse_locations (
  `warehouse_id` INT COMMENT 'Warehouse ID',
  `warehouse_name` STRING COMMENT 'Name',
  `address` STRING COMMENT 'Address',
  `city` STRING COMMENT 'City',
  `state` STRING COMMENT 'State',
  `capacity_sqft` INT COMMENT 'Square footage',
  `manager_name` STRING COMMENT 'Manager',
  `contact_phone` STRING COMMENT 'Phone'
);

CREATE TABLE shipping_operations.route_optimization (
  `route_id` INT COMMENT 'Route ID',
  `vehicle_id` INT COMMENT 'Vehicle assigned',
  `start_location` STRING COMMENT 'Start point',
  `end_location` STRING COMMENT 'End point',
  `distance_miles` DECIMAL(8,1) COMMENT 'Distance',
  `estimated_time_minutes` INT COMMENT 'Est time',
  `fuel_cost` DECIMAL(8,2) COMMENT 'Fuel estimate'
);

-- Database: supply_chain_management
CREATE DATABASE IF NOT EXISTS supply_chain_management;
USE supply_chain_management;

CREATE TABLE supply_chain_management.vendor_contracts (
  `contract_id` INT COMMENT 'Contract ID',
  `vendor_name` STRING COMMENT 'Vendor name',
  `contact_name` STRING COMMENT 'Contact person',
  `contact_email` STRING COMMENT 'Email',
  `contact_phone` STRING COMMENT 'Phone',
  `product_category` STRING COMMENT 'Category supplied',
  `contract_value` DECIMAL(12,2) COMMENT 'Contract amount',
  `start_date` DATE COMMENT 'Contract start',
  `end_date` DATE COMMENT 'Contract end',
  `payment_terms` STRING COMMENT 'Net30 Net60',
  `status` STRING COMMENT 'Active Expired Terminated'
);

CREATE TABLE supply_chain_management.inventory_transfers (
  `transfer_id` INT COMMENT 'Transfer ID',
  `from_warehouse_id` INT COMMENT 'Origin warehouse',
  `to_warehouse_id` INT COMMENT 'Destination warehouse',
  `product_sku` STRING COMMENT 'Product SKU',
  `quantity` INT COMMENT 'Quantity transferred',
  `transfer_date` DATE COMMENT 'Transfer date',
  `received_date` DATE COMMENT 'Receipt date',
  `status` STRING COMMENT 'Pending InTransit Received'
);

CREATE TABLE supply_chain_management.delivery_schedules (
  `schedule_id` INT COMMENT 'Schedule ID',
  `shipment_id` INT COMMENT 'Shipment reference',
  `delivery_date` DATE COMMENT 'Scheduled date',
  `time_slot` STRING COMMENT 'Morning Afternoon Evening',
  `driver_name` STRING COMMENT 'Driver name',
  `delivery_status` STRING COMMENT 'Pending OnTime Delayed',
  `customer_signature` BOOLEAN COMMENT 'Signature obtained'
);