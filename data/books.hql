-- =============================================================================
-- Domain: Books
-- =============================================================================

-- Database: publishing_catalog
CREATE DATABASE IF NOT EXISTS publishing_catalog;
USE publishing_catalog;

CREATE TABLE publishing_catalog.book_titles (
  `book_id` INT COMMENT 'Unique book identifier',
  `title` STRING COMMENT 'Book title',
  `author_first_name` STRING COMMENT 'Author first name',
  `author_last_name` STRING COMMENT 'Author last name',
  `isbn` STRING COMMENT 'ISBN-13 number',
  `publisher` STRING COMMENT 'Publisher name',
  `genre` STRING COMMENT 'Book genre',
  `publication_date` DATE COMMENT 'Publication date',
  `page_count` INT COMMENT 'Number of pages',
  `is_bestseller` BOOLEAN COMMENT 'Bestseller flag'
);

CREATE TABLE publishing_catalog.sales_records (
  `sale_id` INT COMMENT 'Sale record ID',
  `book_id` INT COMMENT 'Book reference',
  `sale_date` DATE COMMENT 'Sale date',
  `format` STRING COMMENT 'Hardcover Paperback Ebook',
  `retailer` STRING COMMENT 'Retailer name',
  `units_sold` INT COMMENT 'Quantity sold',
  `royalty_amount` DECIMAL(8,2) COMMENT 'Royalty paid'
);

-- Database: library_management
CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

CREATE TABLE library_management.catalog_entries (
  `catalog_id` INT COMMENT 'Catalog entry ID',
  `title` STRING COMMENT 'Book title',
  `author` STRING COMMENT 'Author name',
  `isbn` STRING COMMENT 'ISBN number',
  `call_number` STRING COMMENT 'Library call number',
  `total_copies` INT COMMENT 'Total copies owned',
  `available_copies` INT COMMENT 'Currently available'
);

CREATE TABLE library_management.borrower_accounts (
  `borrower_id` INT COMMENT 'Borrower card ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email_address` STRING COMMENT 'Email address',
  `phone_number` STRING COMMENT 'Phone number',
  `fines_owed` DECIMAL(8,2) COMMENT 'Outstanding fines'
);

CREATE TABLE library_management.loan_transactions (
  `loan_id` INT COMMENT 'Loan transaction ID',
  `borrower_id` INT COMMENT 'Borrower reference',
  `catalog_id` INT COMMENT 'Book reference',
  `checkout_date` DATE COMMENT 'Checkout date',
  `due_date` DATE COMMENT 'Due date',
  `return_date` DATE COMMENT 'Actual return',
  `late_days` INT COMMENT 'Days overdue'
);