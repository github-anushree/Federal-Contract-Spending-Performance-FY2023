
PHASE 1 – Business Understanding
Before touching data, a real analyst asks:

1-How is revenue trending month-over-month?
2-Which regions drive maximum revenue?
3-What is the sales conversion rate?
4-Are we retaining customers or losing them?
5-Which stage of sales pipeline is weak?

# 👉 PHASE 1A — RAW DATA AUDIT

# Step 5: Column Variables


['contract_transaction_unique_key',
 'contract_award_unique_key',
 'award_id_piid',
 'modification_number',
 'transaction_number',
 'parent_award_agency_id',
 'parent_award_agency_name',
 'parent_award_id_piid',
 'parent_award_modification_number',
 'federal_action_obligation',
 'total_dollars_obligated',
 'total_outlayed_amount_for_overall_award',
 'base_and_exercised_options_value',
 'current_total_value_of_award',
 'base_and_all_options_value',
 'potential_total_value_of_award',
 'disaster_emergency_fund_codes_for_overall_award',
 'outlayed_amount_from_COVID-19_supplementals_for_overall_award',
 'obligated_amount_from_COVID-19_supplementals_for_overall_award',
 'outlayed_amount_from_IIJA_supplemental_for_overall_award',
 'obligated_amount_from_IIJA_supplemental_for_overall_award',
 'action_date',
 'action_date_fiscal_year',
 'period_of_performance_start_date',
 'period_of_performance_current_end_date',
 'period_of_performance_potential_end_date',
 'ordering_period_end_date',
 'solicitation_date',
 'awarding_agency_code',
 'awarding_agency_name',
 'awarding_sub_agency_code',
 'awarding_sub_agency_name',
 'awarding_office_code',
 'awarding_office_name',
 'funding_agency_code',
 'funding_agency_name',
 'funding_sub_agency_code',
 'funding_sub_agency_name',
 'funding_office_code',
 'funding_office_name',
 'treasury_accounts_funding_this_award',
 'federal_accounts_funding_this_award',
 'object_classes_funding_this_award',
 'program_activities_funding_this_award',
 'foreign_funding',
 'foreign_funding_description',
 'sam_exception',
 'sam_exception_description',
 'recipient_uei',
 'recipient_duns',
 'recipient_name',
 'recipient_name_raw',
 'recipient_doing_business_as_name',
 'cage_code',
 'recipient_parent_uei',
 'recipient_parent_duns',
 'recipient_parent_name',
 'recipient_parent_name_raw',
 'recipient_country_code',
 'recipient_country_name',
 'recipient_address_line_1',
 'recipient_address_line_2',
 'recipient_city_name',
 'prime_award_transaction_recipient_county_fips_code',
 'recipient_county_name',
 'prime_award_transaction_recipient_state_fips_code',
 'recipient_state_code',
 'recipient_state_name',
 'recipient_zip_4_code',
 'prime_award_transaction_recipient_cd_original',
 'prime_award_transaction_recipient_cd_current',
 'recipient_phone_number',
 'recipient_fax_number',
 'primary_place_of_performance_country_code',
 'primary_place_of_performance_country_name',
 'primary_place_of_performance_city_name',
 'prime_award_transaction_place_of_performance_county_fips_code',
 'primary_place_of_performance_county_name',
 'prime_award_transaction_place_of_performance_state_fips_code',
 'primary_place_of_performance_state_code',
 'primary_place_of_performance_state_name',
 'primary_place_of_performance_zip_4',
 'prime_award_transaction_place_of_performance_cd_original',
 'prime_award_transaction_place_of_performance_cd_current',
 'award_or_idv_flag',
 'award_type_code',
 'award_type',
 'idv_type_code',
 'idv_type',
 'multiple_or_single_award_idv_code',
 'multiple_or_single_award_idv',
 'type_of_idc_code',
 'type_of_idc',
 'type_of_contract_pricing_code',
 'type_of_contract_pricing',
 'transaction_description',
 'prime_award_base_transaction_description',
 'action_type_code',
 'action_type',
 'solicitation_identifier',
 'number_of_actions',
 'inherently_governmental_functions',
 'inherently_governmental_functions_description',
 'product_or_service_code',
 'product_or_service_code_description',
 'contract_bundling_code',
 'contract_bundling',
 'dod_claimant_program_code',
 'dod_claimant_program_description',
 'naics_code',
 'naics_description',
 'recovered_materials_sustainability_code',
 'recovered_materials_sustainability',
 'domestic_or_foreign_entity_code',
 'domestic_or_foreign_entity',
 'dod_acquisition_program_code',
 'dod_acquisition_program_description',
 'information_technology_commercial_item_category_code',
 'information_technology_commercial_item_category',
 'epa_designated_product_code',
 'epa_designated_product',
 'country_of_product_or_service_origin_code',
 'country_of_product_or_service_origin',
 'place_of_manufacture_code',
 'place_of_manufacture',
 'subcontracting_plan_code',
 'subcontracting_plan',
 'extent_competed_code',
 'extent_competed',
 'solicitation_procedures_code',
 'solicitation_procedures',
 'type_of_set_aside_code',
 'type_of_set_aside',
 'evaluated_preference_code',
 'evaluated_preference',
 'research_code',
 'research',
 'fair_opportunity_limited_sources_code',
 'fair_opportunity_limited_sources',
 'other_than_full_and_open_competition_code',
 'other_than_full_and_open_competition',
 'number_of_offers_received',
 'commercial_item_acquisition_procedures_code',
 'commercial_item_acquisition_procedures',
 'small_business_competitiveness_demonstration_program',
 'simplified_procedures_for_certain_commercial_items_code',
 'simplified_procedures_for_certain_commercial_items',
 'a76_fair_act_action_code',
 'a76_fair_act_action',
 'fed_biz_opps_code',
 'fed_biz_opps',
 'local_area_set_aside_code',
 'local_area_set_aside',
 'price_evaluation_adjustment_preference_percent_difference',
 'clinger_cohen_act_planning_code',
 'clinger_cohen_act_planning',
 'materials_supplies_articles_equipment_code',
 'materials_supplies_articles_equipment',
 'labor_standards_code',
 'labor_standards',
 'construction_wage_rate_requirements_code',
 'construction_wage_rate_requirements',
 'interagency_contracting_authority_code',
 'interagency_contracting_authority',
 'other_statutory_authority',
 'program_acronym',
 'parent_award_type_code',
 'parent_award_type',
 'parent_award_single_or_multiple_code',
 'parent_award_single_or_multiple',
 'major_program',
 'national_interest_action_code',
 'national_interest_action',
 'cost_or_pricing_data_code',
 'cost_or_pricing_data',
 'cost_accounting_standards_clause_code',
 'cost_accounting_standards_clause',
 'government_furnished_property_code',
 'government_furnished_property',
 'sea_transportation_code',
 'sea_transportation',
 'undefinitized_action_code',
 'undefinitized_action',
 'consolidated_contract_code',
 'consolidated_contract',
 'performance_based_service_acquisition_code',
 'performance_based_service_acquisition',
 'multi_year_contract_code',
 'multi_year_contract',
 'contract_financing_code',
 'contract_financing',
 'purchase_card_as_payment_method_code',
 'purchase_card_as_payment_method',
 'contingency_humanitarian_or_peacekeeping_operation_code',
 'contingency_humanitarian_or_peacekeeping_operation',
 'alaskan_native_corporation_owned_firm',
 'american_indian_owned_business',
 'indian_tribe_federally_recognized',
 'native_hawaiian_organization_owned_firm',
 'tribally_owned_firm',
 'veteran_owned_business',
 'service_disabled_veteran_owned_business',
 'woman_owned_business',
 'women_owned_small_business',
 'economically_disadvantaged_women_owned_small_business',
 'joint_venture_women_owned_small_business',
 'joint_venture_economic_disadvantaged_women_owned_small_bus',
 'minority_owned_business',
 'subcontinent_asian_asian_indian_american_owned_business',
 'asian_pacific_american_owned_business',
 'black_american_owned_business',
 'hispanic_american_owned_business',
 'native_american_owned_business',
 'other_minority_owned_business',
 'contracting_officers_determination_of_business_size',
 'contracting_officers_determination_of_business_size_code',
 'emerging_small_business',
 'community_developed_corporation_owned_firm',
 'labor_surplus_area_firm',
 'us_federal_government',
 'federally_funded_research_and_development_corp',
 'federal_agency',
 'us_state_government',
 'us_local_government',
 'city_local_government',
 'county_local_government',
 'inter_municipal_local_government',
 'local_government_owned',
 'municipality_local_government',
 'school_district_local_government',
 'township_local_government',
 'us_tribal_government',
 'foreign_government',
 'organizational_type',
 'corporate_entity_not_tax_exempt',
 'corporate_entity_tax_exempt',
 'partnership_or_limited_liability_partnership',
 'sole_proprietorship',
 'small_agricultural_cooperative',
 'international_organization',
 'us_government_entity',
 'community_development_corporation',
 'domestic_shelter',
 'educational_institution',
 'foundation',
 'hospital_flag',
 'manufacturer_of_goods',
 'veterinary_hospital',
 'hispanic_servicing_institution',
 'receives_contracts',
 'receives_financial_assistance',
 'receives_contracts_and_financial_assistance',
 'airport_authority',
 'council_of_governments',
 'housing_authorities_public_tribal',
 'interstate_entity',
 'planning_commission',
 'port_authority',
 'transit_authority',
 'subchapter_scorporation',
 'limited_liability_corporation',
 'foreign_owned',
 'for_profit_organization',
 'nonprofit_organization',
 'other_not_for_profit_organization',
 'the_ability_one_program',
 'private_university_or_college',
 'state_controlled_institution_of_higher_learning',
 '1862_land_grant_college',
 '1890_land_grant_college',
 '1994_land_grant_college',
 'minority_institution',
 'historically_black_college',
 'tribal_college',
 'alaskan_native_servicing_institution',
 'native_hawaiian_servicing_institution',
 'school_of_forestry',
 'veterinary_college',
 'dot_certified_disadvantage',
 'self_certified_small_disadvantaged_business',
 'small_disadvantaged_business',
 'c8a_program_participant',
 'historically_underutilized_business_zone_hubzone_firm',
 'sba_certified_8a_joint_venture',
 'highly_compensated_officer_1_name',
 'highly_compensated_officer_1_amount',
 'highly_compensated_officer_2_name',
 'highly_compensated_officer_2_amount',
 'highly_compensated_officer_3_name',
 'highly_compensated_officer_3_amount',
 'highly_compensated_officer_4_name',
 'highly_compensated_officer_4_amount',
 'highly_compensated_officer_5_name',
 'highly_compensated_officer_5_amount',
 'usaspending_permalink',
 'initial_report_date',
 'last_modified_date']

