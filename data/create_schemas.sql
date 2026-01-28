-- =============================================================================
-- Synthetic Hive Table Schema Generation Script
-- Purpose: To create 99 realistic and fully commented table schemas
-- in Hive for testing the Proactive Data Governance Platform.
-- =============================================================================

-- =============================================================================
-- DOMAIN: Human Resources (HR) - High concentration of PII
-- =============================================================================

CREATE TABLE `hr_employees_master` (
  `employee_id` INT COMMENT 'Unique identifier for the employee',
  `full_name` STRING COMMENT 'Employee full name',
  `ssn` STRING COMMENT 'Social Security Number',
  `date_of_birth` DATE COMMENT 'Employee date of birth',
  `home_address` STRING COMMENT 'Employee home street address',
  `phone_number` STRING COMMENT 'Employee contact phone number',
  `hire_date` DATE COMMENT 'Date the employee was hired',
  `department` STRING COMMENT 'Name of the employee department',
  `salary` DECIMAL(12, 2) COMMENT 'Employee annual salary'
) COMMENT 'Master table for all active employees.';

CREATE TABLE `hr_employees_terminated_2023` (
  `employee_id` INT COMMENT 'Unique identifier for the employee',
  `full_name` STRING COMMENT 'Employee full name',
  `ssn` STRING COMMENT 'Social Security Number',
  `termination_date` DATE COMMENT 'Date of employment termination',
  `last_department` STRING COMMENT 'Final department of the employee'
) COMMENT 'Record of employees terminated in 2023.';

CREATE TABLE `hr_departments` (
  `department_id` INT COMMENT 'Unique department identifier',
  `department_name` STRING COMMENT 'Name of the department',
  `manager_id` INT COMMENT 'Employee ID of the department manager',
  `cost_center` STRING COMMENT 'Associated cost center code'
) COMMENT 'List of all company departments.';

CREATE TABLE `hr_payroll_history_q3` (
  `payroll_run_id` STRING COMMENT 'Unique ID for the payroll run',
  `employee_id` INT COMMENT 'Identifier for the employee',
  `pay_date` DATE COMMENT 'Date the payment was issued',
  `gross_amount` DECIMAL(10, 2) COMMENT 'Gross pay amount',
  `net_amount` DECIMAL(10, 2) COMMENT 'Net pay amount',
  `bank_account_number` STRING COMMENT 'Employee bank account for direct deposit'
) COMMENT 'Payroll records for Q3.';

CREATE TABLE `hr_performance_reviews_2023` (
  `review_id` INT COMMENT 'Unique ID for the performance review',
  `employee_id` INT COMMENT 'ID of the employee being reviewed',
  `reviewer_id` INT COMMENT 'ID of the reviewing manager',
  `review_date` DATE COMMENT 'Date of the review meeting',
  `rating` INT COMMENT 'Performance rating from 1 to 5',
  `review_notes` STRING COMMENT 'Confidential notes from the review'
) COMMENT 'Performance reviews conducted in 2023.';

CREATE TABLE `hr_applicants_engineering` (
  `applicant_id` STRING COMMENT 'Unique ID for the applicant',
  `full_name` STRING COMMENT 'Applicant full name',
  `email_address` STRING COMMENT 'Applicant contact email',
  `phone_number` STRING COMMENT 'Applicant contact phone',
  `application_date` DATE COMMENT 'Date of application submission',
  `resume_text` STRING COMMENT 'Full text of the applicant resume'
) COMMENT 'Applicants for engineering positions.';

CREATE TABLE `hr_benefits_enrollment` (
  `employee_id` INT COMMENT 'ID of the enrolling employee',
  `plan_name` STRING COMMENT 'Name of the selected benefit plan',
  `election_date` DATE COMMENT 'Date of plan election'
) COMMENT 'Benefit plan enrollments.';

CREATE TABLE `hr_emergency_contacts` (
  `employee_id` INT COMMENT 'ID of the employee',
  `contact_name` STRING COMMENT 'Full name of the emergency contact',
  `contact_phone` STRING COMMENT 'Phone number of the emergency contact'
) COMMENT 'Employee emergency contacts.';

