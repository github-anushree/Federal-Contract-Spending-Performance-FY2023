# 📘 Phase 5 — Power BI Service & Refresh Strategy

Objective

Define how the Power BI solution would be published, refreshed, secured, and maintained in a real production environment using Power BI Service.

This phase focuses on deployment readiness, not just local development.

Deployment Architecture (High Level)
Raw CSV / Source Systems
        ↓
Python (Cleaning & Validation)
        ↓
MySQL (Fact & Dimension Tables)
        ↓
Power BI Desktop (Model & Dashboard)
        ↓
Power BI Service (Dataset, Report, App)

Workspace Strategy
Workspace Type

Dedicated Workspace (Not “My Workspace”)

Example:

Workspace Name: Business Performance Analytics

Why

Supports collaboration

Enables role-based access

Required for scheduled refresh and apps

Dataset Publishing Strategy
Publishing Method

Publish .pbix from Power BI Desktop

Dataset and report created together

Dataset Ownership

Owned by Analytics / BI Team

Not tied to a personal account

📌 Best Practice:

One dataset → multiple reports (future scalability)

Data Source & Gateway Strategy
Data Source

MySQL database (On-prem / Localhost)

Gateway Requirement

✅ On-Premises Data Gateway (Standard Mode)

Why Standard Mode?

Multiple datasets can share the gateway

Supports scheduled refresh

More stable for production

Credential Management

MySQL credentials stored securely in Power BI Service

Credentials managed at dataset level

No hard-coded credentials in reports

Refresh Strategy
Refresh Type

Scheduled Refresh

Frequency (Recommended)
Dataset Type	Refresh Frequency
Transactional (Contracts)	Daily
Static Dimensions	Weekly
Development / Demo	Manual

📌 Refresh scheduled during off-business hours.

Incremental Refresh (Conceptual)
Why Incremental Refresh?

Dataset contains ~400K+ rows

Data grows over time

Full refresh is inefficient

Strategy (Design Only)

Use action_date as partition key

Refresh last 30–60 days

Retain historical data

📌 Note:
Incremental refresh configuration is planned, not implemented, as it requires Power BI Pro/Premium workspace configuration.

Refresh Failure Handling
What Happens if Refresh Fails?
Scenario	Action
Gateway unavailable	Retry / notify admin
Credential failure	Block refresh
Schema change	Investigate ingestion
Data quality failure	Hold dataset
Security & Access Control
Report Access

Viewers: Business users

Contributors: Analysts

Admins: BI owners

Dataset Access

Restricted to analytics team

Prevents accidental edits

Row-Level Security (RLS) — Conceptual
Possible RLS Use Case

Agency-specific access

Region-based access

Example

Agency users see only their data

Leadership sees full dataset

📌 RLS is designed, not implemented in this project.

App Distribution Strategy
Power BI App

Publish curated dashboard as an App

Provides read-only experience

Simplifies sharing

Why Apps?

Prevents accidental changes

Centralized update control

Professional delivery

Monitoring & Maintenance
Monitoring

Refresh history in Power BI Service

Gateway status monitoring

Maintenance

Update dataset when schema changes

Review performance periodically

Archive unused reports

Known Limitations (Transparent & Professional)

Incremental refresh not activated (environment constraint)

RLS documented but not implemented

Source data update frequency depends on federal release cycles

📌 Transparency builds trust.

Interview-Ready Summary (Phase 5)

“I designed the Power BI Service deployment strategy, including workspace setup, gateway configuration, scheduled refresh, and access control. While full production deployment wasn’t required, the solution was structured to be scalable, secure, and enterprise-ready.”

Phase 5 Outcome
Area	Status
Deployment strategy defined	✅
Refresh approach designed	✅
Security model planned	✅
Production-ready architecture	✅
✅ PROJECT STATUS: COMPLETE

You now have:

Real data ingestion

SQL modeling

Python data handling

Power BI dashboard

Data quality governance

Deployment & refresh strategy

Full documentation

