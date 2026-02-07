-- # Phase 2C — MySQL Setup & FIRST CSV LOAD (PRODUCTION STYLE)

create database business_performance; 
use business_performance;

-- STEP 1 — Execute Schema

DROP TABLE IF EXISTS stg_contract_transactions;


CREATE TABLE stg_contract_transactions (
    contract_transaction_unique_key VARCHAR(255),
    contract_award_unique_key VARCHAR(255),
    award_id_piid VARCHAR(100),

    modification_number INT,
    transaction_number INT,

    action_date DATE,
    action_date_fiscal_year INT,

    federal_action_obligation DECIMAL(18,2),
    total_dollars_obligated DECIMAL(18,2),
    current_total_value_of_award DECIMAL(18,2),
    potential_total_value_of_award DECIMAL(18,2),

    award_type VARCHAR(100),
    action_type VARCHAR(100),
    extent_completed VARCHAR(100),
    number_of_offers_received INT,

    recipient_uei VARCHAR(50),
    recipient_name VARCHAR(255),
    recipient_parent_name VARCHAR(255),
    recipient_country_name VARCHAR(100),
    recipient_state_name VARCHAR(100),
    recipient_city_name VARCHAR(100),
    recipient_zip_4_code VARCHAR(20),

    awarding_agency_name VARCHAR(255),
    awarding_sub_agency_name VARCHAR(255),
    funding_agency_name VARCHAR(255),
    funding_sub_agency_name VARCHAR(255),

    primary_place_of_performance_country_name VARCHAR(100),
    primary_place_of_performance_state_name VARCHAR(100),
    primary_place_of_performance_city_name VARCHAR(100)
);


-- verify
show tables;

-- STEP 3 — Enable LOCAL INFILE
show variables like "local_infile";
-- If result is OFF, enable it:
set global local_infile = 1;

-- -- loading csv data
TRUNCATE TABLE stg_contract_transactions;

LOAD DATA LOCAL INFILE
'C:/Users/Lenovo/Downloads/business-performance-analytics/FY2023_097_Contracts_Full_20260106/FY2023_097_Contracts_Full_20260107_5.csv'

INTO TABLE stg_contract_transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
contract_transaction_unique_key,
contract_award_unique_key,
award_id_piid,
modification_number,
transaction_number,
@d1,@d2,@d3,@d4,
federal_action_obligation,
total_dollars_obligated,
@d5,@d6,
current_total_value_of_award,
@d7,
potential_total_value_of_award,
@d8,@d9,@d10,@d11,@d12,
action_date,
action_date_fiscal_year,
@d13,@d14,@d15,@d16,@d17,
@d18,awarding_agency_name,@d19,awarding_sub_agency_name,
@d20,@d21,
@d22,funding_agency_name,@d23,funding_sub_agency_name,
@d24,@d25,@d26,@d27,@d28,
recipient_uei,@d29,recipient_name,@d30,@d31,@d32,@d33,@d34,
recipient_parent_name,
@d35,@d36,@d37,recipient_country_name,@d38,@d39,
recipient_city_name,@d40,@d41,recipient_state_name,recipient_zip_4_code,
@d42,@d43,@d44,@d45,
@d46,primary_place_of_performance_country_name,
primary_place_of_performance_city_name,@d47,@d48,
primary_place_of_performance_state_name
);

SHOW VARIABLES LIKE 'local_infile';

SELECT LOAD_FILE(
'C:/Users/Lenovo/Downloads/business-performance-analytics/FY2023_097_Contracts_Full_20260106/FY2023_097_Contracts_Full_20260107_5.csv'

);

-- validation after loading csv data
SELECT COUNT(*) FROM stg_contract_transactions;
select * from stg_contract_transactions
limit 30;

SELECT COUNT(*) FROM stg_contract_transactions;
select * from stg_contract_transactions
limit 20000;

-- Phase 2D: Data Quality Checks & Type Fixes
-- STEP 1 — Row-Level Sanity Checks
select min(action_date) as min_date,
max(action_date) as max_date
from stg_contract_transactions;
-- explanation on dates:
-- “Although the project focuses on FY2023, transaction dates begin in late 2022 because the US federal fiscal year starts in October.”