CREATE TABLE `hr_time_off_requests` (
  `request_id` INT COMMENT 'Unique request ID',
  `employee_id` INT COMMENT 'ID of the requesting employee',
  `start_date` DATE COMMENT 'Start date of leave',
  `end_date` DATE COMMENT 'End date of leave'
) COMMENT 'Time off requests.';

CREATE TABLE `hr_compensation_master` (
  `employee_id` INT COMMENT 'Unique employee ID',
  `base_salary` DECIMAL(12,2) COMMENT 'Annual base salary',
  `bonus_potential` DECIMAL(10,2) COMMENT 'Potential annual bonus amount'
) COMMENT 'Master compensation data.';

CREATE TABLE `hr_job_postings_open` (
  `posting_id` INT COMMENT 'Unique ID for the job posting',
  `job_title` STRING COMMENT 'Title of the open position',
  `department` STRING COMMENT 'Hiring department'
) COMMENT 'Open job postings.';

CREATE TABLE `hr_candidate_interviews` (
  `interview_id` INT COMMENT 'Unique interview ID',
  `applicant_id` STRING COMMENT 'ID of the applicant',
  `interviewer_name` STRING COMMENT 'Name of the interviewer'
) COMMENT 'Interview schedule.';

CREATE TABLE `hr_employee_training_records` (
  `employee_id` INT COMMENT 'ID of the employee',
  `course_name` STRING COMMENT 'Name of the completed course',
  `completion_date` DATE COMMENT 'Date of course completion'
) COMMENT 'Training records.';

CREATE TABLE `hr_workplace_incident_reports` (
  `report_id` STRING COMMENT 'Unique report ID',
  `incident_date` DATE COMMENT 'Date of the incident',
  `description` STRING COMMENT 'Description of the incident'
) COMMENT 'Incident reports.';

CREATE TABLE `hr_employee_promotions` (
  `employee_id` INT COMMENT 'ID of the promoted employee',
  `new_title` STRING COMMENT 'The new job title',
  `promotion_date` DATE COMMENT 'Date the promotion is effective'
) COMMENT 'Record of promotions.';

CREATE TABLE `hr_headcount_by_dept` (
  `department` STRING COMMENT 'Name of the department',
  `employee_count` INT COMMENT 'Number of employees in the department',
  `report_date` DATE COMMENT 'Date of the report'
) COMMENT 'Headcount report.';

CREATE TABLE `hr_exit_interviews` (
  `employee_id` INT COMMENT 'ID of the departing employee',
  `interview_notes` STRING COMMENT 'Feedback from the exit interview'
) COMMENT 'Exit interview feedback.';

CREATE TABLE `hr_recruiting_pipeline` (
  `applicant_id` STRING COMMENT 'ID of the applicant',
  `application_status` STRING COMMENT 'Current stage in the recruiting pipeline'
) COMMENT 'Recruiting status.';

CREATE TABLE `hr_visa_sponsorships` (
  `employee_id` INT COMMENT 'ID of the sponsored employee',
  `visa_type` STRING COMMENT 'Type of work visa',
  `expiry_date` DATE COMMENT 'Expiration date of the visa'
) COMMENT 'Visa sponsorship details.';

CREATE TABLE `hr_diversity_report_anon` (
  `department` STRING COMMENT 'Name of the department',
  `ethnicity` STRING COMMENT 'Anonymized ethnicity category',
  `gender` STRING COMMENT 'Anonymized gender category'
) COMMENT 'Anonymized diversity data.';


-- =============================================================================
-- DOMAIN: Sales & Marketing - Mix of PII and transactional data
-- =============================================================================

CREATE TABLE `sales_customers_master` (
  `customer_id` INT COMMENT 'Unique identifier for the customer',
  `first_name` STRING COMMENT 'Customer first name',
  `last_name` STRING COMMENT 'Customer last name',
  `email_address` STRING COMMENT 'Customer primary email address',
  `street_address` STRING COMMENT 'Customer mailing address',
  `city` STRING COMMENT 'Customer city',
  `state` STRING COMMENT 'Customer state',
  `zip_code` STRING COMMENT 'Customer zip code',
  `signup_date` DATE COMMENT 'Date the customer created an account'
) COMMENT 'Master list of all customers.';

