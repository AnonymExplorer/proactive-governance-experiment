-- =============================================================================
-- Domain: Retail
-- =============================================================================

-- Database: customer_analytics
CREATE DATABASE IF NOT EXISTS customer_analytics;
USE customer_analytics;

CREATE TABLE customer_analytics.shopper_profiles (
  `customer_id` INT COMMENT 'Unique customer identifier',
  `first_name` STRING COMMENT 'Customer first name',
  `last_name` STRING COMMENT 'Customer last name',
  `email` STRING COMMENT 'Email address',
  `phone_number` STRING COMMENT 'Phone number',
  `date_of_birth` DATE COMMENT 'Birth date',
  `home_address` STRING COMMENT 'Street address',
  `city` STRING COMMENT 'City',
  `state` STRING COMMENT 'State',
  `zip_code` STRING COMMENT 'Postal code',
  `loyalty_tier` STRING COMMENT 'Bronze Silver Gold Platinum',
  `loyalty_points` INT COMMENT 'Current points balance',
  `signup_date` DATE COMMENT 'Account creation date',
  `total_lifetime_value` DECIMAL(12,2) COMMENT 'Total spend',
  `preferred_store_id` INT COMMENT 'Preferred store'
);

CREATE TABLE customer_analytics.purchase_history (
  `transaction_id` STRING COMMENT 'Unique transaction ID',
  `customer_id` INT COMMENT 'Customer reference',
  `purchase_date` TIMESTAMP COMMENT 'Transaction timestamp',
  `store_id` INT COMMENT 'Store location',
  `register_number` INT COMMENT 'Register number',
  `cashier_id` INT COMMENT 'Cashier employee ID',
  `total_amount` DECIMAL(10,2) COMMENT 'Transaction total',
  `tax_amount` DECIMAL(8,2) COMMENT 'Tax collected',
  `discount_applied` DECIMAL(8,2) COMMENT 'Discount amount',
  `payment_method` STRING COMMENT 'Cash Credit Debit',
  `items_count` INT COMMENT 'Number of items'
);

CREATE TABLE customer_analytics.returns_exchanges (
  `return_id` STRING COMMENT 'Return transaction ID',
  `original_transaction_id` STRING COMMENT 'Original purchase',
  `customer_id` INT COMMENT 'Customer reference',
  `return_date` DATE COMMENT 'Date returned',
  `reason_code` STRING COMMENT 'Return reason',
  `original_amount` DECIMAL(10,2) COMMENT 'Original price',
  `refund_amount` DECIMAL(10,2) COMMENT 'Amount refunded',
  `refund_method` STRING COMMENT 'Original StoreCredit',
  `processed_by` INT COMMENT 'Employee who processed'
);

-- Database: inventory_management
CREATE DATABASE IF NOT EXISTS inventory_management;
USE inventory_management;

CREATE TABLE inventory_management.product_master (
  `product_id` INT COMMENT 'Unique product ID',
  `upc_code` STRING COMMENT 'Universal product code',
  `product_name` STRING COMMENT 'Product description',
  `brand_name` STRING COMMENT 'Brand',
  `category` STRING COMMENT 'Product category',
  `sub_category` STRING COMMENT 'Subcategory',
  `supplier_id` INT COMMENT 'Primary supplier',
  `cost_price` DECIMAL(8,2) COMMENT 'Wholesale cost',
  `retail_price` DECIMAL(8,2) COMMENT 'Retail price',
  `weight_pounds` DECIMAL(6,2) COMMENT 'Product weight',
  `is_hazmat` BOOLEAN COMMENT 'Hazardous material flag',
  `is_active` BOOLEAN COMMENT 'Currently sold flag'
);

CREATE TABLE inventory_management.stock_levels (
  `stock_id` INT COMMENT 'Stock record ID',
  `product_id` INT COMMENT 'Product reference',
  `warehouse_id` INT COMMENT 'Warehouse location',
  `quantity_on_hand` INT COMMENT 'Current quantity',
  `quantity_reserved` INT COMMENT 'Reserved for orders',
  `quantity_available` INT COMMENT 'Available for sale',
  `reorder_point` INT COMMENT 'Reorder threshold',
  `last_receipt_date` DATE COMMENT 'Last receipt date',
  `last_sale_date` DATE COMMENT 'Last sale date'
);

CREATE TABLE inventory_management.purchase_orders (
  `po_number` STRING COMMENT 'Purchase order number',
  `supplier_id` INT COMMENT 'Supplier reference',
  `order_date` DATE COMMENT 'Order placement date',
  `expected_delivery` DATE COMMENT 'Expected delivery',
  `status` STRING COMMENT 'Pending Shipped Received',
  `total_cost` DECIMAL(12,2) COMMENT 'Total order cost'
);

-- Database: store_operations
CREATE DATABASE IF NOT EXISTS store_operations;
USE store_operations;

CREATE TABLE store_operations.store_locations (
  `store_id` INT COMMENT 'Store identifier',
  `store_name` STRING COMMENT 'Store display name',
  `address` STRING COMMENT 'Street address',
  `city` STRING COMMENT 'City',
  `state` STRING COMMENT 'State',
  `zip_code` STRING COMMENT 'Postal code',
  `phone_number` STRING COMMENT 'Store phone',
  `manager_name` STRING COMMENT 'Store manager',
  `store_type` STRING COMMENT 'Regular Outlet Warehouse',
  `opening_date` DATE COMMENT 'Opening date',
  `square_footage` INT COMMENT 'Store size'
);

CREATE TABLE store_operations.employee_shifts (
  `shift_id` INT COMMENT 'Shift record ID',
  `employee_id` INT COMMENT 'Employee reference',
  `employee_name` STRING COMMENT 'Employee name',
  `store_id` INT COMMENT 'Store location',
  `shift_date` DATE COMMENT 'Work date',
  `shift_start` TIMESTAMP COMMENT 'Shift start time',
  `shift_end` TIMESTAMP COMMENT 'Shift end time',
  `role` STRING COMMENT 'Cashier Stocker Manager',
  `break_duration_minutes` INT COMMENT 'Break time',
  `hourly_rate` DECIMAL(8,2) COMMENT 'Hourly pay rate'
);

CREATE TABLE store_operations.terminal_transactions (
  `terminal_id` STRING COMMENT 'POS terminal ID',
  `transaction_id` STRING COMMENT 'Transaction number',
  `start_time` TIMESTAMP COMMENT 'Transaction start',
  `end_time` TIMESTAMP COMMENT 'Transaction end',
  `subtotal` DECIMAL(10,2) COMMENT 'Before tax',
  `tax` DECIMAL(8,2) COMMENT 'Tax amount',
  `total` DECIMAL(10,2) COMMENT 'Final total',
  `tender_type` STRING COMMENT 'Payment type',
  `employee_id` INT COMMENT 'Cashier ID'
);