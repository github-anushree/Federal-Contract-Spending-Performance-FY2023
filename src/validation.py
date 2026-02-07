# Phase 2C — MySQL Setup & FIRST CSV LOAD (PRODUCTION STYLE)

from sqlalchemy import create_engine

DB_USER = "root"
DB_PASSWORD = "admin"
DB_HOST = "127.0.0.1"
DB_PORT = "3306"
DB_NAME = "business_performance"

engine = create_engine(
    f"mysql+mysqlconnector://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}",
    connect_args={"allow_local_infile": True}
)


# Test connection
with engine.connect() as conn:
     print("Connected to MySQL successfully")

# STEP 2 — Prepare CSV for Loading
# STEP 3 — Enable LOCAL INFILE
# STEP 4 — LOAD DATA (THIS IS THE CORE STEP)


import pandas as pd
import re

df = pd.read_csv(r"C:\Users\Lenovo\Downloads\business-performance-analytics\FY2023_097_Contracts_Full_20260106\FY2023_097_Contracts_Full_20260107_5.csv")

# Verify actual column names
columns = df.columns.tolist()
print(columns)

# search column name "primary_place_of_performance_state_name or performance_state_name" in column list using Sets
target_col = {"primary_place_of_performance_state_name", "performance_state_name"}
found_col = [col for col in columns if col in target_col]



