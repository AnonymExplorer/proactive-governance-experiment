-- =============================================================================
-- Domain: Sports
-- =============================================================================

-- Database: professional_teams
CREATE DATABASE IF NOT EXISTS professional_teams;
USE professional_teams;

CREATE TABLE professional_teams.player_roster (
  `player_id` INT COMMENT 'Player identifier',
  `first_name` STRING COMMENT 'Player first name',
  `last_name` STRING COMMENT 'Player last name',
  `date_of_birth` DATE COMMENT 'Birth date',
  `jersey_number` INT COMMENT 'Jersey number',
  `position` STRING COMMENT 'Playing position',
  `height_inches` INT COMMENT 'Height in inches',
  `weight_pounds` INT COMMENT 'Weight in pounds',
  `college` STRING COMMENT 'College attended',
  `salary` DECIMAL(12,2) COMMENT 'Current salary',
  `status` STRING COMMENT 'Active Injured Retired'
);

CREATE TABLE professional_teams.game_schedule (
  `game_id` INT COMMENT 'Game identifier',
  `home_team` STRING COMMENT 'Home team name',
  `away_team` STRING COMMENT 'Away team name',
  `venue` STRING COMMENT 'Venue name',
  `game_date` TIMESTAMP COMMENT 'Game date and time',
  `sport_type` STRING COMMENT 'Basketball Football Soccer',
  `tv_network` STRING COMMENT 'Broadcast network'
);

-- Database: sports_betting
CREATE DATABASE IF NOT EXISTS sports_betting;
USE sports_betting;

CREATE TABLE sports_betting.betting_lines (
  `line_id` INT COMMENT 'Betting line ID',
  `game_id` INT COMMENT 'Game reference',
  `bet_type` STRING COMMENT 'Spread Moneyline Total',
  `line_value` DECIMAL(8,2) COMMENT 'Line value',
  `payout_odds` DECIMAL(5,2) COMMENT 'Payout multiplier'
);

CREATE TABLE sports_betting.wager_records (
  `wager_id` INT COMMENT 'Wager ID',
  `customer_id` INT COMMENT 'Customer reference',
  `customer_name` STRING COMMENT 'Customer name',
  `email` STRING COMMENT 'Customer email',
  `wager_amount` DECIMAL(10,2) COMMENT 'Wager amount',
  `potential_payout` DECIMAL(10,2) COMMENT 'Potential win',
  `status` STRING COMMENT 'Pending Won Lost Push'
);