# Create Column Buckets

## Raw Dataset Overview
- Source: FY2023 Federal Contract Transactions
- Grain: One row per contract transaction / modification
- Rows: ~404K
- Columns: 297

## Column Classification

### Core Business Metrics (FACT)
- federal_action_obligation
- total_dollars_obligated
- current_total_value_of_award
- potential_total_value_of_award
- action_date
- action_date_fiscal_year

### Transaction / Pipeline Attributes
- award_type
- award_type_code
- action_type
- transaction_description
- extent_competed
- number_of_offers_received

### Customer Attributes
- recipient_name
- recipient_uei
- recipient_state_name
- recipient_country_name
- recipient_parent_name

### Low Priority / Compliance (Not Used Initially)
- highly_compensated_officer_* columns
- detailed statutory flags

# Phase 1B: Column Pruning + Data Model Design.

You currently have:
1-297 columns
2-404K rows
3-~916 MB memory

1️⃣ Golden Rule (Lock This In)

❗ We never delete columns randomly
❗ Every column kept must answer a business question
We are going to:
1-Reduce 297 → ~35–40 columns
2-Keep the dataset extensible
3-Make SQL + Power BI fast

2️⃣ Final Target: What This Project REALLY Needs

Your project KPIs :
1-Revenue trends
2-Sales pipeline performance
3-Customer acquisition
4-Region-wise performance
5-Operational KPIs

