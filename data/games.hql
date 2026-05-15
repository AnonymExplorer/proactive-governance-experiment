-- =============================================================================
-- Domain: Games
-- =============================================================================

-- Database: player_profiles
CREATE DATABASE IF NOT EXISTS player_profiles;
USE player_profiles;

CREATE TABLE player_profiles.player_accounts (
  `player_id` INT COMMENT 'Unique player ID',
  `username` STRING COMMENT 'Display username',
  `email_address` STRING COMMENT 'Email address',
  `registration_date` TIMESTAMP COMMENT 'Account creation',
  `date_of_birth` DATE COMMENT 'Player birth date',
  `country` STRING COMMENT 'Country of residence',
  `account_status` STRING COMMENT 'Active Banned Suspended',
  `lifetime_spend` DECIMAL(10,2) COMMENT 'Total money spent'
);

CREATE TABLE player_profiles.player_stats (
  `stats_id` INT COMMENT 'Stats record ID',
  `player_id` INT COMMENT 'Player reference',
  `game_title` STRING COMMENT 'Game name',
  `hours_played` INT COMMENT 'Total hours played',
  `games_won` INT COMMENT 'Victories',
  `games_lost` INT COMMENT 'Defeats',
  `current_level` INT COMMENT 'Player level',
  `achievement_count` INT COMMENT 'Achievements unlocked',
  `win_rate` DECIMAL(5,2) COMMENT 'Win percentage',
  `last_played_date` TIMESTAMP COMMENT 'Last session time'
);

CREATE TABLE player_profiles.achievement_records (
  `achievement_id` INT COMMENT 'Achievement ID',
  `player_id` INT COMMENT 'Player reference',
  `game_title` STRING COMMENT 'Game name',
  `achievement_name` STRING COMMENT 'Achievement title',
  `points_value` INT COMMENT 'Points earned',
  `unlocked_date` TIMESTAMP COMMENT 'Unlock timestamp',
  `rarity_percent` DECIMAL(5,2) COMMENT 'Rarity percentage'
);

-- Database: game_development
CREATE DATABASE IF NOT EXISTS game_development;
USE game_development;

CREATE TABLE game_development.game_titles (
  `game_id` INT COMMENT 'Game identifier',
  `game_title` STRING COMMENT 'Game name',
  `developer_name` STRING COMMENT 'Developer studio',
  `publisher_name` STRING COMMENT 'Publisher',
  `release_date` DATE COMMENT 'Release date',
  `genre` STRING COMMENT 'Game genre',
  `platforms` STRING COMMENT 'PC PS5 Xbox Mobile',
  `content_rating` STRING COMMENT 'ESRB rating',
  `peak_players` INT COMMENT 'Peak concurrent players'
);

CREATE TABLE game_development.bug_tracking (
  `bug_id` INT COMMENT 'Bug ticket ID',
  `game_id` INT COMMENT 'Game reference',
  `reporter_name` STRING COMMENT 'Reporter name',
  `reporter_email` STRING COMMENT 'Reporter email',
  `severity` STRING COMMENT 'Critical High Medium Low',
  `status` STRING COMMENT 'Open Assigned Fixed Closed',
  `description` STRING COMMENT 'Bug description',
  `assigned_developer` INT COMMENT 'Assigned dev ID',
  `resolution_date` DATE COMMENT 'Fixed date'
);

CREATE TABLE game_development.patch_notes (
  `patch_id` INT COMMENT 'Patch identifier',
  `game_id` INT COMMENT 'Game reference',
  `patch_version` STRING COMMENT 'Version number',
  `release_date` DATE COMMENT 'Patch date',
  `fixes` STRING COMMENT 'Bug fixes',
  `new_features` STRING COMMENT 'New content',
  `balance_changes` STRING COMMENT 'Gameplay changes'
);

-- Database: esports_operations
CREATE DATABASE IF NOT EXISTS esports_operations;
USE esports_operations;

CREATE TABLE esports_operations.tournament_records (
  `tournament_id` INT COMMENT 'Tournament ID',
  `tournament_name` STRING COMMENT 'Tournament name',
  `game_title` STRING COMMENT 'Game played',
  `start_date` DATE COMMENT 'Tournament start',
  `end_date` DATE COMMENT 'Tournament end',
  `prize_pool` DECIMAL(12,2) COMMENT 'Total prize money',
  `format` STRING COMMENT 'Single Double RoundRobin',
  `winning_team` STRING COMMENT 'Winner name'
);

CREATE TABLE esports_operations.player_contracts (
  `contract_id` INT COMMENT 'Contract ID',
  `player_id` INT COMMENT 'Player reference',
  `team_name` STRING COMMENT 'Team name',
  `annual_salary` DECIMAL(12,2) COMMENT 'Yearly salary',
  `start_date` DATE COMMENT 'Contract start',
  `expiration_date` DATE COMMENT 'Contract end',
  `agent_name` STRING COMMENT 'Player agent',
  `is_active` BOOLEAN COMMENT 'Active flag'
);