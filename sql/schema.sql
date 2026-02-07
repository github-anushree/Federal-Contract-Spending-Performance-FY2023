-- Fact Table
CREATE TABLE fact_contract_transactions (
    contract_transaction_unique_key VARCHAR(255) PRIMARY KEY,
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
    number_of_offers_received INT
);


-- -- DIM RECIPIENT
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

-- -- DIM AGENCY
create table dim_agency (
    agency_id INT auto_increment primary key,
    awarding_agency_name varchar(255),
    awarding_sub_agency_name varchar(255),
    funding_agency_name varchar(255),
    funding_sub_agency_name varchar(255)
);

-- DIM LOCATION
create table dim_location (
    location_id INT auto_increment primary key,
    performance_country VARCHAR(100),
    performance_state varchar(100),
    performance_city varchar(100)
);


-- Creating Stagging table beacuse:
-- raw data has 404K rows and 297 columns, but:
-- MySQL cannot efficiently ingest raw CSV directly into a star schema
-- We must use a staging table first

--  Rule:
-- Raw data → Staging table → Analytics tables

-- STAGING TABLE (RAW INGEST)
create table stg_contract_transactions (
    contract_transection_unique_key varchar (255),
    contract_award_unique_key varchar (255),
    award_id_piid varchar(255),
    modification_number INT,
    transaction_number INT,

    action_date INT,
    action_date_fiscal_year INT,

    federal_action_obligation decimal(18,2),
    total_dollars_obligated decimal(18, 2),
    current_total_value_of_award decimal (18, 2),
    potential_total_value_of_award decimal (18, 2),

    award_type varchar(255),
    action_type varchar(100),
    extent_competed varchar(100),
    number_of_offers_received int,

    recipient_uei varchar(50),
    recipient_name varchar(255),
    recipient_parent_name varchar(255),
    recipient_country_name varchar (100),
    recipient_state_name varchar(100),
    recipient_city_name varchar(100),
    recipient_zip_4_code varchar(20),

    awarding_agency_name varchar (255),
    awarding_sub_agency_name varchar(255),
    funding_agency_name varchar(255),
    funding_sub_agency_name varchar(255),

    primary_place_of_performance_country_name VARCHAR(100),
    primary_place_of_performance_state_name VARCHAR(100),
    primary_place_of_performance_city_name VARCHAR(100)
);
-- Stagging made load faster and easier debugging,and safer transformation

-- Indexing Strategy
--  Why now?
-- Prevents slow Power BI queries
-- Essential for time-based dashboards
create INDEX idx_fact_action_date ON fact_contract_transactions(action_date);
create index idx_fact_fiscal_year ON fact_contract_transactions(action_date_fiscal_year);
create INDEX idx_fact_recipient ON fact_contract_transactions(contract_award_unique_key);