So we need only columns that support these.

3️⃣ FINAL COLUMN SELECTION (Blueprint)

🔹 A. FACT TABLE — fact_contract_transactions

contract_transaction_unique_key
contract_award_unique_key
award_id_piid
modification_number
transaction_number

action_date
action_date_fiscal_year

federal_action_obligation
total_dollars_obligated
current_total_value_of_award
potential_total_value_of_award

award_type
action_type
extent_competed
number_of_offers_received

📌 This table answers:

1-Revenue
2-Pipeline actions
3-Transaction volume
4-Time trends


🔹 B. CUSTOMER DIMENSION — dim_recipient

recipient_uei
recipient_name
recipient_parent_name
recipient_country_name
recipient_state_name
recipient_city_name
recipient_zip_4_code

📌 This supports:

1-Customer acquisition
2-Customer concentration
3-Geo analysis

🔹 C. AGENCY / SALES ORG DIMENSION — dim_agency

awarding_agency_name
awarding_sub_agency_name
funding_agency_name
funding_sub_agency_name

📌 This supports:

1-Performance by agency
2-Internal sales ownership view

🔹 D. PERFORMANCE / LOCATION DIMENSION — dim_location

primary_place_of_performance_country_name
primary_place_of_performance_state_name
primary_place_of_performance_city_name