CREATE TABLE `sales_transactions_2023_q4` (
  `transaction_id` STRING COMMENT 'Unique identifier for the sale transaction',
  `customer_id` INT COMMENT 'ID of the purchasing customer',
  `product_id` INT COMMENT 'ID of the product purchased',
  `sale_amount` DECIMAL(10, 2) COMMENT 'Total amount of the sale',
  `transaction_date` TIMESTAMP COMMENT 'Date and time of the transaction',
  `store_id` INT COMMENT 'ID of the store where the sale occurred'
) COMMENT 'Sales transactions from the fourth quarter of 2023.';

CREATE TABLE `sales_products_catalog` (
  `product_id` INT COMMENT 'Unique identifier for the product',
  `product_name` STRING COMMENT 'Name of the product',
  `product_category` STRING COMMENT 'Category the product belongs to',
  `unit_price` DECIMAL(8, 2) COMMENT 'Price per unit of the product',
  `is_discontinued` BOOLEAN COMMENT 'Flag for discontinued products'
) COMMENT 'Catalog of all products for sale.';

CREATE TABLE `marketing_campaigns_active` (
  `campaign_id` STRING COMMENT 'Unique ID for the marketing campaign',
  `campaign_name` STRING COMMENT 'Name of the campaign',
  `start_date` DATE COMMENT 'Campaign start date',
  `end_date` DATE COMMENT 'Campaign end date',
  `budget` DECIMAL(12, 2) COMMENT 'Total budget for the campaign',
  `target_audience` STRING COMMENT 'Description of the target audience'
) COMMENT 'List of currently active marketing campaigns.';

CREATE TABLE `marketing_email_opens_raw` (
  `email_open_id` STRING COMMENT 'Unique event ID',
  `campaign_id` STRING COMMENT 'ID of the associated campaign',
  `customer_email` STRING COMMENT 'Email address of the customer who opened the email',
  `open_timestamp` TIMESTAMP COMMENT 'Timestamp of the open event'
) COMMENT 'Raw event stream of email open events.';

CREATE TABLE `sales_transactions_2024_q1` (
  `transaction_id` STRING COMMENT 'Unique transaction ID',
  `customer_id` INT COMMENT 'ID of the purchasing customer',
  `sale_amount` DECIMAL(10,2) COMMENT 'Total amount of the sale'
) COMMENT 'Sales for Q1 2024.';

CREATE TABLE `sales_regions` (
  `region_id` INT COMMENT 'Unique region ID',
  `region_name` STRING COMMENT 'Name of the sales region'
) COMMENT 'Sales regions.';

CREATE TABLE `sales_quarterly_goals` (
  `quarter` STRING COMMENT 'Fiscal quarter',
  `revenue_goal` DECIMAL(15,2) COMMENT 'The revenue target for the quarter'
) COMMENT 'Sales goals.';

CREATE TABLE `sales_returns` (
  `return_id` STRING COMMENT 'Unique ID for the return',
  `transaction_id` STRING COMMENT 'Original transaction ID',
  `reason` STRING COMMENT 'Reason for the return'
) COMMENT 'Product returns.';

CREATE TABLE `marketing_leads_raw` (
  `lead_id` STRING COMMENT 'Unique lead ID',
  `email` STRING COMMENT 'Email address of the lead',
  `source` STRING COMMENT 'Source of the lead (e.g., Web, Conference)'
) COMMENT 'Raw marketing leads.';

CREATE TABLE `marketing_customer_segments` (
  `customer_id` INT COMMENT 'ID of the customer',
  `segment_name` STRING COMMENT 'Name of the assigned segment'
) COMMENT 'Customer segmentation.';

CREATE TABLE `marketing_ad_spend` (
  `campaign_id` STRING COMMENT 'ID of the campaign',
  `platform` STRING COMMENT 'Advertising platform (e.g., Google, Facebook)',
  `spend` DECIMAL(10,2) COMMENT 'Amount spent'
) COMMENT 'Ad spend by platform.';

CREATE TABLE `marketing_web_sessions` (
  `session_id` STRING COMMENT 'Unique session ID',
  `ip_address` STRING COMMENT 'IP address of the visitor',
  `pages_viewed` INT COMMENT 'Number of pages viewed in the session'
) COMMENT 'Web session logs.';

