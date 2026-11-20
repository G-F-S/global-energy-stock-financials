# 🛢️ Global Energy Sector Financial Analytics & SQL Database Engine (2021–2025)

---

## 📌 Data Source

The fundamental financial data (Balance Sheets, Income Statements, and Cash Flow Statements) for the 10 global energy companies spanning 2021–2025 were sourced from **Morningstar**.

---

## 📌 Executive Summary

This project establishes an end-to-end relational data warehousing and SQL analytics solution for benchmarking 10 major global energy corporations across North America and Europe over a 5-year period (2021–2025).

Rather than analyzing static spreadsheets, this project models three fundamental financial statements—**Balance Sheet**, **Income Statement**, and **Cash Flow Statement**—into a normalized MySQL relational database (`Stock_financials_db`).

It utilizes dynamic SQL query design to calculate critical liquidity, profitability, leverage, and cash flow metrics without altering baseline historical raw data.

The analysis strictly monitors 10 enterprise energy companies divided equally across geography.

---

## 📐 Database Design & Financial Data Modeling

The relational database relies on `Stock_Metadata` as the primary dimension table, linked to three main financial statement fact tables using composite primary keys.

---

## 🔍 Detailed Query Breakdown & Analytical Logic

Below is a detailed summary of what each query in the repository executes and its underlying analytical purpose:

### Query 1: Balance Sheet Health & Leverage Analysis
* **Goal:** Evaluates short-term liquidity, working capital requirements, and long-term solvency.
* **Key Metrics Calculated:**
  * **Current Ratio:** `Total_Current_Assets / Total_Current_Liabilities` (Assesses ability to cover short-term obligations).
  * **Working Capital:** `Total_Current_Assets - Total_Current_Liabilities` (Measures operational liquidity buffer).
  * **Net Debt:** `Total_Debt - Cash_And_Short_Term_Investments` (Determines true debt position after liquidating cash).
  * **Debt-to-Assets Ratio:** `Total_Debt / Total_Assets` (Measures financial leverage and capital risk).

### Query 2: Profitability & Operating Efficiency
* **Goal:** Measures top-line performance, operating efficiency, and bottom-line profit retention.
* **Key Metrics Calculated:**
  * **Net Margin (%):** `(Net_Income / Total_Revenue) * 100` (Measures percentage of revenue converted into net profit).
  * **Operating Margin (%):** `(Operating_Income / Total_Revenue) * 100` (Evaluates core operational profitability prior to interest and taxes).

### Query 3: Regional Multi-Year Aggregation
* **Goal:** Benchmarks the average top-line revenue, net profit, and profit margin trends across European vs. North American energy sectors per year.
* **Key Technique:** Uses `GROUP BY s.Region, i.Fiscal_Year` combined with aggregate functions (`AVG()`, `COUNT()`) to observe macro trends over the 2021–2025 timeline.

### Query 4: Multi-Statement Cash Flow Breakdown
* **Goal:** Tracks operational cash generation against capital deployment and financing activities.
* **Key Metrics Calculated:**
  * **Free Cash Flow (FCF):** `Operating_Cash_Flow - Capital_Expenditures` (Quantifies cash available for dividends, debt payoff, and buybacks).
  * **Net Change in Cash:** `Operating_Cash_Flow + Investing_Cash_Flow + Financing_Cash_Flow` (Tracks total net cash liquidity shift).

### Query 5: 2025 Free Cash Flow Leaderboard
* **Goal:** Ranks all 10 energy companies strictly by their 2025 Free Cash Flow generation in descending order to highlight current market leaders in cash conversion.

### Query 6: CapEx Reinvestment Intensity
* **Goal:** Evaluates capital allocation strategy by computing what percentage of operating cash flow is reinvested into capital expenditures (`Capital_Expenditures / Operating_Cash_Flow`).

### Query 7: Return on Capital (ROA & ROE Analysis)
* **Goal:** Evaluates management effectiveness in generating profits relative to asset base and shareholder equity for 2025.
* **Key Metrics Calculated:**
  * **ROA (%):** `(Net_Income / Total_Assets) * 100`
  * **ROE (%):** `(Net_Income / Total_Stockholders_Equity) * 100`

---

## 🛠️ How to Set Up & Run

### Database Setup
1. Open your SQL environment (MySQL Workbench, DBeaver, or MySQL CLI).
2. Execute `Stock - Project Create tables and insert data.sql`.
3. This creates the `Stock_financials_db` schema, generates all primary and foreign key constraints, and inserts historical records (2021–2025).

### Executing Analytics
1. Open `Stock Project - visualization queries.sql`.
2. Run any desired analytical query block to inspect liquidity, profitability, leverage, or cash flow outputs.


## 📊 Power BI Financial Dashboard (2021–2025)

An interactive 3-page Power BI report analyzing the financial performance, capital structure, and cash generation of **10 major global energy companies** (`BP`, `COP`, `CVX`, `ENI`, `EOG`, `EQNR`, `OXY`, `SHEL`, `TTE`, `XOM`) across **North America** and **Europe** from **2021 to 2025**.

### 🏗️ Data Modeling & Preparation
* **Star-Schema Architecture:** Connected fact tables (`Balance Sheet`, `Income Statement`, `Cash Flow Statement`) to a central dimensional lookup table (`stock metadata`) via active `1:*` relationships on `Ticker` to enable seamless cross-filtering by **Region** (`Europe` vs. `North America`) and company.
* **Interactive Slicers:** Every report page includes synchronized filtering by `Fiscal Year`, `Region`, and `Ticker`, with custom visual interactions configured to preserve multi-year trend lines (`2021–2025`) when a single year is selected.

---

### 📑 Report Pages & Key Visualizations

#### 1. Balance Sheet
* **KPI Cards:** Total Assets, Total Liabilities, Working Capital, and Net Debt.
* **Visuals:**
  * **Total Assets by Company & Region:** Clustered column ranking highlighting asset scale across North American and European peers.
  * **Capital Structure Breakdown:** 100% stacked bar chart comparing `Common Size Liabilities` vs. `Common Size Equity`.
  * **Liquidity & Leverage Analysis:** Multi-year `Current Ratio` trend line (`2021–2025`) alongside a `Debt to Assets` company ranking and full financial statement table.

#### 2. Income Statement
* **KPI Cards:** Total Revenue, Operating Income, EBITDA, Net Income, and EPS.
* **Visuals:**
  * **Profitability Ranking:** Horizontal bar chart ranking `Net Income` by ticker for the selected fiscal year.
  * **Top-Line to Bottom-Line Comparison:** Clustered bar chart comparing `Total Revenue`, `EBITDA`, and `Net Income` side-by-side.
  * **Margin Efficiency & Earnings Trend:** Percentage comparison of `Operating Margin` vs. `Common Size Net Income` (`%`), multi-year `EPS` trajectory (`2021–2025`), and granular P&L table.

#### 3. Cash Flow Statement
* **KPI Cards:** Free Cash Flow, Capital Expenditures, Operating Cash Flow, and Net Change in Cash.
* **Visuals:**
  * **Free Cash Flow Ranking & Multi-Year Trend:** Horizontal bar ranking by ticker paired with a `2021–2025` Free Cash Flow trajectory chart.
  * **Cash Generation vs. Reinvestment:** Clustered column chart comparing `Operating Cash Flow`, `Capital Expenditures`, and `Free Cash Flow` per company, supported by a complete cash flow ledger.