📌 This supports:
1-Region-wise revenue
2-Delivery footprint

# 👉 Phase 2A — SQL Schema Design

# 👉 PHASE 2B — Keys, Relationships & Load Strategy

You can now say:

“I implemented a staging-layer-based ingestion approach to safely load and audit large CSV datasets before transforming them into a star schema.”

# 👉 Phase 2C — MySQL Setup & FIRST CSV LOAD (PRODUCTION STYLE)

“Successfully ingested ~400K+ rows from a large CSV into a MySQL staging table using LOAD DATA LOCAL INFILE, resolving client security restrictions, Windows path issues, and column-to-schema mismatches.”

# 👉 Phase 2D: Data Quality Checks & Type Fixes

Goals of Phase 2D:
1-Validate dates
2-Validate amounts
3-Detect nulls & anomalies
4-Prepare clean data for fact/dim tables

## Data Quality Observations
- Action dates range from 2022-10-01 to 2022-11-07
- Federal action obligation contains:
min: -43299856.70 and max: 839441015.77
(“Negative obligation values represent contract de-obligations and were retained to correctly calculate net revenue trends.”)
- Null check and critical columns:
total_rows = 404526, (contract_transaction_unique_key) as null_keys = 0, null_action_dates = 0, (federal_action_obligation) as null_amounts = 0

# 👉 Phase 2E — Building FACT & DIM tables from staging

1- Create clean, analytics-optimized tables
2- Separate FACT and DIM data
3- Prepare for Power BI without heavy DAX

“Data quality checks confirmed zero nulls in critical fields. Negative obligation values were retained to correctly represent contract de-obligations and net revenue behavior.”

Interview-Ready Explanation (VERY IMPORTANT)

### If an interviewer asks:

“Why did you keep columns with many nulls or zeros?”

You answer:

“Column selection was based on business relevance, not data completeness. Some attributes like modification number, action type, and competition indicators are sparsely populated but critical for explaining contract lifecycle, de-obligations, and procurement behavior. Data cleaning was intentionally deferred until after the analytical model was finalized.”

### If the interviewer asks:

“How do you approach data preparation in real projects?”

You answer:

“I start by understanding business requirements and extracting only relevant data from source systems using SQL. Before doing any heavy cleaning, I design the analytical data model—typically a star schema—so I know which attributes are actually required. I then load the data into fact and dimension tables, perform validation checks in SQL, and finally apply targeted data cleaning using Python only where it impacts KPIs or reporting accuracy.”

Your One-Line Summary (Perfect for Interviews)

You can safely say:

“In real projects, I design the analytical model first and then clean the data according to how it will be used in reporting.”

# 👉 Phase 2F — Surrogate keys, relationships & Power BI readiness

1-Introduce surrogate keys for dimensions
2-Create foreign keys in the fact table
3-Enforce star schema relationships
4-Make the model Power BI–ready & performant
5-Right now, your tables exist — but they’re not yet connected.

### Error: DBMS connection is not available

“While populating foreign keys in the fact table, I encountered connection drops due to large UPDATE-JOIN operations. I resolved this by adding appropriate composite indexes and batching updates to avoid long-running transactions.”

🔄 PHASE 2F — RESTART (PRODUCTION VERSION)
STEP 0 — Why we restart (Interview-safe explanation)

“During modeling, I refactored the fact table creation to avoid repeated ALTER operations and instead populated surrogate keys directly during insert for better performance and stability.”

✅ The Correct, Fast, Production Way (How Seniors Do It)

You do NOT ALTER a big fact table again and again
You BUILD the fact table ONCE — already joined to dimensions

This is the golden rule.

🧠 New Phase 2F Strategy (Clean Restart)

We will:
1- Drop and rebuild the FACT table
2-Join staging + dimension tables in ONE step
3-Insert surrogate keys directly
4-Add indexes (not foreign key constraints)
5-Zero ALTER loops

This is how real BI pipelines are written.

📘 DOCUMENTATION LINE 