CREATE TABLE `sales_store_master` (
  `store_id` INT COMMENT 'Unique store ID',
  `store_address` STRING COMMENT 'Physical address of the store',
  `store_manager` STRING COMMENT 'Name of the store manager'
) COMMENT 'Master list of stores.';

CREATE TABLE `sales_product_inventory` (
  `product_id` INT COMMENT 'ID of the product',
  `store_id` INT COMMENT 'ID of the store',
  `quantity` INT COMMENT 'Quantity on hand'
) COMMENT 'Product inventory levels.';

CREATE TABLE `marketing_social_media_followers` (
  `platform` STRING COMMENT 'Name of the social media platform',
  `follower_count` INT COMMENT 'Total follower count'
) COMMENT 'Social media stats.';

CREATE TABLE `sales_customer_feedback` (
  `customer_id` INT COMMENT 'ID of the customer',
  `feedback_text` STRING COMMENT 'Text of the customer feedback'
) COMMENT 'Customer survey feedback.';

CREATE TABLE `marketing_coupon_codes` (
  `coupon_code` STRING COMMENT 'The coupon code string',
  `discount_percent` INT COMMENT 'Percentage discount offered'
) COMMENT 'Marketing coupon codes.';

CREATE TABLE `sales_commissions` (
  `salesperson_id` INT COMMENT 'ID of the salesperson',
  `transaction_id` STRING COMMENT 'Associated transaction ID',
  `commission_amount` DECIMAL(8,2) COMMENT 'Commission earned'
) COMMENT 'Sales commissions.';

CREATE TABLE `marketing_seo_keywords` (
  `keyword` STRING COMMENT 'The target keyword',
  `rank` INT COMMENT 'Current search engine rank'
) COMMENT 'SEO keyword performance.';

CREATE TABLE `sales_customer_support_tickets` (
  `ticket_id` STRING COMMENT 'Unique support ticket ID',
  `customer_email` STRING COMMENT 'Email of the customer',
  `issue` STRING COMMENT 'Description of the issue'
) COMMENT 'Customer support tickets.';

CREATE TABLE `marketing_landing_page_performance` (
  `page_url` STRING COMMENT 'URL of the landing page',
  `conversion_rate` FLOAT COMMENT 'Conversion rate of the page'
) COMMENT 'Landing page stats.';

CREATE TABLE `sales_forecast_monthly` (
  `month` STRING COMMENT 'The month of the forecast',
  `projected_sales` DECIMAL(15,2) COMMENT 'Projected sales revenue'
) COMMENT 'Monthly sales forecast.';

CREATE TABLE `marketing_competitor_analysis` (
  `competitor_name` STRING COMMENT 'Name of the competitor',
  `notes` STRING COMMENT 'Analysis notes'
) COMMENT 'Competitor research.';

CREATE TABLE `sales_channel_performance` (
  `channel` STRING COMMENT 'Sales channel (e.g., Online, Retail)',
  `revenue` DECIMAL(15,2) COMMENT 'Revenue from the channel'
) COMMENT 'Sales by channel.';

-- =============================================================================
-- DOMAIN: Finance - Sensitive financial data
-- =============================================================================

CREATE TABLE `finance_invoices_payable` (
  `invoice_id` STRING COMMENT 'Unique invoice identifier',
  `vendor_name` STRING COMMENT 'Name of the vendor or supplier',
  `invoice_amount` DECIMAL(10, 2) COMMENT 'Total amount of the invoice',
  `due_date` DATE COMMENT 'Date the payment is due',
  `payment_status` STRING COMMENT 'Current status of the payment (e.g., Paid, Unpaid)'
) COMMENT 'Invoices due for payment.';

CREATE TABLE `finance_expense_reports` (
  `report_id` STRING COMMENT 'Unique ID for the expense report',
  `employee_id` INT COMMENT 'ID of the submitting employee',
  `total_amount` DECIMAL(10, 2) COMMENT 'Total amount of the expenses',
  `submission_date` DATE COMMENT 'Date the report was submitted'
) COMMENT 'Employee expense reports.';

