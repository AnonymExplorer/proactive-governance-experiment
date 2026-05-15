-- =============================================================================
-- Domain: Social Media
-- =============================================================================

-- Database: user_profiles
CREATE DATABASE IF NOT EXISTS user_profiles;
USE user_profiles;

CREATE TABLE user_profiles.account_holder (
  `user_id` INT COMMENT 'User ID',
  `username` STRING COMMENT 'Username',
  `email` STRING COMMENT 'Email address',
  `first_name` STRING COMMENT 'First name',
  `last_name` STRING COMMENT 'Last name',
  `phone_number` STRING COMMENT 'Phone number',
  `date_of_birth` DATE COMMENT 'Birth date',
  `bio` STRING COMMENT 'Profile bio',
  `account_created` TIMESTAMP COMMENT 'Account creation',
  `is_verified` BOOLEAN COMMENT 'Verified badge'
);

CREATE TABLE user_profiles.follower_connections (
  `connection_id` INT COMMENT 'Connection ID',
  `user_id` INT COMMENT 'User reference',
  `follower_id` INT COMMENT 'Follower user ID',
  `followed_date` TIMESTAMP COMMENT 'When followed'
);

-- Database: content_posts
CREATE DATABASE IF NOT EXISTS content_posts;
USE content_posts;

CREATE TABLE content_posts.posts (
  `post_id` INT COMMENT 'Post ID',
  `user_id` INT COMMENT 'Author user ID',
  `post_type` STRING COMMENT 'Text Photo Video Link',
  `content` STRING COMMENT 'Post content',
  `likes_count` INT COMMENT 'Like count',
  `comments_count` INT COMMENT 'Comment count',
  `shares_count` INT COMMENT 'Share count'
);

-- Database: advertising_platform
CREATE DATABASE IF NOT EXISTS advertising_platform;
USE advertising_platform;

CREATE TABLE advertising_platform.advertisers (
  `advertiser_id` INT COMMENT 'Advertiser ID',
  `company_name` STRING COMMENT 'Business name',
  `contact_name` STRING COMMENT 'Contact person',
  `email` STRING COMMENT 'Contact email',
  `credit_limit` DECIMAL(12,2) COMMENT 'Credit limit'
);

CREATE TABLE advertising_platform.campaign_records (
  `campaign_id` INT COMMENT 'Campaign ID',
  `campaign_name` STRING COMMENT 'Campaign name',
  `start_date` DATE COMMENT 'Start date',
  `end_date` DATE COMMENT 'End date',
  `daily_budget` DECIMAL(10,2) COMMENT 'Daily budget',
  `impressions` BIGINT COMMENT 'Ad impressions',
  `clicks` INT COMMENT 'Ad clicks'
);