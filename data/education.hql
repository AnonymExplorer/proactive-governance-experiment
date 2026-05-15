-- =============================================================================
-- Domain: Education
-- =============================================================================

-- Database: k12_schools
CREATE DATABASE IF NOT EXISTS k12_schools;
USE k12_schools;

CREATE TABLE k12_schools.student_enrollment (
  `student_id` INT COMMENT 'Unique student ID',
  `first_name` STRING COMMENT 'Student first name',
  `last_name` STRING COMMENT 'Student last name',
  `date_of_birth` DATE COMMENT 'Birth date',
  `home_address` STRING COMMENT 'Street address',
  `guardian_name` STRING COMMENT 'Parent guardian name',
  `guardian_phone` STRING COMMENT 'Guardian phone',
  `guardian_email` STRING COMMENT 'Guardian email',
  `grade_level` INT COMMENT 'Current grade',
  `school_name` STRING COMMENT 'Assigned school'
);

CREATE TABLE k12_schools.grade_records (
  `record_id` INT COMMENT 'Grade record ID',
  `student_id` INT COMMENT 'Student reference',
  `course_name` STRING COMMENT 'Course name',
  `teacher_name` STRING COMMENT 'Teacher name',
  `semester` STRING COMMENT 'Fall Spring',
  `year` INT COMMENT 'School year',
  `grade_letter` STRING COMMENT 'Letter grade',
  `percent_score` DECIMAL(5,2) COMMENT 'Percentage score'
);

CREATE TABLE k12_schools.class_schedule (
  `schedule_id` INT COMMENT 'Schedule ID',
  `student_id` INT COMMENT 'Student reference',
  `period_number` INT COMMENT 'Period 1-8',
  `course_name` STRING COMMENT 'Class name',
  `room_number` STRING COMMENT 'Classroom'
);

-- Database: tutoring_services
CREATE DATABASE IF NOT EXISTS tutoring_services;
USE tutoring_services;

CREATE TABLE tutoring_services.student_tutors (
  `record_id` INT COMMENT 'Match record ID',
  `student_id` INT COMMENT 'Student ID',
  `student_name` STRING COMMENT 'Student name',
  `student_email` STRING COMMENT 'Student email',
  `subject` STRING COMMENT 'Subject needed',
  `tutor_id` INT COMMENT 'Assigned tutor',
  `tutor_name` STRING COMMENT 'Tutor name',
  `hourly_rate` DECIMAL(8,2) COMMENT 'Rate charged',
  `session_count` INT COMMENT 'Sessions completed',
  `status` STRING COMMENT 'Active Completed Paused'
);

CREATE TABLE tutoring_services.session_logs (
  `session_id` INT COMMENT 'Session ID',
  `student_id` INT COMMENT 'Student reference',
  `tutor_id` INT COMMENT 'Tutor reference',
  `session_date` DATE COMMENT 'Session date',
  `duration_minutes` INT COMMENT 'Length of session',
  `topics_covered` STRING COMMENT 'Topics addressed',
  `payment_status` STRING COMMENT 'Invoiced Paid'
);

-- Database: educational_resources
CREATE DATABASE IF NOT EXISTS educational_resources;
USE educational_resources;

CREATE TABLE educational_resources.textbook_inventory (
  `book_id` INT COMMENT 'Book ID',
  `title` STRING COMMENT 'Book title',
  `author` STRING COMMENT 'Author name',
  `isbn` STRING COMMENT 'ISBN number',
  `subject` STRING COMMENT 'Subject area',
  `grade_level` STRING COMMENT 'Grade level',
  `copies_owned` INT COMMENT 'Total copies',
  `copies_available` INT COMMENT 'Available copies'
);

CREATE TABLE educational_resources.technology_assets (
  `asset_id` STRING COMMENT 'Asset tag',
  `asset_type` STRING COMMENT 'Laptop Tablet Projector',
  `serial_number` STRING COMMENT 'Serial number',
  `assigned_name` STRING COMMENT 'User name',
  `purchase_date` DATE COMMENT 'Purchase date',
  `warranty_expiry` DATE COMMENT 'Warranty end',
  `status` STRING COMMENT 'Active Repaired Retired'
);

CREATE TABLE educational_resources.course_materials (
  `material_id` INT COMMENT 'Material ID',
  `course_id` STRING COMMENT 'Course reference',
  `material_type` STRING COMMENT 'Video PDF Quiz',
  `title` STRING COMMENT 'Title',
  `file_path` STRING COMMENT 'File location',
  `upload_date` DATE COMMENT 'Upload date',
  `is_required` BOOLEAN COMMENT 'Required flag'
);