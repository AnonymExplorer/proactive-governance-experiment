-- =============================================================================
-- Domain: Music
-- =============================================================================

-- Database: artist_catalog
CREATE DATABASE IF NOT EXISTS artist_catalog;
USE artist_catalog;

CREATE TABLE artist_catalog.artists (
  `artist_id` INT COMMENT 'Unique artist identifier',
  `artist_name` STRING COMMENT 'Stage or band name',
  `real_first_name` STRING COMMENT 'Member first name',
  `real_last_name` STRING COMMENT 'Member last name',
  `genre` STRING COMMENT 'Music genre',
  `country_of_origin` STRING COMMENT 'Country',
  `label_name` STRING COMMENT 'Record label',
  `manager_name` STRING COMMENT 'Manager name',
  `manager_email` STRING COMMENT 'Manager email',
  `formed_year` INT COMMENT 'Year formed',
  `is_active` BOOLEAN COMMENT 'Currently active flag'
);

CREATE TABLE artist_catalog.album_releases (
  `album_id` INT COMMENT 'Album identifier',
  `album_title` STRING COMMENT 'Album name',
  `artist_id` INT COMMENT 'Artist reference',
  `release_date` DATE COMMENT 'Release date',
  `label` STRING COMMENT 'Record label',
  `genre` STRING COMMENT 'Music genre',
  `total_tracks` INT COMMENT 'Number of tracks',
  `duration_minutes` INT COMMENT 'Total duration',
  `producer` STRING COMMENT 'Album producer',
  `is_platinum` BOOLEAN COMMENT 'Platinum certification'
);

CREATE TABLE artist_catalog.track_listings (
  `track_id` INT COMMENT 'Track identifier',
  `album_id` INT COMMENT 'Album reference',
  `track_number` INT COMMENT 'Track sequence',
  `track_title` STRING COMMENT 'Song title',
  `duration_seconds` INT COMMENT 'Song length in seconds',
  `writer_name` STRING COMMENT 'Songwriter',
  `is_single` BOOLEAN COMMENT 'Released as single',
  `chart_position` INT COMMENT 'Chart position'
);

-- Database: royalties
CREATE DATABASE IF NOT EXISTS royalties;
USE royalties;

CREATE TABLE royalties.royalty_payments (
  `payment_id` INT COMMENT 'Payment identifier',
  `artist_id` INT COMMENT 'Artist reference',
  `track_id` INT COMMENT 'Track reference',
  `royalty_period` STRING COMMENT 'Month Year',
  `streams` BIGINT COMMENT 'Number of streams',
  `rate_per_stream` DECIMAL(6,4) COMMENT 'Rate per stream',
  `gross_royalty` DECIMAL(10,2) COMMENT 'Gross amount',
  `agency_fee` DECIMAL(8,2) COMMENT 'Agency commission',
  `net_payment` DECIMAL(10,2) COMMENT 'Net to artist',
  `payment_date` DATE COMMENT 'Payment date',
  `status` STRING COMMENT 'Pending Processed Paid'
);

CREATE TABLE royalties.songwriting_credits (
  `credit_id` INT COMMENT 'Credit record ID',
  `track_id` INT COMMENT 'Track reference',
  `writer_name` STRING COMMENT 'Writer name',
  `writer_role` STRING COMMENT 'Composer Lyricist Arranger',
  `ownership_percentage` DECIMAL(5,2) COMMENT 'Ownership share',
  `publisher_name` STRING COMMENT 'Music publisher'
);

-- Database: live_performances
CREATE DATABASE IF NOT EXISTS live_performances;
USE live_performances;

CREATE TABLE live_performances.concert_schedule (
  `concert_id` INT COMMENT 'Concert identifier',
  `artist_id` INT COMMENT 'Artist reference',
  `venue_name` STRING COMMENT 'Venue name',
  `venue_city` STRING COMMENT 'City',
  `event_date` TIMESTAMP COMMENT 'Event date and time',
  `ticket_price_min` DECIMAL(8,2) COMMENT 'Min ticket price',
  `capacity` INT COMMENT 'Venue capacity',
  `tickets_sold` INT COMMENT 'Tickets sold',
  `gross_revenue` DECIMAL(12,2) COMMENT 'Total revenue'
);

CREATE TABLE live_performances.venue_master (
  `venue_id` INT COMMENT 'Venue identifier',
  `venue_name` STRING COMMENT 'Venue name',
  `address` STRING COMMENT 'Street address',
  `city` STRING COMMENT 'City',
  `seating_capacity` INT COMMENT 'Max capacity',
  `contact_name` STRING COMMENT 'Contact person',
  `contact_phone` STRING COMMENT 'Contact phone'
);

CREATE TABLE live_performances.tour_dates (
  `tour_id` INT COMMENT 'Tour identifier',
  `tour_name` STRING COMMENT 'Tour name',
  `artist_id` INT COMMENT 'Artist reference',
  `start_date` DATE COMMENT 'Tour start',
  `end_date` DATE COMMENT 'Tour end',
  `total_shows` INT COMMENT 'Number of shows',
  `total_revenue` DECIMAL(12,2) COMMENT 'Total revenue'
);