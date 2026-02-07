--  Phase 2E — Building FACT & DIM tables from staging
-- 1- Create clean, analytics-optimized tables
-- 2- Separate FACT and DIM data
-- 3- Prepare for Power BI without heavy DAX

-- STEP 1 — Build DIMENSION TABLES FIRST
-- 1- dim_recipient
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

-- then validate
select count(*) from dim_recipient;

-- 2- dim_location
INSERT INTO dim_location (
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


-- 3️ - dim_agency
INSERT INTO dim_agency (
    awarding_agency_name,
    awarding_sub_agency_name,
    funding_agency_name,
    funding_sub_agency_name
)
SELECT DISTINCT
    awarding_agency_name,
    awarding_sub_agency_name,
    funding_agency_name,
    funding_sub_agency_name
FROM stg_contract_transactions;


-- STEP 2 — Build FACT TABLE (Core of the Project)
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

--  What this solves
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