-- check Amount sanity
select min(federal_action_obligation) as min_federal_action_obligation,
max(federal_action_obligation) as max_federal_action_obligation
from stg_contract_transactions;

-- Null checks on critical columns
select count(*) as total_rows,
sum(contract_transaction_unique_key IS NULL) as null_keys,
sum(action_date IS NULL) as null_action_dates,
sum(federal_action_obligation IS NULL) as null_amounts
from stg_contract_transactions;

--  Phase 2E — Building FACT & DIM tables from staging
-- 1- Create clean, analytics-optimized tables
-- 2- Separate FACT and DIM data
-- 3- Prepare for Power BI without heavy DAX

-- STEP 1 — Build DIMENSION TABLES FIRST
-- 1- dim_recipient
create table dim_recipient (
    recipient_uei VARCHAR(50) PRIMARY KEY,
    recipient_name varchar(255),
    recipient_parent_name varchar(255),
    recipient_country_name varchar (100),
    recipient_state_name varchar (100),
    recipient_city_name varchar(255),
    recipient_zip_4_code varchar(20) 
);

-- “While populating dimension tables, I encountered duplicate primary key errors due to empty natural keys in the source 
-- data. I handled this by explicitly filtering invalid values and, where appropriate, redesigned the dimension to use 
-- surrogate keys for better robustness.”

drop table dim_recipient;
-- Change dimension table design:(Generate Surrogate Key)
CREATE TABLE dim_recipient (
	recipient_id INT AUTO_INCREMENT PRIMARY KEY,
    recipient_uei VARCHAR(50),
    recipient_name VARCHAR(255),
    recipient_parent_name VARCHAR(255),
    recipient_country_name VARCHAR(100),
    recipient_state_name VARCHAR(100),
    recipient_city_name VARCHAR(255),
    recipient_zip_4_code VARCHAR(20)
);

INSERT INTO dim_recipient (
    recipient_uei,
    recipient_name,
    recipient_parent_name,
    recipient_country_name,
    recipient_state_name,
    recipient_city_name,
    recipient_zip_4_code
)
select DISTINCT
	recipient_uei,
    recipient_name,
    recipient_parent_name,
    recipient_country_name,
    recipient_state_name,
    recipient_city_name,
    recipient_zip_4_code
    FROM stg_contract_transactions
    WHERE recipient_uei is not null;

-- Then validate:
select count(*) from dim_recipient;

-- -- DIM LOCATION
create table dim_location (
    location_id INT auto_increment primary key,
    performance_country VARCHAR(100),
    performance_state varchar(100),
    performance_city varchar(100)
);

Insert into dim_location (
	performance_country,
    performance_state,
    performance_city
)
SELECT DISTINCT 
	primary_place_of_performance_country_name,
    primary_place_of_performance_state_name,
    primary_place_of_performance_city_name
FROM stg_contract_transactions
WHERE primary_place_of_performance_country_name IS NOT NULL;

-- Then validate:
select count(*) from dim_location;

-- 3- dim_agency
create table dim_agency (
    agency_id INT auto_increment primary key,
    awarding_agency_name varchar(255),
    awarding_sub_agency_name varchar(255),
    funding_agency_name varchar(255),
    funding_sub_agency_name varchar(255)
);

INSERT INTO dim_agency (
	awarding_agency_name,
    awarding_sub_agency_name,
    funding_agency_name,
    funding_sub_agency_name
)
select distinct
	awarding_agency_name,
    awarding_sub_agency_name,
    funding_agency_name,
    funding_sub_agency_name 
from stg_contract_transactions;

-- then validate
select count(*) from dim_agency;

-- STEP 2 — Build FACT TABLE (Core of the Project)

-- DROP TABLE IF EXISTS fact_contract_transactions;