CREATE TABLE `finance_chart_of_accounts` (
  `account_id` INT COMMENT 'Unique account ID',
  `account_name` STRING COMMENT 'Name of the general ledger account',
  `account_type` STRING COMMENT 'Type of account (e.g., Asset, Liability)'
) COMMENT 'The company chart of accounts.';

CREATE TABLE `finance_quarterly_revenue` (
  `quarter` STRING COMMENT 'Fiscal quarter (e.g., 2023-Q4)',
  `revenue` DECIMAL(15, 2) COMMENT 'Total revenue for the quarter',
  `ebitda` DECIMAL(15, 2) COMMENT 'Earnings before interest, taxes, depreciation, and amortization'
) COMMENT 'Official quarterly revenue numbers.';

CREATE TABLE `finance_accounts_receivable` (
  `customer_id` INT COMMENT 'ID of the customer',
  `outstanding_balance` DECIMAL(10,2) COMMENT 'Money owed by the customer'
) COMMENT 'Money owed to the company.';

CREATE TABLE `finance_fixed_assets` (
  `asset_id` STRING COMMENT 'Unique asset ID',
  `description` STRING COMMENT 'Description of the asset',
  `purchase_date` DATE COMMENT 'Date the asset was purchased'
) COMMENT 'Company fixed assets.';

CREATE TABLE `finance_budget_vs_actuals` (
  `department` STRING COMMENT 'Name of the department',
  `budget` DECIMAL(12,2) COMMENT 'Budgeted amount',
  `actual` DECIMAL(12,2) COMMENT 'Actual amount spent'
) COMMENT 'Budget variance report.';

CREATE TABLE `finance_tax_payments_2023` (
  `payment_id` STRING COMMENT 'Unique payment ID',
  `tax_authority` STRING COMMENT 'Name of the tax authority',
  `amount` DECIMAL(12,2) COMMENT 'Amount paid'
) COMMENT 'Tax payments.';

CREATE TABLE `finance_investment_portfolio` (
  `investment_id` STRING COMMENT 'Unique investment ID',
  `value` DECIMAL(15,2) COMMENT 'Current market value'
) COMMENT 'Company investments.';

CREATE TABLE `finance_cash_flow_statement` (
  `statement_date` DATE COMMENT 'Date of the statement',
  `cash_flow_from_ops` DECIMAL(15,2) COMMENT 'Cash flow from operations'
) COMMENT 'Cash flow.';

CREATE TABLE `finance_profit_and_loss` (
  `month` STRING COMMENT 'Month of the report',
  `net_income` DECIMAL(15,2) COMMENT 'Net income for the month'
) COMMENT 'P&L statement.';

CREATE TABLE `finance_audit_log` (
  `event_id` STRING COMMENT 'Unique event ID',
  `user` STRING COMMENT 'User who performed the action',
  `action` STRING COMMENT 'Description of the action'
) COMMENT 'Internal audit log.';

CREATE TABLE `finance_vendor_master` (
  `vendor_id` INT COMMENT 'Unique vendor ID',
  `vendor_name` STRING COMMENT 'Name of the vendor',
  `tax_id` STRING COMMENT 'Vendor tax identification number'
) COMMENT 'Master vendor list.';

CREATE TABLE `finance_wire_transfers` (
  `transfer_id` STRING COMMENT 'Unique transfer ID',
  `recipient_bank` STRING COMMENT 'Name of the recipient bank',
  `amount` DECIMAL(12,2) COMMENT 'Amount transferred'
) COMMENT 'Wire transfer records.';

CREATE TABLE `finance_shareholder_records` (
  `shareholder_id` INT COMMENT 'Unique shareholder ID',
  `name` STRING COMMENT 'Name of the shareholder',
  `shares_owned` INT COMMENT 'Number of shares owned'
) COMMENT 'Shareholder information.';

-- =============================================================================
-- DOMAIN: Logistics & Operations - Mostly non-PII, but with some PII
-- =============================================================================

