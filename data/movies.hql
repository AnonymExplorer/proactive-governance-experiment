-- =============================================================================
-- Domain: Movies
-- =============================================================================

-- Database: film_production
CREATE DATABASE IF NOT EXISTS film_production;
USE film_production;

CREATE TABLE film_production.movie_catalog (
  `movie_id` INT COMMENT 'Unique movie ID',
  `title` STRING COMMENT 'Movie title',
  `release_year` INT COMMENT 'Release year',
  `director` STRING COMMENT 'Director name',
  `genre` STRING COMMENT 'Genre classification',
  `runtime_minutes` INT COMMENT 'Duration in minutes',
  `budget_millions` DECIMAL(12,2) COMMENT 'Production budget',
  `box_office_millions` DECIMAL(15,2) COMMENT 'Box office revenue',
  `studio` STRING COMMENT 'Production studio'
);

CREATE TABLE film_production.cast_members (
  `cast_id` INT COMMENT 'Cast entry ID',
  `movie_id` INT COMMENT 'Movie reference',
  `actor_first_name` STRING COMMENT 'Actor first name',
  `actor_last_name` STRING COMMENT 'Actor last name',
  `role_name` STRING COMMENT 'Character played',
  `salary` DECIMAL(12,2) COMMENT 'Actor salary'
);

CREATE TABLE film_production.crew_staff (
  `crew_id` INT COMMENT 'Crew member ID',
  `movie_id` INT COMMENT 'Movie reference',
  `name` STRING COMMENT 'Crew member name',
  `department` STRING COMMENT 'Department',
  `role` STRING COMMENT 'Job role'
);

-- Database: cinema_operations
CREATE DATABASE IF NOT EXISTS cinema_operations;
USE cinema_operations;

CREATE TABLE cinema_operations.screen_schedule (
  `showtime_id` INT COMMENT 'Showtime ID',
  `movie_id` INT COMMENT 'Movie reference',
  `screen_number` INT COMMENT 'Screen number',
  `show_date` DATE COMMENT 'Show date',
  `show_time` TIMESTAMP COMMENT 'Start time',
  `ticket_price` DECIMAL(8,2) COMMENT 'Ticket price',
  `seats_available` INT COMMENT 'Seats open'
);

CREATE TABLE cinema_operations.ticket_sales (
  `ticket_id` INT COMMENT 'Ticket ID',
  `showtime_id` INT COMMENT 'Showtime reference',
  `customer_name` STRING COMMENT 'Customer name',
  `email_address` STRING COMMENT 'Email address',
  `seat_row` STRING COMMENT 'Row letter',
  `seat_number` INT COMMENT 'Seat number',
  `amount_paid` DECIMAL(8,2) COMMENT 'Amount paid'
);