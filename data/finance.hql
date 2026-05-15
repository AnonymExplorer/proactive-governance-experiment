-- =============================================================================
-- Domain: Finance
-- =============================================================================

-- Database: investment_accounts
CREATE DATABASE IF NOT EXISTS investment_accounts;
USE investment_accounts;

CREATE TABLE investment_accounts.client_portfolios (
  `portfolio_id` INT COMMENT 'Unique portfolio identifier',
  `client_id` INT COMMENT 'Client reference ID',
  `client_name` STRING COMMENT 'Client full name',
  `client_ssn` STRING COMMENT 'Client Social Security Number',
  `client_email` STRING COMMENT 'Client email address',
  `advisor_id` INT COMMENT 'Assigned advisor ID',
  `account_opened_date` DATE COMMENT 'Account creation date',
  `account_type` STRING COMMENT 'Type of investment account',
  `risk_tolerance` STRING COMMENT 'Client risk tolerance level',
  `current_balance` DECIMAL(15,2) COMMENT 'Current account balance',
  `total_contributions` DECIMAL(15,2) COMMENT 'Total money contributed',
  `total_withdrawals` DECIMAL(15,2) COMMENT 'Total money withdrawn'
);

CREATE TABLE investment_accounts.trade_execution (
  `trade_id` STRING COMMENT 'Unique trade identifier',
  `portfolio_id` INT COMMENT 'Portfolio reference',
  `security_symbol` STRING COMMENT 'Ticker symbol',
  `security_name` STRING COMMENT 'Security description',
  `trade_date` TIMESTAMP COMMENT 'Date and time of trade',
  `transaction_type` STRING COMMENT 'Buy or Sell',
  `quantity` INT COMMENT 'Number of shares',
  `price_per_share` DECIMAL(10,2) COMMENT 'Execution price',
  `commission` DECIMAL(8,2) COMMENT 'Commission charged',
  `total_amount` DECIMAL(12,2) COMMENT 'Total transaction amount',
  `trader_id` INT COMMENT 'Trader who executed',
  `execution_venue` STRING COMMENT 'Exchange or venue'
);

CREATE TABLE investment_accounts.dividend_payments (
  `payment_id` INT COMMENT 'Dividend payment ID',
  `portfolio_id` INT COMMENT 'Portfolio reference',
  `payment_date` DATE COMMENT 'Payment date',
  `dividend_per_share` DECIMAL(8,4) COMMENT 'Dividend per share',
  `total_amount` DECIMAL(12,2) COMMENT 'Total payment',
  `reinvestment_flag` BOOLEAN COMMENT 'Reinvested flag'
);

-- Database: corporate_accounting
CREATE DATABASE IF NOT EXISTS corporate_accounting;
USE corporate_accounting;

CREATE TABLE corporate_accounting.general_ledger (
  `entry_id` INT COMMENT 'Unique ledger entry ID',
  `account_number` INT COMMENT 'General ledger account number',
  `account_name` STRING COMMENT 'Account name',
  `account_type` STRING COMMENT 'Asset Liability Equity Revenue Expense',
  `transaction_date` DATE COMMENT 'Date of transaction',
  `debit_amount` DECIMAL(12,2) COMMENT 'Debit amount',
  `credit_amount` DECIMAL(12,2) COMMENT 'Credit amount',
  `description` STRING COMMENT 'Transaction description',
  `journal_entry_id` STRING COMMENT 'Journal entry reference',
  `posted_by` INT COMMENT 'User who posted',
  `department_code` STRING COMMENT 'Department code',
  `project_code` STRING COMMENT 'Project code if applicable',
  `approval_status` STRING COMMENT 'Pending Approved Rejected'
);

CREATE TABLE corporate_accounting.accounts_payable (
  `invoice_id` STRING COMMENT 'Unique invoice number',
  `vendor_id` INT COMMENT 'Vendor reference',
  `vendor_name` STRING COMMENT 'Vendor company name',
  `vendor_tax_id` STRING COMMENT 'Vendor tax identification',
  `invoice_date` DATE COMMENT 'Invoice date',
  `due_date` DATE COMMENT 'Payment due date',
  `invoice_amount` DECIMAL(12,2) COMMENT 'Invoice total',
  `amount_paid` DECIMAL(12,2) COMMENT 'Amount paid so far',
  `payment_terms` STRING COMMENT 'Payment terms Net30 Net60',
  `payment_method` STRING COMMENT 'Check Wire ACH',
  `check_number` STRING COMMENT 'Check number if applicable',
  `status` STRING COMMENT 'Open Paid Overdue'
);

-- Database: regulatory_reporting
CREATE DATABASE IF NOT EXISTS regulatory_reporting;
USE regulatory_reporting;

CREATE TABLE regulatory_reporting.sec_filings (
  `filing_id` INT COMMENT 'SEC filing ID',
  `company_name` STRING COMMENT 'Company name',
  `ticker_symbol` STRING COMMENT 'Stock ticker',
  `form_type` STRING COMMENT '10-K 10-Q 8-K etc',
  `fiscal_year` INT COMMENT 'Fiscal year',
  `fiscal_quarter` INT COMMENT 'Fiscal quarter',
  `filing_date` DATE COMMENT 'Date filed',
  `revenue` DECIMAL(15,2) COMMENT 'Reported revenue',
  `net_income` DECIMAL(15,2) COMMENT 'Net income reported',
  `total_assets` DECIMAL(15,2) COMMENT 'Total assets',
  `filed_by_user` INT COMMENT 'User who filed'
);

CREATE TABLE regulatory_reporting.audit_records (
  `audit_id` INT COMMENT 'Audit entry ID',
  `user_id` INT COMMENT 'User who acted',
  `action_type` STRING COMMENT 'Create Read Update Delete',
  `table_name` STRING COMMENT 'Table name',
  `record_id` INT COMMENT 'Record affected',
  `ip_address` STRING COMMENT 'User IP address',
  `timestamp` TIMESTAMP COMMENT 'Action time',
  `description` STRING COMMENT 'Action description'
);