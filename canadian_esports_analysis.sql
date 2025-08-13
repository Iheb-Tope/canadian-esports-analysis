-----------------------------------------------------------------------
-- Esports Earnings Analysis Project
-- Author: Iheb Ben Hammouda
-- Original Dataset: https://www.kaggle.com/datasets/jackdaoud/esports-earnings-for-players-teams-by-game
-- Scope of Analysis: Canadian Esports Teams & Players
-- Description: This script imports, cleans, and analyzes esports earnings data, focusing on Canadian representation compared to global trends.

-----------------------------------------------------------------------
-- STEP 1: DROP OLD TABLES (CLEAN START)
-----------------------------------------------------------------------
DROP TABLE IF EXISTS highest_earning_teams;
DROP TABLE IF EXISTS team_country_region_mapping;
DROP TABLE IF EXISTS highest_earning_players;
DROP TABLE IF EXISTS teams_enriched_clean;
DROP TABLE IF EXISTS players_clean;

-----------------------------------------------------------------------
-- STEP 2: IMPORT RAW DATA
-- NOTE: These commands run in SQLite CLI (NOT inside this script):
-- .mode csv
-- .headers on
-- .import 'data/raw/highest_earning_teams.csv' highest_earning_teams
-- .import 'data/raw/team_country_region_mapping.csv' team_country_region_mapping
-- .import 'data/raw/highest_earning_players.csv' highest_earning_players
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- STEP 3: CREATE ENRICHED TEAMS TABLE (JOIN TEAMS + MAPPING)
-----------------------------------------------------------------------
CREATE TABLE teams_enriched_clean AS
SELECT 
    t.TeamName AS team_name,
    t.TotalUSDPrize AS total_usd_prize,
    t.TotalTournaments AS total_tournaments,
    t.Game AS game,
    t.Genre AS genre,
    UPPER(TRIM(m.country_code)) AS country_code,
    UPPER(TRIM(m.region)) AS region
FROM highest_earning_teams t
LEFT JOIN team_country_region_mapping m
ON t.TeamName = m.team_name;

-----------------------------------------------------------------------
-- STEP 4: HANDLE UNKNOWN COUNTRY CODES
-----------------------------------------------------------------------
UPDATE teams_enriched_clean
SET country_code = region || '_UNKNOWN'
WHERE country_code = 'UNKNOWN' OR country_code IS NULL;

-----------------------------------------------------------------------
-- STEP 5: CREATE CLEANED PLAYERS TABLE
-----------------------------------------------------------------------
CREATE TABLE players_clean AS
SELECT 
    PlayerId,
    NameFirst || ' ' || NameLast AS player_name,
    CurrentHandle AS handle,
    UPPER(TRIM(CountryCode)) AS country_code,
    TotalUSDPrize AS total_usd_prize,
    Game AS game,
    Genre AS genre
FROM highest_earning_players;

-----------------------------------------------------------------------
-- STEP 6: EXPORT CLEAN TABLES FOR TABLEAU
-- (Run these in SQLite CLI)
-- .mode csv
-- .headers on
-- .output data/cleaned/teams_enriched_clean.csv
-- SELECT * FROM teams_enriched_clean;
-- .output stdout
--
-- .output data/cleaned/players_clean.csv
-- SELECT * FROM players_clean;
-- .output stdout
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- STEP 7: ANALYSIS QUERIES (TEAMS)
-----------------------------------------------------------------------

-- 1. Total Earnings by Region
SELECT region, SUM(total_usd_prize) AS total_earnings
FROM teams_enriched_clean
GROUP BY region
ORDER BY total_earnings DESC;

-- 2. Total Earnings by Country (Exclude UNKNOWN)
SELECT country_code, SUM(total_usd_prize) AS total_earnings
FROM teams_enriched_clean
WHERE country_code NOT LIKE '%UNKNOWN%'
GROUP BY country_code
ORDER BY total_earnings DESC;

-- 3. Canada vs Global
SELECT 
    CASE WHEN country_code = 'CA' THEN 'Canada' ELSE 'Other' END AS category,
    SUM(total_usd_prize) AS earnings
FROM teams_enriched_clean
WHERE country_code NOT LIKE '%UNKNOWN%'
GROUP BY category;

-- 4. Top 10 Canadian Teams
SELECT team_name, total_usd_prize, game
FROM teams_enriched_clean
WHERE country_code = 'CA'
ORDER BY total_usd_prize DESC
LIMIT 10;

-- 5. Canadian Share of NA
SELECT country_code, SUM(total_usd_prize) AS earnings
FROM teams_enriched_clean
WHERE region = 'NA'
GROUP BY country_code
ORDER BY earnings DESC;

-- 6. Game Distribution for Canadian Teams
SELECT game, SUM(total_usd_prize) AS total_earnings
FROM teams_enriched_clean
WHERE country_code = 'CA'
GROUP BY game
ORDER BY total_earnings DESC;

-- 7. Top Games Globally
SELECT game, SUM(total_usd_prize) AS total_earnings
FROM teams_enriched_clean
GROUP BY game
ORDER BY total_earnings DESC
LIMIT 10;

-- 8. Impact of UNKNOWN by Region
SELECT region, SUM(total_usd_prize) AS unknown_earnings
FROM teams_enriched_clean
WHERE country_code LIKE '%UNKNOWN%'
GROUP BY region
ORDER BY unknown_earnings DESC;

-----------------------------------------------------------------------
-- STEP 8: ANALYSIS QUERIES (PLAYERS)
-----------------------------------------------------------------------

-- 9. Top 10 Canadian Players
SELECT player_name, handle, total_usd_prize, game
FROM players_clean
WHERE country_code = 'CA'
ORDER BY total_usd_prize DESC
LIMIT 10;

-- 10. Canada vs Global (Players)
SELECT 
    CASE WHEN country_code = 'CA' THEN 'Canada' ELSE 'Other' END AS category,
    SUM(total_usd_prize) AS earnings
FROM players_clean
GROUP BY category;

-- 11. Game Distribution for Canadian Players
SELECT game, SUM(total_usd_prize) AS total_earnings
FROM players_clean
WHERE country_code = 'CA'
GROUP BY game
ORDER BY total_earnings DESC;
