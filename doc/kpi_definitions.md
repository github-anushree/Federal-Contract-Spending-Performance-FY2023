# 1️- Total Federal Obligation

Definition:
Total dollar amount obligated by federal contracts.

Formula (DAX):

Total Federal Obligation =
SUM(fact_contract_transactions[federal_action_obligation])

# 2️- Total Transactions

Definition:
Total number of contract transactions recorded.

Formula:

Total Transaction =
COUNT(fact_contract_transactions[contract_transaction_unique_key])

# 3️- Distinct Awards

Definition:
Number of unique contract awards.

Formula:

Distinct Award =
DISTINCTCOUNT(fact_contract_transactions[award_id_piid])

# 4️- Average Award Value

Definition:
Average value per contract transaction.

Formula:

Avg Award Value =
DIVIDE(
    [Total Federal Obligation],
    [Total Transaction]
)

# 5️- YoY Revenue Growth %

Definition:
Year-over-year change in federal obligation.

Formula:

YoY Revenue Growth % =
DIVIDE(
    [YoY Revenue Growth],
    CALCULATE(
        [Total Federal Obligation],
        SAMEPERIODLASTYEAR(fact_contract_transactions[action_date])
    )
)


