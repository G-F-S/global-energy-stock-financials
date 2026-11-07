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
