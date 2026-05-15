-- =============================================================================
-- Domain: Technology (merged: Software + IT)
-- =============================================================================

-- Database: user_accounts
CREATE DATABASE IF NOT EXISTS user_accounts;
USE user_accounts;

CREATE TABLE user_accounts.employee_directory (
  `employee_id` INT COMMENT 'Unique employee ID',
  `first_name` STRING COMMENT 'Employee first name',
  `last_name` STRING COMMENT 'Employee last name',
  `email_address` STRING COMMENT 'Corporate email address',
  `phone_number` STRING COMMENT 'Desk phone extension',
  `department` STRING COMMENT 'Department name',
  `job_title` STRING COMMENT 'Job title',
  `manager_id` INT COMMENT 'Direct manager employee ID',
  `start_date` DATE COMMENT 'Employment start date',
  `ad_username` STRING COMMENT 'Active Directory username',
  `is_active` BOOLEAN COMMENT 'Account active flag'
);

CREATE TABLE user_accounts.system_permissions (
  `permission_id` INT COMMENT 'Permission record ID',
  `user_id` INT COMMENT 'User reference',
  `resource_type` STRING COMMENT 'Application Database Server',
  `resource_name` STRING COMMENT 'Specific resource',
  `access_level` STRING COMMENT 'Read Write Admin',
  `granted_by` INT COMMENT 'Grantor user ID',
  `grant_date` TIMESTAMP COMMENT 'Permission grant time',
  `expiration_date` DATE COMMENT 'Permission expiry',
  `is_revoked` BOOLEAN COMMENT 'Revocation flag'
);

CREATE TABLE user_accounts.password_history (
  `record_id` INT COMMENT 'Password record ID',
  `user_id` INT COMMENT 'User reference',
  `password_hash` STRING COMMENT 'Hashed password',
  `created_date` TIMESTAMP COMMENT 'Set date',
  `expires_date` DATE COMMENT 'Expiration date'
);

-- Database: network_infrastructure
CREATE DATABASE IF NOT EXISTS network_infrastructure;
USE network_infrastructure;

CREATE TABLE network_infrastructure.devices (
  `device_id` STRING COMMENT 'Unique device identifier',
  `device_name` STRING COMMENT 'Device hostname',
  `device_type` STRING COMMENT 'Server Router Switch Firewall',
  `ip_address` STRING COMMENT 'Primary IP address',
  `mac_address` STRING COMMENT 'MAC address',
  `manufacturer` STRING COMMENT 'Hardware vendor',
  `model` STRING COMMENT 'Device model',
  `serial_number` STRING COMMENT 'Hardware serial',
  `location` STRING COMMENT 'Physical location',
  `purchase_date` DATE COMMENT 'Acquisition date',
  `warranty_expiry` DATE COMMENT 'Warranty end date',
  `os_version` STRING COMMENT 'Operating system version',
  `last_patch_date` DATE COMMENT 'Last security patch',
  `is_production` BOOLEAN COMMENT 'Production flag'
);

CREATE TABLE network_infrastructure.dns_records (
  `record_id` INT COMMENT 'DNS record ID',
  `zone_name` STRING COMMENT 'DNS zone',
  `record_type` STRING COMMENT 'A AAAA CNAME MX',
  `hostname` STRING COMMENT 'Record name',
  `target_ip` STRING COMMENT 'Target IP address',
  `ttl` INT COMMENT 'Time to live seconds',
  `created_date` TIMESTAMP COMMENT 'Creation time',
  `modified_date` TIMESTAMP COMMENT 'Last modification'
);

-- Database: software_licensing
CREATE DATABASE IF NOT EXISTS software_licensing;
USE software_licensing;

CREATE TABLE software_licensing.software_licenses (
  `license_id` INT COMMENT 'License key ID',
  `software_name` STRING COMMENT 'Software product name',
  `vendor` STRING COMMENT 'Software vendor',
  `license_key` STRING COMMENT 'License key string',
  `license_type` STRING COMMENT 'Perpetual Subscription OEM',
  `seats_total` INT COMMENT 'Total licensed seats',
  `seats_used` INT COMMENT 'Seats in use',
  `purchase_date` DATE COMMENT 'Purchase date',
  `expiration_date` DATE COMMENT 'License expiry',
  `annual_cost` DECIMAL(10,2) COMMENT 'Yearly cost',
  `owner_department` STRING COMMENT 'Owner department'
);

CREATE TABLE software_licensing.installations (
  `install_id` INT COMMENT 'Installation record ID',
  `license_id` INT COMMENT 'License reference',
  `device_id` STRING COMMENT 'Device reference',
  `device_name` STRING COMMENT 'Device hostname',
  `installed_version` STRING COMMENT 'Software version',
  `install_date` DATE COMMENT 'Installation date',
  `last_use_date` DATE COMMENT 'Last usage date',
  `is_compliant` BOOLEAN COMMENT 'Compliance flag'
);

-- Database: helpdesk_tickets
CREATE DATABASE IF NOT EXISTS helpdesk_tickets;
USE helpdesk_tickets;

CREATE TABLE helpdesk_tickets.ticket_records (
  `ticket_id` INT COMMENT 'Unique ticket number',
  `reporter_id` INT COMMENT 'Reporting user ID',
  `reporter_name` STRING COMMENT 'Reporter name',
  `reporter_email` STRING COMMENT 'Reporter email',
  `assigned_to` INT COMMENT 'Assigned technician ID',
  `category` STRING COMMENT 'Ticket category',
  `priority` STRING COMMENT 'Low Medium High Critical',
  `status` STRING COMMENT 'Open InProgress Resolved Closed',
  `subject` STRING COMMENT 'Ticket subject',
  `description` STRING COMMENT 'Issue description',
  `created_date` TIMESTAMP COMMENT 'Creation time',
  `resolved_date` TIMESTAMP COMMENT 'Resolution time'
);

CREATE TABLE helpdesk_tickets.sla_metrics (
  `metric_id` INT COMMENT 'Metric record ID',
  `ticket_id` INT COMMENT 'Ticket reference',
  `sla_level` STRING COMMENT 'Gold Silver Bronze',
  `response_due` TIMESTAMP COMMENT 'Required response time',
  `resolution_due` TIMESTAMP COMMENT 'Required resolution time',
  `first_response_at` TIMESTAMP COMMENT 'First response time',
  `resolved_at` TIMESTAMP COMMENT 'Resolution time',
  `met_sla` BOOLEAN COMMENT 'SLA met flag'
);

-- Database: development_teams
CREATE DATABASE IF NOT EXISTS development_teams;
USE development_teams;

CREATE TABLE development_teams.developer_profiles (
  `developer_id` INT COMMENT 'Developer ID',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `email` STRING COMMENT 'Work email',
  `team_name` STRING COMMENT 'Team name',
  `role` STRING COMMENT 'Engineer Lead Manager',
  `primary_language` STRING COMMENT 'Main language',
  `years_experience` INT COMMENT 'Years coding',
  `hire_date` DATE COMMENT 'Start date',
  `is_active` BOOLEAN COMMENT 'Active flag'
);

CREATE TABLE development_teams.project_assignments (
  `assignment_id` INT COMMENT 'Assignment ID',
  `developer_id` INT COMMENT 'Developer reference',
  `project_name` STRING COMMENT 'Project name',
  `role_on_project` STRING COMMENT 'Dev QA Lead',
  `estimated_hours` INT COMMENT 'Estimated effort',
  `actual_hours` INT COMMENT 'Hours spent',
  `status` STRING COMMENT 'Active Completed OnHold'
);