CREATE TABLE `logistics_shipments` (
  `shipment_id` STRING COMMENT 'Unique identifier for the shipment',
  `order_id` STRING COMMENT 'The sales order associated with the shipment',
  `shipping_address` STRING COMMENT 'Full destination address for the shipment',
  `carrier` STRING COMMENT 'The shipping carrier (e.g., FedEx, UPS)',
  `tracking_number` STRING COMMENT 'The tracking number for the shipment',
  `status` STRING COMMENT 'Current status of the shipment (e.g., In Transit, Delivered)'
) COMMENT 'Records of all outbound shipments.';

CREATE TABLE `logistics_warehouse_inventory` (
  `product_id` INT COMMENT 'ID of the product',
  `warehouse_id` INT COMMENT 'ID of the warehouse',
  `quantity_on_hand` INT COMMENT 'Current number of units in stock'
) COMMENT 'Inventory levels at each warehouse.';

CREATE TABLE `operations_server_logs` (
  `log_id` STRING COMMENT 'Unique log entry ID',
  `timestamp` TIMESTAMP COMMENT 'Timestamp of the log event',
  `server_ip` STRING COMMENT 'IP address of the server generating the log',
  `user_ip_address` STRING COMMENT 'IP address of the connecting user',
  `event_message` STRING COMMENT 'The log message content'
) COMMENT 'Raw logs from production servers.';

CREATE TABLE `logistics_warehouses` (
  `warehouse_id` INT COMMENT 'Unique warehouse ID',
  `location` STRING COMMENT 'Physical location of the warehouse'
) COMMENT 'Warehouse locations.';

CREATE TABLE `logistics_vehicle_fleet` (
  `vehicle_id` STRING COMMENT 'Unique vehicle ID',
  `license_plate` STRING COMMENT 'Vehicle license plate number',
  `status` STRING COMMENT 'Current status of the vehicle'
) COMMENT 'Company vehicle fleet.';

CREATE TABLE `logistics_shipping_routes` (
  `route_id` INT COMMENT 'Unique route ID',
  `origin` STRING COMMENT 'Origin point of the route',
  `destination` STRING COMMENT 'Destination point of the route'
) COMMENT 'Standard shipping routes.';

CREATE TABLE `operations_data_center_metrics` (
  `dc_id` INT COMMENT 'Data center ID',
  `power_usage` FLOAT COMMENT 'Power usage in kWh'
) COMMENT 'Data center metrics.';

CREATE TABLE `operations_application_errors` (
  `error_id` STRING COMMENT 'Unique error ID',
  `error_message` STRING COMMENT 'The error message text'
) COMMENT 'Application error logs.';

CREATE TABLE `operations_service_uptime` (
  `service_name` STRING COMMENT 'Name of the service',
  `uptime_percent` FLOAT COMMENT 'Uptime percentage for the period'
) COMMENT 'Service uptime report.';

CREATE TABLE `logistics_supplier_master` (
  `supplier_id` INT COMMENT 'Unique supplier ID',
  `supplier_name` STRING COMMENT 'Name of the supplier'
) COMMENT 'Master list of suppliers.';

CREATE TABLE `logistics_purchase_orders` (
  `po_id` STRING COMMENT 'Unique purchase order ID',
  `supplier_id` INT COMMENT 'ID of the supplier',
  `order_date` DATE COMMENT 'Date the order was placed'
) COMMENT 'Purchase orders.';

CREATE TABLE `operations_database_backups` (
  `db_name` STRING COMMENT 'Name of the database',
  `backup_timestamp` TIMESTAMP COMMENT 'Timestamp of the backup',
  `status` STRING COMMENT 'Status of the backup'
) COMMENT 'DB backup status.';

CREATE TABLE `operations_api_usage_logs` (
  `api_key` STRING COMMENT 'The API key used',
  `request_count` INT COMMENT 'Number of requests made'
) COMMENT 'API usage tracking.';

CREATE TABLE `logistics_customs_declarations` (
  `declaration_id` STRING COMMENT 'Unique declaration ID',
  `contents` STRING COMMENT 'Description of the contents'
) COMMENT 'Customs declarations.';

CREATE TABLE `logistics_return_to_sender` (
  `tracking_number` STRING COMMENT 'Tracking number of the package',
  `return_reason` STRING COMMENT 'Reason for the return'
) COMMENT 'RTS packages.';