-- CREATE TABLE fact_contract_transactions (
--     contract_transaction_unique_key VARCHAR(255) PRIMARY KEY,
--     contract_award_unique_key VARCHAR(255),
--     award_id_piid VARCHAR(100),

--     modification_number INT,
--     transaction_number INT,

--     action_date DATE,
--     action_date_fiscal_year INT,

--     federal_action_obligation DECIMAL(18,2),
--     total_dollars_obligated DECIMAL(18,2),
--     current_total_value_of_award DECIMAL(18,2),
--     potential_total_value_of_award DECIMAL(18,2),

--     award_type VARCHAR(100),
--     action_type VARCHAR(100),
--     extent_completed VARCHAR(100),
--     number_of_offers_received INT
-- );


-- INSERT INTO fact_contract_transactions (
--     contract_transaction_unique_key,
--     contract_award_unique_key,
--     award_id_piid,
--     modification_number,
--     transaction_number,
--     action_date,
--     action_date_fiscal_year,
--     federal_action_obligation,
--     total_dollars_obligated,
--     current_total_value_of_award,
--     potential_total_value_of_award,
--     award_type,
--     action_type,
--     extent_completed,
--     number_of_offers_received
-- )
-- SELECT
--     contract_transaction_unique_key,
--     contract_award_unique_key,
--     award_id_piid,
--     modification_number,
--     transaction_number,
--     action_date,
--     action_date_fiscal_year,
--     federal_action_obligation,
--     total_dollars_obligated,
--     current_total_value_of_award,
--     potential_total_value_of_award,
--     award_type,
--     action_type,
--     extent_completed,
--     number_of_offers_received
-- FROM stg_contract_transactions
-- WHERE contract_transaction_unique_key IS NOT NULL
--   AND contract_transaction_unique_key <> '';

-- -- show proper column names
-- DESCRIBE stg_contract_transactions;

-- SELECT COUNT(*) FROM fact_contract_transactions;

-- -- PHASE 2F — Surrogate Keys & Relationships
-- -- Add Surrogate Keys to DIM Tables

-- -- 1- dim_recipient (primary key already added)
-- -- recipient_id INT AUTO_INCREMENT PRIMARY KEY

-- -- 2. dim_location (primary key already added)
-- -- location_id INT auto_increment primary key

-- -- 3. dim_agency (primary key already added)
-- -- agency_id INT auto_increment primary key

-- -- Add Foreign Keys to FACT Table (Now we connect the star.)
-- Alter table fact_contract_transactions
-- add column recipient_id INT,
-- ADD COLUMN agency_id INT,
-- ADD COLUMN location_id INT;

-- -- -- SINCE "recipient_uei" column is not in fact_contract_transactions, we have to add for foreign key relationship
-- Alter table fact_contract_transactions
-- add column recipient_uei VARCHAR(50);

-- --  SINCE "awarding_agency_name" column is not in fact_contract_transactions, we have to add for foreign key relationship
-- ALTER TABLE fact_contract_transactions
-- ADD COLUMN awarding_agency_name varchar(255);

-- --  SINCE CERTAIN column is not in fact_contract_transactions, we have to add for foreign key relationship
-- ALTER TABLE fact_contract_transactions
-- ADD COLUMN awarding_sub_agency_name varchar(255),
-- ADD COLUMN funding_agency_name varchar(255),
-- ADD COLUMN funding_sub_agency_name varchar(255);


-- -- Populate Foreign Keys
-- -- A. Populate recipient_id
-- UPDATE fact_contract_transactions AS f
-- JOIN dim_recipient as d
-- ON f.recipient_uei = d.recipient_uei
-- set f.recipient_id = d.recipient_id;

-- show tables;

-- -- check column name in fact table "fact_contract_transactions"
-- describe fact_contract_transactions;
-- -- OR
-- SHOW COLUMNS FROM fact_contract_transactions;

-- -- Validate:
-- select count(*) from fact_contract_transactions
-- where recipient_id is null;

-- -- B. Populate agency_id
-- update fact_contract_transactions as f
-- join dim_agency as d
-- ON f.awarding_agency_name = d.awarding_agency_name
-- AND f.awarding_sub_agency_name = d.awarding_sub_agency_name
-- and f.funding_agency_name = d.funding_agency_name
-- and f.funding_sub_agency_name = d.funding_sub_agency_name
-- SET f.agency_id = d.agency_id;