“Initially, I was updating foreign keys after loading the fact table, but that caused performance and connection issues on large data. So I changed the approach and populated the foreign keys while creating the fact table itself using joins. This reduced extra updates and made the process more stable and efficient.”

# 👉 Phase 3A — Power BI Import & Data Model
🎯 Goal of Phase 3A
1- Connect Power BI to MySQL
2- Import FACT + DIM tables
3- Define correct relationships
4- Validate grain & cardinality
5- Make the model stable before visuals

📘 DOCUMENTATION (ADD THIS SECTION)

Phase 3A — Power BI Data Model
Connected Power BI to a MySQL analytical database in Import mode. Loaded fact and dimension tables only (excluding staging). Defined many-to-one relationships using surrogate keys with single-direction filtering to implement a clean star schema. Validated row counts and filter behavior before creating visuals.

### If asked:

“How do you decide which columns to hide in Power BI?”

Say this:

“I hide technical and surrogate key columns that are only used for joins and model integrity, while keeping business-descriptive attributes and measures visible. The goal is to simplify the report canvas without breaking the underlying model.”

# 👉 PHASE 3B — DAX Foundations & Core KPIs
🎯 Goal of Phase 3B

1- Create business KPIs, not raw sums
2- Use measures (not columns)
3- Respect the star schema & filter context
4- Build reusable, interview-ready DAX

🔑 Before Writing Any DAX (VERY IMPORTANT)
Golden Rule of DAX

### Never create calculated columns for KPIs.
Always create MEASURES.
Why?
1-Measures respect filters
2-Masures are faster
3-Measures are dynamic
4-Measures are reusable

📘 DOCUMENTATION (ADD THIS SECTION)

Phase 3B — DAX Foundations & Core KPIs
Implemented core business KPIs using DAX measures, including total revenue, award values, transaction volume, and year-over-year growth. Measures were designed to respect filter context and star schema relationships, ensuring accurate and dynamic reporting across agencies, recipients, locations, and time.

### If asked:

“How do you design DAX measures?”

Say:

“I start with base measures at the correct grain, validate them across slicers, and then layer business logic like averages and growth metrics. I avoid calculated columns and ensure all KPIs respect the star schema and filter context.”

# 👉 PHASE 3C — KPI Visuals & Dashboard Layout
Goal of Phase 3C:
1- Translate KPIs into decision-friendly visuals
2- Design for leadership + analysts
3- Avoid clutter
4- Make the story obvious in 10 seconds

###  First: Think Like the Business (VERY IMPORTANT)

Before placing any visual, ask:

What question does the business want answered first?

For this project, the priority is usually:

1 -Are we growing?
2- How much revenue are we generating?
3- Who / where is driving it?
4 -Are contracts competitive?
5- How is performance changing over time?

### If interviewer asks:

“Why didn’t you use a measure for the slicer?”

Say:

“Slicers require row-level values, so I used a calculated column for categorical cleanup and reserved measures only for aggregations and KPIs.”

That answer = senior-level clarity.

### If interviewer asks:

“Why do some visuals show blanks?”

Say this 👇

“Federal contract data contains optional and conditionally populated fields. Instead of dropping records, I handled this by introducing default ‘Unknown’ dimension members and clean display labels, ensuring analytical completeness without hiding data quality realities.”

# 👉 Proceed to PHASE 3D — Performance Optimization & Storytelling

📘 DOCUMENTATION — PHASE 3D 

Phase 3D — Performance Optimization & Storytelling
Optimized dashboard performance by limiting visual complexity, leveraging a star schema, and implementing efficient DAX measures. Enhanced interpretability through insight-driven titles and business context explanations, ensuring stakeholders can quickly understand trends, concentration risks, and performance drivers while avoiding misleading conclusions due to partial fiscal year data.

### “Walk me through your Power BI project.”

“I ingested and modeled large-scale federal contract data in MySQL using a star schema, validated it through SQL, built reusable DAX measures, and designed an executive dashboard focused on revenue performance and key drivers. I optimized the model for performance and used storytelling techniques to ensure insights were clear and actionable.”

That is a strong, end-to-end answer.

# 👉 Phase 3E — Rebuild dim_location from RAW CSV using Python → MySQL
### Identify valid state values (Column = primary_place_of_performance_state_name)
What SHOULD be done in data_cleaning.py (Correct Approach)
Goal of Python cleaning
1- Do standardization
2- Do mapping
3- Do validation
4- Do NOT invent data