CREATE TABLE `operations_user_login_history` (
  `user_id` INT COMMENT 'ID of the user',
  `login_timestamp` TIMESTAMP COMMENT 'Timestamp of the login event',
  `ip_address` STRING COMMENT 'IP address of the login'
) COMMENT 'User login history.';

CREATE TABLE `operations_ci_cd_pipeline_runs` (
  `run_id` STRING COMMENT 'Unique ID for the pipeline run',
  `status` STRING COMMENT 'Status of the run (e.g., Success, Failed)'
) COMMENT 'CI/CD pipeline logs.';

CREATE TABLE `logistics_freight_costs` (
  `shipment_id` STRING COMMENT 'ID of the shipment',
  `cost` DECIMAL(8,2) COMMENT 'Cost of the freight'
) COMMENT 'Freight cost analysis.';

CREATE TABLE `operations_help_desk_tickets` (
  `ticket_id` INT COMMENT 'Unique ticket ID',
  `employee_name` STRING COMMENT 'Name of the employee',
  `issue` STRING COMMENT 'Description of the issue'
) COMMENT 'IT help desk tickets.';

CREATE TABLE `operations_network_traffic` (
  `source_ip` STRING COMMENT 'Source IP address',
  `dest_ip` STRING COMMENT 'Destination IP address',
  `bytes` BIGINT COMMENT 'Bytes transferred'
) COMMENT 'Network traffic logs.';

-- =============================================================================
-- DOMAIN: Product Development & Research - Mix of technical and user data
-- =============================================================================

CREATE TABLE `product_features_master` (
  `feature_id` INT COMMENT 'Unique identifier for the product feature',
  `feature_name` STRING COMMENT 'Short name of the feature',
  `description` STRING COMMENT 'Detailed description of the feature functionality',
  `status` STRING COMMENT 'Current development status (e.g., Inception, Development, Released)',
  `release_version` STRING COMMENT 'Product version in which the feature was released'
) COMMENT 'Master list of all product features.';

CREATE TABLE `product_user_research_interviews` (
  `interview_id` STRING COMMENT 'Unique ID for the research interview session',
  `participant_email` STRING COMMENT 'Email of the participating user',
  `interview_date` DATE COMMENT 'Date of the interview',
  `transcript` STRING COMMENT 'Full text transcript of the interview session',
  `researcher_name` STRING COMMENT 'Name of the researcher who conducted the interview'
) COMMENT 'Transcripts from user research interviews.';

CREATE TABLE `product_beta_tester_list` (
  `tester_id` INT COMMENT 'Unique ID for the beta tester',
  `full_name` STRING COMMENT 'Full name of the beta tester',
  `email_address` STRING COMMENT 'Contact email for the beta tester',
  `signed_nda` BOOLEAN COMMENT 'Flag indicating if the NDA is signed',
  `product_area` STRING COMMENT 'Product area they are testing'
) COMMENT 'List of active beta testers.';

CREATE TABLE `product_roadmap_q1_2024` (
  `initiative_id` INT COMMENT 'ID for the roadmap initiative',
  `initiative_name` STRING COMMENT 'Name of the initiative',
  `quarter` STRING COMMENT 'Target quarter for delivery',
  `priority` INT COMMENT 'Priority ranking (1-5)'
) COMMENT 'Product roadmap for Q1 2024.';

CREATE TABLE `research_survey_responses_raw` (
  `response_id` STRING COMMENT 'Unique ID for each survey response',
  `survey_name` STRING COMMENT 'Name of the survey',
  `user_id` INT COMMENT 'ID of the responding user (if known)',
  `response_json` STRING COMMENT 'Full JSON payload of the survey answers'
) COMMENT 'Raw, unprocessed survey responses.';

CREATE TABLE `product_a_b_test_results` (
  `test_name` STRING COMMENT 'Name of the A/B test',
  `variant` STRING COMMENT 'Variant tested (A or B)',
  `conversion_rate` FLOAT COMMENT 'Conversion rate for the variant',
  `sample_size` INT COMMENT 'Number of users in the test group'
) COMMENT 'Results from A/B testing.';

