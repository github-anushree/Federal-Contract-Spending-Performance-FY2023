.

📘 Phase 4 — Python Data Quality Automation
Objective

Define and validate data quality rules using Python to ensure analytical reliability before data is consumed by Power BI dashboards.
This phase focuses on data trust, monitoring, and governance, not heavy ETL deployment.

Scope & Design Decision

Data Analyst–owned project (not Data Engineering)

Full pipeline automation not in scope

Focus on documented checks + sample Python validation

Designed to be production-extendable

📌 Key principle:

Detect issues early, document ownership, and prevent bad data from reaching dashboards.

Data Layers Covered
Layer	Purpose
Raw (data/raw)	Untouched source CSV
Processed (data/processed)	Cleaned dimensions (e.g., dim_location)
SQL Warehouse	Fact & dimension tables
Power BI	Consumption layer

Quality checks are designed to run after raw ingestion but before BI refresh.

Core Data Quality Dimensions
1️⃣ Completeness (Null Checks)

Critical columns must not exceed acceptable null thresholds.

Column	Threshold
contract_transaction_unique_key	0%
action_date	< 1%
federal_action_obligation	< 1%
performance_state	< 5%
2️⃣ Uniqueness

contract_transaction_unique_key must be unique

Duplicate transactions indicate ingestion or source issues

3️⃣ Validity

Geographic fields must be human-readable

No numeric/system codes allowed in reporting dimensions

Award types must fall within known categories or be flagged as “Unknown”

4️⃣ Range & Sanity

Monetary values can be negative (de-obligations)

Extreme values should be reviewed

Zero-value transactions monitored

5️⃣ Consistency

Fact–dimension relationships must not break

Orphaned foreign keys are flagged

Sample Python Data Quality Checks (Illustrative)

⚠️ These scripts are examples, not deployed jobs.
They demonstrate logic that can be scheduled or extended.

Example 1 — Null Percentage Check
import pandas as pd

df = pd.read_csv("data/processed/contracts_cleaned.csv")

null_report = (df.isnull().mean() * 100).round(2)

print("Null Percentage Report:")
print(null_report)


Purpose
Detect columns with unexpected data loss.

Example 2 — Duplicate Transaction Detection
duplicates = df[df.duplicated("contract_transaction_unique_key")]

print(f"Duplicate transactions found: {len(duplicates)}")


Action if fails

Pause refresh

Investigate ingestion source

Example 3 — Valid State Value Check
invalid_states = df[
    df["performance_state"].str.isnumeric() == True
]

print(f"Invalid state values found: {len(invalid_states)}")


Rationale
Prevents corrupted geography from entering dashboards.

Example 4 — Financial Sanity Check
extreme_values = df[
    df["federal_action_obligation"].abs() > 1_000_000_000
]

print(f"Extreme obligation values: {len(extreme_values)}")


Note
Large values are not errors but require validation.

Failure Handling Strategy (Conceptual)
Issue Type	Action
Minor threshold breach	Log warning
Major threshold breach	Block refresh
Duplicate keys	Escalate to data owner
Schema change	Review mapping
Ownership & Responsibility
Area	Owner
Source data issues	Source system
Ingestion logic	Data Engineering
Quality validation	Data Analyst
Dashboard accuracy	BI / Analytics
Why These Checks Matter

Prevent misleading KPIs

Protect executive decision-making

Reduce downstream rework

Build trust in analytics outputs

Interview-Ready Summary (Phase 4)

“I designed and documented Python-based data quality checks covering completeness, uniqueness, validity, and sanity. While full automation wasn’t in scope, the rules were structured to be production-ready and prevent corrupted data from reaching Power BI.”

Phase 4 Outcome
Area	Status
Quality rules defined	✅
Python logic demonstrated	✅
Governance documented	✅
Production-extendable	✅
Next Phase