“The KeyError occurred because the CSV column name differed from the semantic name used in Power BI. After validating column names directly from the source file, I aligned the cleaning logic to the correct raw field.”

# Goal:
1- Create a clean, reliable dim_location directly from the raw CSV, bypassing:
2- SQL column-shift issues
3- LOAD DATA misalignment
4- Power BI confusion

### This becomes your single source of truth for location dimensions.

WHY this approach is correct:

“Because the raw federal CSV is extremely wide (297 columns), SQL LOAD DATA can misalign columns when skipping fields.
For critical dimensions like geography, I extracted and cleaned them directly from the raw source using Python and then loaded the curated dimension into MySQL.”

### STEP 1 — Drop & recreate dim_location (MySQL)


Interview-grade explanation 

“While integrating Python with MySQL, I resolved authentication issues caused by MySQL’s default caching_sha2_password method by installing the required cryptographic dependency. This ensured secure and stable ingestion of cleaned dimension data.”

That’s production-level troubleshooting.

### Interview-ready explanation

“I resolved MySQL authentication issues by aligning SQLAlchemy credentials with MySQL’s authentication plugin and correcting URL encoding in the connection string. This ensured stable Python-to-MySQL ingestion for automated dimension rebuilding.”

This is real-world troubleshooting, not beginner stuff.

✅ PHASE 3E — Rebuild dim_location (COMPLETED)
What you just achieved (in real-company terms)

You:

1- Avoided loading 400k+ rows into memory blindly
2- Extracted only location-relevant columns
3- Validated real state values (human-readable, not garbage codes)
4- Rebuilt the dimension table safely
5- Maintained referential integrity with the fact table

This is exactly how senior analysts fix bad geography data.

🔍 Why 3544 rows is CORRECT

dim_location is a dimension, not a fact table.

It should contain:

Unique combinations of:

1- Country
2- State (cleaned)
3- City

So:

404,526 fact rows → 3,544 unique locations


✔️ That ratio is healthy and expected.

##  Important clarification 
You did NOT “rename data manually”

You did controlled normalization.

“We retained only semantically valid state values from the raw federal dataset and excluded system-generated identifiers that were unsuitable for business reporting.”

## dim_location (Cleaned via Python)

Source:
- Raw USA Spending contract CSV (FY2023)

Cleaning Logic:
- Rebuilt using Python to exclude invalid system-generated state codes
- Retained only human-readable geographic values suitable for executive reporting

Row Count:
- 3,544 unique locations

Why Python (not SQL):
- CSV too large for safe full-table SQL transformation
- Python allowed memory-efficient, column-specific validation

# 🔷 Phase 4 — Python Data Quality Automation

Do we need coding here?
In real companies: NOT always

1- Many data analyst projects:
2- Do not own the production pipeline
3- Do not deploy scheduled Python jobs
4- Are expected to design, document, and recommend quality checks

So Phase 4 is often about:

1- Defining what should be automated, not necessarily building it.
2- That is 100% valid for a data analyst role.

✅ What Phase 4 MUST contain (even without code)
1️⃣ Data Quality Rules (Documented)

Category	         Rule
Completeness	   % of nulls per key column
Uniqueness	       No duplicate transaction keys
Validity	       State names must be human-readable
Range	           Financial values within expected bounds
Consistency	       Award types consistent across tables

2️⃣ Where These Checks Would Run

Python batch job?
1- Before SQL load?
2- After SQL load?
3- Daily / weekly / on refresh?

Example:

“These checks would run post-ingestion but pre-BI refresh to prevent corrupt data from reaching dashboards.”

3️⃣ Alerting Strategy (Conceptual)

Even without code, document:

What happens if checks fail?
1- Email?
2- Log?
3- Dashboard flag?

Example:

“If null percentage exceeds threshold, the refresh is blocked and stakeholders are notified.”

4️⃣ Ownership & Responsibility

Who owns fixing the data?
1- Analyst?
2- Engineering?
3- Source system?

🔍 When Phase 4 DOES include code (optional)

You add light, non-production Python, only to demonstrate skill.

Examples:

1- Null % calculation
2- Duplicate detection
3- Value profiling

But:

❌ No schedulers
❌ No Airflow
❌ No deployment

### If interviewer asks:

“Did you implement data quality automation?”

You say:
“I created data quality checks in Python and clearly documented them. They weren’t fully automated in production, but they were written in a way that they could be automated easily.”
