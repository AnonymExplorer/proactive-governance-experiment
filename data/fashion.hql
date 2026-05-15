-- =============================================================================
-- Domain: Fashion
-- =============================================================================

-- Database: product_catalog
CREATE DATABASE IF NOT EXISTS product_catalog;
USE product_catalog;

CREATE TABLE product_catalog.apparel_items (
  `item_id` INT COMMENT 'Unique item ID',
  `item_name` STRING COMMENT 'Product name',
  `brand_name` STRING COMMENT 'Brand',
  `category` STRING COMMENT 'Tops Bottoms Dresses',
  `size_range` STRING COMMENT 'Available sizes',
  `color_options` STRING COMMENT 'Color variants',
  `material` STRING COMMENT 'Fabric material',
  `retail_price` DECIMAL(10,2) COMMENT 'Retail price',
  `wholesale_cost` DECIMAL(8,2) COMMENT 'Wholesale cost',
  `season` STRING COMMENT 'Spring Summer Fall Winter',
  `is_active` BOOLEAN COMMENT 'Currently sold'
);

CREATE TABLE product_catalog.designer_profiles (
  `designer_id` INT COMMENT 'Designer ID',
  `designer_name` STRING COMMENT 'Full name',
  `brand_name` STRING COMMENT 'Brand they design for',
  `email` STRING COMMENT 'Contact email',
  `specialty` STRING COMMENT 'Design specialty'
);

-- Database: fashion_sales
CREATE DATABASE IF NOT EXISTS fashion_sales;
USE fashion_sales;

CREATE TABLE fashion_sales.customer_measurements (
  `measurement_id` INT COMMENT 'Measurement record ID',
  `customer_id` INT COMMENT 'Customer ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Email address',
  `phone` STRING COMMENT 'Phone number',
  `chest_inches` DECIMAL(5,1) COMMENT 'Chest measurement',
  `waist_inches` DECIMAL(5,1) COMMENT 'Waist measurement',
  `hip_inches` DECIMAL(5,1) COMMENT 'Hip measurement',
  `shoe_size` DECIMAL(3,1) COMMENT 'Shoe size'
);

CREATE TABLE fashion_sales.order_history (
  `order_id` INT COMMENT 'Order ID',
  `customer_id` INT COMMENT 'Customer reference',
  `item_id` INT COMMENT 'Item purchased',
  `size` STRING COMMENT 'Size bought',
  `color` STRING COMMENT 'Color bought',
  `quantity` INT COMMENT 'Quantity',
  `unit_price` DECIMAL(10,2) COMMENT 'Price per item',
  `total_amount` DECIMAL(10,2) COMMENT 'Order total'
);