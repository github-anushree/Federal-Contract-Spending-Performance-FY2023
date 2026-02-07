# Goal of Python cleaning
# 1- Do standardization
# 2- Do mapping
# 3- Do validation
# 4- Do NOT invent data

# This function checks “Is this a real state code?

#If value is a valid state → keep it
# If value is garbage → set it to None

# why the error occured:
# 1- Power BI uses renamed / modeled columns
# 2- CSV uses raw source column names
# 3- You accidentally used the Power BI-style name in Python
# 4- This is normal, not a mistake.

#  Phase 3E — Rebuild dim_location from RAW CSV using Python → MySQL
# STEP 1 — Drop & recreate dim_location (MySQL)
#STEP 2 — Python strategy (IMPORTANT)

# What we will NOT do
# Load full CSV into memory (caused your 800MB crash)
# Regex guessing on state values
# Modify facts yet

# What we WILL do
#Read CSV in chunks
#Select only 3 columns
#Deduplicate
#Load dimension into MySQL safely

# STEP 3 — Correct Python script 
import pandas as pd
from sqlalchemy import create_engine

# ---------- MySQL connection ----------
engine = create_engine(
    "mysql+pymysql://root:admin@localhost:3306/business_performance"
)

# ---------- CSV path ----------
#CSV_PATH = r"C:\Users\Lenovo\Downloads\business-performance-analytics\FY2023_097_Contracts_Full_20260106\FY2023_097_Contracts_Full_20260107_5.csv"

import os

# Path to raw data (not included in GitHub due to size limits)
CSV_PATH = os.getenv(
    "FEDERAL_CONTRACTS_RAW_PATH",
    r"C:\Users\Lenovo\Downloads\federal contract data source\FY2023_097_Contracts_Full_20260107_5.csv"
)

# Optional safety check
if not os.path.exists(CSV_PATH):
    raise FileNotFoundError(
        f"Raw data file not found. Please update CSV_PATH: {CSV_PATH}"
    )



# ---------- Columns we trust ---------- (Insert value into dim_location)
# “Read a huge CSV safely → pick only location data → remove duplicates → load clean locations into MySQL.”

USE_COLS = [
    "primary_place_of_performance_country_name",
    "primary_place_of_performance_state_name",
    "primary_place_of_performance_city_name"
]

CHUNK_SIZE = 50_000

print("Starting dim_location rebuild from raw CSV...")

seen = set()
rows_to_insert = []

for chunk in pd.read_csv(
    CSV_PATH,
    usecols=USE_COLS,
    chunksize=CHUNK_SIZE,
    low_memory=False
):
    chunk = chunk.dropna(subset=["primary_place_of_performance_state_name"])

    for row in chunk.itertuples(index=False):
        key = (
            row.primary_place_of_performance_country_name,
            row.primary_place_of_performance_state_name,
            row.primary_place_of_performance_city_name
        )
        if key not in seen:
            seen.add(key)
            rows_to_insert.append({
                "performance_country": row.primary_place_of_performance_country_name,
                "performance_state": row.primary_place_of_performance_state_name,
                "performance_city": row.primary_place_of_performance_city_name
            })

print(f"Unique location rows prepared: {len(rows_to_insert)}")

df_dim_location = pd.DataFrame(rows_to_insert)

df_dim_location.to_sql(
    "dim_location",
    con=engine,
    if_exists="append",
    index=False,
    chunksize=10_000
)

print("dim_location successfully rebuilt.")

# This script safely reads a huge CSV in chunks, extracts unique country-state-city combinations, removes duplicates and garbage, 
# and loads a clean location dimension into MySQL without crashing the system.

#Python-cleaned or reshaped outputs (Processed data download in clean csv file)

df_dim_location.to_csv(
    "data/processed/dim_location_clean.csv",
    index = False
)

