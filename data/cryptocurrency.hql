-- =============================================================================
-- Domain: Cryptocurrency
-- =============================================================================

-- Database: wallet_management
CREATE DATABASE IF NOT EXISTS wallet_management;
USE wallet_management;

CREATE TABLE wallet_management.wallet_addresses (
  `wallet_id` INT COMMENT 'Wallet ID',
  `owner_name` STRING COMMENT 'Owner name',
  `owner_email` STRING COMMENT 'Email address',
  `wallet_address` STRING COMMENT 'Blockchain address',
  `wallet_type` STRING COMMENT 'Hot Cold Institutional',
  `crypto_currency` STRING COMMENT 'BTC ETH SOL',
  `balance` DECIMAL(18,8) COMMENT 'Balance',
  `created_date` TIMESTAMP COMMENT 'Creation date',
  `last_activity` TIMESTAMP COMMENT 'Last transaction',
  `is_active` BOOLEAN COMMENT 'Active flag',
  `risk_score` INT COMMENT 'Risk assessment 1-100'
);

CREATE TABLE wallet_management.transaction_history (
  `tx_id` INT COMMENT 'Transaction ID',
  `wallet_id` INT COMMENT 'Wallet reference',
  `tx_hash` STRING COMMENT 'Transaction hash',
  `direction` STRING COMMENT 'Inbound Outbound',
  `counterparty_address` STRING COMMENT 'Other party',
  `amount` DECIMAL(18,8) COMMENT 'Amount transferred',
  `fees_paid` DECIMAL(18,8) COMMENT 'Network fees',
  `timestamp` TIMESTAMP COMMENT 'Transaction time',
  `confirmations` INT COMMENT 'Block confirmations',
  `status` STRING COMMENT 'Pending Confirmed Failed'
);

-- Database: exchange_operations
CREATE DATABASE IF NOT EXISTS exchange_operations;
USE exchange_operations;

CREATE TABLE exchange_operations.trading_pairs (
  `pair_id` INT COMMENT 'Trading pair ID',
  `base_currency` STRING COMMENT 'Base coin',
  `quote_currency` STRING COMMENT 'Quote coin',
  `current_price` DECIMAL(18,8) COMMENT 'Current price',
  `volume_24h` DECIMAL(18,2) COMMENT '24h volume',
  `high_24h` DECIMAL(18,8) COMMENT '24h high',
  `low_24h` DECIMAL(18,8) COMMENT '24h low',
  `change_24h` DECIMAL(8,2) COMMENT '24h change pct',
  `last_updated` TIMESTAMP COMMENT 'Last price update'
);

CREATE TABLE exchange_operations.order_book (
  `order_id` INT COMMENT 'Order ID',
  `trading_pair` STRING COMMENT 'Pair traded',
  `order_type` STRING COMMENT 'Limit Market Stop',
  `side` STRING COMMENT 'Buy Sell',
  `price` DECIMAL(18,8) COMMENT 'Limit price',
  `quantity` DECIMAL(18,8) COMMENT 'Amount',
  `filled_quantity` DECIMAL(18,8) COMMENT 'Amount filled',
  `order_status` STRING COMMENT 'Open Filled Cancelled',
  `created_time` TIMESTAMP COMMENT 'Order time'
);

CREATE TABLE exchange_operations.user_accounts_crypto (
  `user_id` INT COMMENT 'User ID',
  `username` STRING COMMENT 'Username',
  `email` STRING COMMENT 'Email',
  `kyc_level` INT COMMENT 'KYC verification level',
  `country` STRING COMMENT 'Country',
  `deposit_enabled` BOOLEAN COMMENT 'Can deposit',
  `withdrawal_enabled` BOOLEAN COMMENT 'Can withdraw',
  `trading_enabled` BOOLEAN COMMENT 'Can trade',
  `registered_date` TIMESTAMP COMMENT 'Signup date',
  `is_verified` BOOLEAN COMMENT 'Verified status'
);