CREATE TABLE `product_bug_reports` (
  `bug_id` INT COMMENT 'Unique bug identifier in the tracking system',
  `reporter_email` STRING COMMENT 'Email of the person who reported the bug',
  `severity` STRING COMMENT 'Severity of the bug (e.g., Critical, High, Medium)',
  `status` STRING COMMENT 'Current status (e.g., Open, In Progress, Closed)'
) COMMENT 'Bug reports from users and QA.';

CREATE TABLE `research_market_analysis` (
  `report_id` INT COMMENT 'ID of the analysis report',
  `competitor_name` STRING COMMENT 'Name of the competitor being analyzed',
  `analysis_summary` STRING COMMENT 'Summary of the findings'
) COMMENT 'Market analysis and competitor research.';

CREATE TABLE `product_sprint_backlog` (
  `sprint_id` STRING COMMENT 'ID of the sprint (e.g., 2024-S01)',
  `ticket_id` STRING COMMENT 'ID of the ticket in the backlog',
  `story_points` INT COMMENT 'Estimated effort in story points'
) COMMENT 'Work items planned for the current sprint.';

CREATE TABLE `product_user_feedback_votes` (
  `feature_request_id` INT COMMENT 'ID of the feature request',
  `user_email` STRING COMMENT 'Email of the user who voted',
  `vote_weight` INT COMMENT 'Weight of the vote (e.g., for enterprise customers)'
) COMMENT 'User votes on new feature requests.';

CREATE TABLE `research_patent_filings` (
  `patent_id` STRING COMMENT 'Official patent filing number',
  `title` STRING COMMENT 'Title of the patent',
  `filing_date` DATE COMMENT 'Date the patent was filed'
) COMMENT 'Record of company patent filings.';

CREATE TABLE `product_api_deprecation_schedule` (
  `api_endpoint` STRING COMMENT 'The API endpoint being deprecated',
  `deprecation_date` DATE COMMENT 'Date the endpoint will be turned off',
  `replacement_endpoint` STRING COMMENT 'The new endpoint to use instead'
) COMMENT 'Schedule for API deprecation.';

CREATE TABLE `product_ui_mockups` (
  `mockup_id` INT COMMENT 'ID of the mockup design',
  `feature_name` STRING COMMENT 'Feature the mockup is for',
  `figma_link` STRING COMMENT 'Link to the design file'
) COMMENT 'Links to UI/UX design mockups.';

CREATE TABLE `research_academic_papers` (
  `paper_id` INT COMMENT 'Internal ID for the paper',
  `title` STRING COMMENT 'Title of the academic paper',
  `authors` STRING COMMENT 'Authors of the paper',
  `publication_year` INT COMMENT 'Year it was published'
) COMMENT 'Library of relevant academic papers.';

CREATE TABLE `product_localization_strings` (
  `string_key` STRING COMMENT 'The key for the string resource',
  `language_code` STRING COMMENT 'Language code (e.g., en-US, fr-FR)',
  `value` STRING COMMENT 'The translated string'
) COMMENT 'Localization strings for the application UI.';

CREATE TABLE `product_release_notes` (
  `version` STRING COMMENT 'The product version number',
  `release_date` DATE COMMENT 'Date of the release',
  `notes` STRING COMMENT 'Text of the release notes'
) COMMENT 'Historical product release notes.';

CREATE TABLE `research_focus_group_participants` (
  `participant_id` INT COMMENT 'Unique ID for the participant',
  `full_name` STRING COMMENT 'Full name of the participant',
  `email` STRING COMMENT 'Contact email of the participant',
  `demographic_segment` STRING COMMENT 'Assigned demographic segment'
) COMMENT 'Participants for market research focus groups.';

CREATE TABLE `product_dependency_licenses` (
  `library_name` STRING COMMENT 'Name of the third-party library',
  `version` STRING COMMENT 'Version of the library',
  `license_type` STRING COMMENT 'Type of software license (e.g., MIT, Apache 2.0)'
) COMMENT 'Licenses of third-party dependencies.';

CREATE TABLE `research_user_personas` (
  `persona_name` STRING COMMENT 'Name of the user persona',
  `description` STRING COMMENT 'Detailed description of the persona'
) COMMENT 'Defined user personas for product development.';

-- =============================================================================
-- Final check
-- =============================================================================
SHOW TABLES;