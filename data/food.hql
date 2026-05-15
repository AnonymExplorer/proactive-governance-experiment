-- =============================================================================
-- Domain: Food
-- =============================================================================

-- Database: restaurant_operations
CREATE DATABASE IF NOT EXISTS restaurant_operations;
USE restaurant_operations;

CREATE TABLE restaurant_operations.menu_items (
  `item_id` INT COMMENT 'Menu item ID',
  `item_name` STRING COMMENT 'Dish name',
  `category` STRING COMMENT 'Appetizer Main Dessert',
  `description` STRING COMMENT 'Item description',
  `ingredients` STRING COMMENT 'Ingredient list',
  `allergens` STRING COMMENT 'Allergen information',
  `prep_time_minutes` INT COMMENT 'Preparation time',
  `base_cost` DECIMAL(8,2) COMMENT 'Ingredient cost',
  `selling_price` DECIMAL(8,2) COMMENT 'Menu price',
  `calories` INT COMMENT 'Calorie count',
  `is_vegetarian` BOOLEAN COMMENT 'Vegetarian flag',
  `is_gluten_free` BOOLEAN COMMENT 'Gluten-free flag'
);

CREATE TABLE restaurant_operations.employee_schedule (
  `schedule_id` INT COMMENT 'Schedule entry ID',
  `employee_id` INT COMMENT 'Employee reference',
  `employee_name` STRING COMMENT 'Employee name',
  `role` STRING COMMENT 'Chef Server Host Manager',
  `shift_date` DATE COMMENT 'Work date',
  `shift_start` TIMESTAMP COMMENT 'Shift start',
  `shift_end` TIMESTAMP COMMENT 'Shift end',
  `hourly_rate` DECIMAL(8,2) COMMENT 'Hourly pay rate'
);

CREATE TABLE restaurant_operations.daily_sales (
  `sale_id` INT COMMENT 'Daily sale record ID',
  `transaction_date` DATE COMMENT 'Transaction date',
  `item_id` INT COMMENT 'Item sold',
  `quantity` INT COMMENT 'Quantity sold',
  `unit_price` DECIMAL(8,2) COMMENT 'Price per unit',
  `total_amount` DECIMAL(10,2) COMMENT 'Line total',
  `server_id` INT COMMENT 'Server who sold',
  `table_number` INT COMMENT 'Table number'
);

-- Database: food_distribution
CREATE DATABASE IF NOT EXISTS food_distribution;
USE food_distribution;

CREATE TABLE food_distribution.supplier_inventory (
  `supplier_id` INT COMMENT 'Supplier ID',
  `supplier_name` STRING COMMENT 'Supplier company',
  `contact_name` STRING COMMENT 'Contact person',
  `contact_phone` STRING COMMENT 'Phone number',
  `contact_email` STRING COMMENT 'Email address',
  `product_category` STRING COMMENT 'Produce Meat Dairy Dry',
  `minimum_order` DECIMAL(10,2) COMMENT 'Minimum order value',
  `lead_time_days` INT COMMENT 'Order lead time'
);

CREATE TABLE food_distribution.quality_inspections (
  `inspection_id` INT COMMENT 'Inspection ID',
  `product_name` STRING COMMENT 'Product inspected',
  `supplier_id` INT COMMENT 'Supplier reference',
  `grade` STRING COMMENT 'A B C Fail',
  `inspector_name` STRING COMMENT 'Inspector name'
);

-- Database: nutrition_database
CREATE DATABASE IF NOT EXISTS nutrition_database;
USE nutrition_database;

CREATE TABLE nutrition_database.food_nutrients (
  `food_id` INT COMMENT 'Food item ID',
  `food_name` STRING COMMENT 'Food description',
  `serving_size` DECIMAL(8,2) COMMENT 'Serving in grams',
  `calories` INT COMMENT 'Calories per serving',
  `protein_grams` DECIMAL(6,2) COMMENT 'Protein content',
  `carbohydrates_grams` DECIMAL(6,2) COMMENT 'Carbs content',
  `fat_grams` DECIMAL(6,2) COMMENT 'Fat content',
  `sodium_mg` INT COMMENT 'Sodium in mg',
  `sugar_grams` DECIMAL(6,2) COMMENT 'Sugar content'
);

CREATE TABLE nutrition_database.diet_plans (
  `plan_id` INT COMMENT 'Diet plan ID',
  `plan_name` STRING COMMENT 'Plan name',
  `daily_calories` INT COMMENT 'Target calories',
  `protein_grams` INT COMMENT 'Protein target',
  `carbs_grams` INT COMMENT 'Carbs target',
  `meal_count` INT COMMENT 'Meals per day',
  `is_keto` BOOLEAN COMMENT 'Keto diet flag',
  `is_vegan` BOOLEAN COMMENT 'Vegan flag'
);