-- IMPORTANT NOTICE:
-- FROM PHASE 2F: We are re-starting from Phase 2F since the dataset is very large and altering and updating table too many times 
-- causes DBMS connection lost, we need to fix this with adding INDEX on tables.
-- 🔄 PHASE 2F — RESTART (PRODUCTION VERSION)
-- STEP 0 — Why we restart (Interview-safe explanation)
-- “During modeling, I refactored the fact table creation to avoid repeated ALTER operations and instead populated surrogate keys directly during insert for better performance and stability.”

--  The Correct, Fast, Production Way (How Seniors Do It)

-- You do NOT ALTER a big fact table again and again
-- You BUILD the fact table ONCE — already joined to dimensions

-- This is the golden rule.

--  New Phase 2F Strategy (Clean Restart)

-- We will:
-- 1- Drop and rebuild the FACT table
-- 2-Join staging + dimension tables in ONE step
-- 3-Insert surrogate keys directly
-- 4-Add indexes (not foreign key constraints)
-- 5-Zero ALTER loops

-- This is how real BI pipelines are written.

-- 📘 DOCUMENTATION LINE 

-- “Initially, I was updating foreign keys after loading the fact table, but that caused performance and connection 
-- issues on large data. So I changed the approach and populated the foreign keys while creating the fact table itself 
-- using joins. This reduced extra updates and made the process more stable and efficient.”

-- STEP 1 — DROP the fact table
drop table if exists fact_contract_transactions;

-- STEP 2 — Create FACT TABLE (FINAL STRUCTURE)
-- Notice:
-- All foreign keys already exist
-- No later ALTER needed
-- Natural keys kept for traceability

CREATE TABLE fact_contract_transactions (
    fact_id BIGINT AUTO_INCREMENT PRIMARY KEY, -- BIGINT → can store billions / trillions whole number

    contract_transaction_unique_key VARCHAR(255),
    contract_award_unique_key VARCHAR(255),
    award_id_piid VARCHAR(100),

    modification_number INT,
    transaction_number INT,

    action_date DATE,
    action_date_fiscal_year INT,

    federal_action_obligation DECIMAL(18,2),
    total_dollars_obligated DECIMAL(18,2),
    current_total_value_of_award DECIMAL(18,2),
    potential_total_value_of_award DECIMAL(18,2),

    award_type VARCHAR(100),
    action_type VARCHAR(100),
    extent_completed VARCHAR(100),
    number_of_offers_received INT,

    -- 🔑 SURROGATE KEYS (READY FROM DAY 1)
    recipient_id INT,
    agency_id INT,
    location_id INT
);

-- STEP 3 — INSERT FACT DATA WITH SURROGATE KEYS
INSERT INTO fact_contract_transactions (
    contract_transaction_unique_key,
    contract_award_unique_key,
    award_id_piid,
    modification_number,
    transaction_number,
    action_date,
    action_date_fiscal_year,
    federal_action_obligation,
    total_dollars_obligated,
    current_total_value_of_award,
    potential_total_value_of_award,
    award_type,
    action_type,
    extent_completed,
    number_of_offers_received,
    recipient_id,
    agency_id,
    location_id
)
SELECT
    s.contract_transaction_unique_key,
    s.contract_award_unique_key,
    s.award_id_piid,
    s.modification_number,
    s.transaction_number,
    s.action_date,
    s.action_date_fiscal_year,
    s.federal_action_obligation,
    s.total_dollars_obligated,
    s.current_total_value_of_award,
    s.potential_total_value_of_award,
    s.award_type,
    s.action_type,
    s.extent_completed,
    s.number_of_offers_received,

    r.recipient_id,
    a.agency_id,
    l.location_id
FROM stg_contract_transactions s
LEFT JOIN dim_recipient r
    ON s.recipient_uei = r.recipient_uei
LEFT JOIN dim_agency a
    ON s.awarding_agency_name = a.awarding_agency_name
   AND s.awarding_sub_agency_name = a.awarding_sub_agency_name
   AND s.funding_agency_name = a.funding_agency_name
   AND s.funding_sub_agency_name = a.funding_sub_agency_name
