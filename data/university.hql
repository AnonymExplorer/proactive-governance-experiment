-- =============================================================================
-- Domain: University
-- =============================================================================

-- Database: student_enrollment
CREATE DATABASE IF NOT EXISTS student_enrollment;
USE student_enrollment;

CREATE TABLE student_enrollment.student_master (
  `student_id` INT COMMENT 'Unique student ID',
  `first_name` STRING COMMENT 'Student first name',
  `last_name` STRING COMMENT 'Student last name',
  `date_of_birth` DATE COMMENT 'Student DOB',
  `ssn` STRING COMMENT 'Social Security Number',
  `email` STRING COMMENT 'University email address',
  `phone_number` STRING COMMENT 'Contact phone number',
  `home_address` STRING COMMENT 'Permanent home address',
  `enrollment_date` DATE COMMENT 'Date enrolled',
  `academic_level` STRING COMMENT 'Undergrad Graduate PhD',
  `major` STRING COMMENT 'Declared major',
  `gpa` DECIMAL(4,2) COMMENT 'Current GPA',
  `enrollment_status` STRING COMMENT 'Active Withdrawn Graduated'
);

CREATE TABLE student_enrollment.transcript_records (
  `transcript_id` INT COMMENT 'Transcript record ID',
  `student_id` INT COMMENT 'Student reference',
  `course_id` STRING COMMENT 'Course identifier',
  `course_name` STRING COMMENT 'Course name',
  `credits` DECIMAL(3,1) COMMENT 'Credit hours',
  `semester` STRING COMMENT 'Fall Spring Summer',
  `year` INT COMMENT 'Academic year',
  `grade` STRING COMMENT 'Letter grade',
  `grade_points` DECIMAL(3,2) COMMENT 'Points earned',
  `instructor_name` STRING COMMENT 'Instructor name'
);

CREATE TABLE student_enrollment.financial_aid (
  `award_id` INT COMMENT 'Award identifier',
  `student_id` INT COMMENT 'Student reference',
  `award_year` INT COMMENT 'Academic year of award',
  `award_type` STRING COMMENT 'Grant Scholarship Loan WorkStudy',
  `federal_award` DECIMAL(10,2) COMMENT 'Federal amount',
  `state_award` DECIMAL(10,2) COMMENT 'State amount',
  `institutional_award` DECIMAL(10,2) COMMENT 'School amount',
  `total_award` DECIMAL(10,2) COMMENT 'Total award amount',
  `disbursement_date` DATE COMMENT 'Disbursement date',
  `status` STRING COMMENT 'Award status'
);

-- Database: faculty_hr
CREATE DATABASE IF NOT EXISTS faculty_hr;
USE faculty_hr;

CREATE TABLE faculty_hr.faculty_directory (
  `faculty_id` INT COMMENT 'Faculty member ID',
  `first_name` STRING COMMENT 'Faculty first name',
  `last_name` STRING COMMENT 'Faculty last name',
  `title` STRING COMMENT 'Professor rank',
  `department` STRING COMMENT 'Academic department',
  `email` STRING COMMENT 'Work email',
  `office_location` STRING COMMENT 'Office building and room',
  `phone_extension` STRING COMMENT 'Phone extension',
  `hire_date` DATE COMMENT 'Date of hire',
  `education_degree` STRING COMMENT 'Highest degree',
  `research_interests` STRING COMMENT 'Research areas'
);

CREATE TABLE faculty_hr.course_assignments (
  `assignment_id` INT COMMENT 'Assignment ID',
  `faculty_id` INT COMMENT 'Assigned faculty',
  `course_id` STRING COMMENT 'Course reference',
  `semester` STRING COMMENT 'Academic semester',
  `year` INT COMMENT 'Academic year',
  `enrollment_capacity` INT COMMENT 'Max students',
  `current_enrollment` INT COMMENT 'Current students',
  `delivery_format` STRING COMMENT 'InPerson Online Hybrid',
  `meeting_days` STRING COMMENT 'Days of week'
);

CREATE TABLE faculty_hr.payroll_records (
  `payroll_id` INT COMMENT 'Payroll record ID',
  `faculty_id` INT COMMENT 'Faculty reference',
  `pay_period` STRING COMMENT 'Pay period identifier',
  `base_salary` DECIMAL(12,2) COMMENT 'Base salary amount',
  `summer_salary` DECIMAL(10,2) COMMENT 'Summer teaching pay',
  `benefits_deduction` DECIMAL(10,2) COMMENT 'Benefits amount',
  `tax_withholding` DECIMAL(10,2) COMMENT 'Tax withheld',
  `net_pay` DECIMAL(10,2) COMMENT 'Net payment'
);

-- Database: academic_operations
CREATE DATABASE IF NOT EXISTS academic_operations;
USE academic_operations;

CREATE TABLE academic_operations.course_catalog (
  `course_id` STRING COMMENT 'Unique course ID',
  `course_title` STRING COMMENT 'Full course title',
  `department_code` STRING COMMENT 'Department prefix',
  `catalog_number` INT COMMENT 'Course number',
  `credits` DECIMAL(3,1) COMMENT 'Credit hours',
  `description` STRING COMMENT 'Course description',
  `prerequisites` STRING COMMENT 'Prerequisite courses',
  `is_active` BOOLEAN COMMENT 'Currently offered flag'
);

CREATE TABLE academic_operations.building_rooms (
  `room_id` STRING COMMENT 'Building-room identifier',
  `building_name` STRING COMMENT 'Building name',
  `floor` INT COMMENT 'Floor number',
  `room_number` STRING COMMENT 'Room number',
  `room_type` STRING COMMENT 'Classroom Lab Office',
  `capacity` INT COMMENT 'Max occupancy',
  `has_projector` BOOLEAN COMMENT 'Projector available',
  `has_whiteboard` BOOLEAN COMMENT 'Whiteboard available'
);

CREATE TABLE academic_operations.degree_programs (
  `program_id` INT COMMENT 'Degree program ID',
  `program_name` STRING COMMENT 'Program name',
  `degree_type` STRING COMMENT 'BA BS MA PhD MBA',
  `department` STRING COMMENT 'Host department',
  `total_credits_required` INT COMMENT 'Required credit hours',
  `description` STRING COMMENT 'Program description',
  `is_accredited` BOOLEAN COMMENT 'Accredited status'
);

CREATE TABLE academic_operations.library_inventory (
  `book_id` INT COMMENT 'Library book ID',
  `title` STRING COMMENT 'Book title',
  `author` STRING COMMENT 'Author name',
  `isbn` STRING COMMENT 'ISBN number',
  `subject_area` STRING COMMENT 'Subject classification',
  `call_number` STRING COMMENT 'Library call number',
  `total_copies` INT COMMENT 'Number of copies',
  `available_copies` INT COMMENT 'Currently available'
);