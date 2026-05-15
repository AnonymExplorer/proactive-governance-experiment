-- =============================================================================
-- Domain: Travel
-- =============================================================================

-- Database: customer_bookings
CREATE DATABASE IF NOT EXISTS customer_bookings;
USE customer_bookings;

CREATE TABLE customer_bookings.reservation_records (
  `booking_id` INT COMMENT 'Reservation ID',
  `customer_first_name` STRING COMMENT 'First name',
  `customer_last_name` STRING COMMENT 'Last name',
  `email_address` STRING COMMENT 'Email for confirmations',
  `phone_number` STRING COMMENT 'Contact phone',
  `booking_date` TIMESTAMP COMMENT 'Date booked',
  `travel_date` DATE COMMENT 'Travel date',
  `destination` STRING COMMENT 'Destination city',
  `total_cost` DECIMAL(10,2) COMMENT 'Total booking cost',
  `confirmation_number` STRING COMMENT 'Confirmation code'
);

CREATE TABLE customer_bookings.passenger_details (
  `passenger_id` INT COMMENT 'Passenger ID',
  `booking_id` INT COMMENT 'Booking reference',
  `first_name` STRING COMMENT 'Passenger first name',
  `last_name` STRING COMMENT 'Passenger last name',
  `date_of_birth` DATE COMMENT 'Date of birth',
  `passport_number` STRING COMMENT 'Passport number',
  `nationality` STRING COMMENT 'Country of citizenship',
  `meal_preference` STRING COMMENT 'Meal preference'
);

-- Database: airline_operations
CREATE DATABASE IF NOT EXISTS airline_operations;
USE airline_operations;

CREATE TABLE airline_operations.flight_schedule (
  `flight_id` INT COMMENT 'Flight number',
  `origin_airport` STRING COMMENT 'Departure airport',
  `destination_airport` STRING COMMENT 'Arrival airport',
  `scheduled_departure` TIMESTAMP COMMENT 'Planned departure',
  `scheduled_arrival` TIMESTAMP COMMENT 'Planned arrival',
  `base_fare` DECIMAL(10,2) COMMENT 'Base ticket price',
  `available_seats` INT COMMENT 'Seats available',
  `status` STRING COMMENT 'OnTime Delayed Cancelled'
);

CREATE TABLE airline_operations.crew_assignments (
  `assignment_id` INT COMMENT 'Assignment ID',
  `flight_id` INT COMMENT 'Flight reference',
  `employee_name` STRING COMMENT 'Crew member name',
  `role` STRING COMMENT 'Captain FirstOfficer Attendant',
  `duty_start` TIMESTAMP COMMENT 'Duty start time',
  `duty_end` TIMESTAMP COMMENT 'Duty end time'
);

-- Database: hotel_operations
CREATE DATABASE IF NOT EXISTS hotel_operations;
USE hotel_operations;

CREATE TABLE hotel_operations.room_inventory (
  `room_id` STRING COMMENT 'Room number',
  `hotel_id` INT COMMENT 'Hotel reference',
  `room_type` STRING COMMENT 'Single Double Suite',
  `floor` INT COMMENT 'Floor number',
  `beds_count` INT COMMENT 'Number of beds',
  `base_rate` DECIMAL(10,2) COMMENT 'Base nightly rate',
  `is_smoking` BOOLEAN COMMENT 'Smoking allowed'
);

CREATE TABLE hotel_operations.guest_checkin (
  `checkin_id` INT COMMENT 'Check-in ID',
  `guest_first_name` STRING COMMENT 'Guest first name',
  `guest_last_name` STRING COMMENT 'Guest last name',
  `phone_number` STRING COMMENT 'Phone number',
  `room_id` STRING COMMENT 'Room assigned',
  `checkin_date` TIMESTAMP COMMENT 'Check-in time',
  `checkout_date` TIMESTAMP COMMENT 'Expected checkout'
);