LEFT JOIN dim_location l
    ON s.primary_place_of_performance_country_name = l.performance_country
   AND s.primary_place_of_performance_state_name = l.performance_state
   AND s.primary_place_of_performance_city_name = l.performance_city
WHERE s.contract_transaction_unique_key IS NOT NULL;

-- validate
select count(*) from fact_contract_transactions;

-- 🔥 What this solves
-- No need to add recipient_uei to fact
-- No need to add agency name columns to fact
-- No UPDATE statements
-- No DB reconnect loops
-- Much faster execution

-- This is exactly how production ETL works.

-- STEP 4 — Add INDEXES (NOT foreign keys)
-- In analytics systems:
-- Indexes > FK constraints
-- Performance > strict enforcement

CREATE INDEX idx_fact_action_date
ON fact_contract_transactions(action_date);

CREATE INDEX idx_fact_recipient
ON fact_contract_transactions(recipient_id);

CREATE INDEX idx_fact_agency
ON fact_contract_transactions(agency_id);

CREATE INDEX idx_fact_location
ON fact_contract_transactions(location_id);

-- STEP 5 — Validate
select count(*) from fact_contract_transactions;

select count(*) from fact_contract_transactions 
where recipient_id IS NULL;

select count(*) from fact_contract_transactions
where agency_id IS NULL;

select count(*) from fact_contract_transactions 
where location_id IS NULL;

-- All table with value appeared in POWER BI while using import mode, except table dim_recipient (table appeared but value is not appread)
-- This is due to :
-- Why this happens only to dim_recipient
-- Because:
-- It was created empty
-- Populated later (Insert Value)
-- Used surrogate key
-- Loaded early into Power BI
-- Other tables already had data → no issue.

-- “Why didn’t Power BI pick up dimension data?” 
-- “When Power BI first connected, the table had no data. Power BI remembered it as an empty table. Later, 
-- when data was added, Power BI didn’t notice the change, so I recreated the table and loaded it again.”

-- step 1
-- We will force MySQL to re-expose the table as “new”, without losing data.
RENAME TABLE dim_recipient to dim_recipient_old;

-- Create table
create table dim_recipient as
select * from dim_recipient_old;

-- Then (recreate primary key properly):
alter table dim_recipient
add column recipient_id_new INT auto_increment primary key first;

-- (Optional cleanup later — we can align keys if needed.)
--  What this does:
-- Creates a brand-new physical table
-- With real data
-- Fresh metadata
-- No “empty-table history”


-- Step 2: Verify in MySQL
select count(*) from dim_recipient;

-- dim_recipient charts show blanks In Power BI Vizualization, beacause of this:
-- INSERT INTO dim_recipient
-- SELECT DISTINCT recipient_uei, ...
-- FROM stg_contract_transactions
-- WHERE recipient_uei IS NOT NULL;

-- That means:
-- Transactions without recipient_uei exist in fact
-- Those rows cannot match dim_recipient
-- Result → recipient_id is NULL → chart shows blank
-- This is 100% expected.
-- Real-world explanation

-- Some federal transactions:
-- Are internal
-- Are classified
-- Don’t have a public recipient
-- So Power BI is telling the truth.

-- Solution:
-- Create a default “Unknown Recipient” row
INSERT INTO dim_recipient (
	recipient_id,
    recipient_uei,
    recipient_name
)
values (
-1,
"Unknown",
"Unknown Recipient"
);

-- Then update Fact Table
Update fact_contract_transactions
set recipient_id = -1
where recipient_id IS NULL;
-- This keeps row count intact and removes blanks from visuals.

-- # Phase 3E — Rebuild dim_location from RAW CSV using Python → MySQL
-- STEP 1 — Drop & recreate dim_location (MySQL)
DROP TABLE IF exists dim_location;

create table dim_location (
location_id INT auto_increment primary key,
performance_country varchar(100),
performance_state varchar(100),
performance_city varchar(100)
);
-- We’ll insert data in dim_location only via Python, not SQL.

-- Reload & Validate in MySQL (2 quick checks)
select * from dim_location
limit 20;

-- Validate fact linkage
select count(*) from fact_contract_transactions
where location_id IS NULL;