-- 1. Query to analyze corporate balance sheet health, working capital, leverage, and common-size metrics across energy companies
SELECT 
  s.ticker, 
  s.stock_name,
  s.Region,
  b.Fiscal_Year,
  b.Cash_And_Short_Term_Investments,
  b.Total_Current_Assets,
  b.Total_Assets, 
  b.Total_Current_Liabilities,
  b.Total_Liabilities,
  b.total_debt,
  b.total_stockholders_equity,
  b.total_equity,
  ROUND((b.Total_Current_Assets / NULLIF(b.total_current_liabilities, 0)), 2)  as Current_Ratio,
  (b.Total_Current_Assets - b.total_current_liabilities) as Working_Capital,
  (b.Total_Debt - b.Cash_And_Short_Term_Investments) as Net_Debt,
  CONCAT( ROUND(((b.Total_Liabilities / NULLIF(b.Total_Assets, 0)) * 100), 2), '%') as Common_Size_Liabilities,
  CONCAT( ROUND(((b.Total_Equity / NULLIF(b.Total_Assets, 0)) * 100), 2), '%') as Common_Size_Equity,
  ROUND((b.Total_Debt / NULLIF(b.Total_Assets, 0)), 2) as Debt_to_Assets
FROM stock_financials_db.balance_sheet b
INNER JOIN stock_financials_db.stock_metadata s
ON b.ticker = s.ticker
ORDER BY s.Region, s.Stock_Name
; 


-- 2. Query to analyze annual income statement performance, net profit margins, and operating efficiency across energy companies
SELECT 
  i.ticker,
  i.Fiscal_Year,
  i.total_revenue,
  i.Cost_Of_Revenue,
  i.Operating_Income,
  i.Net_Income,
  i.Cost_Of_Revenue,
  i.Operating_Income,
  i.Net_Income,
  i.EBITDA,
  i.EPS,  
  CONCAT( ROUND(((i.Net_Income / NULLIF(i.total_revenue, 0)) * 100), 2),'%') as Common_size_Net_Income,
  CONCAT( ROUND(((i.Operating_Income / NULLIF(i.total_revenue, 0)) * 100), 2), '%') as Operating_Margin_Pct
FROM stock_financials_db.income_statement i
INNER JOIN stock_financials_db.stock_metadata s
ON i.ticker = s.ticker
ORDER BY s.Region, s.Stock_Name
; 


-- 3. Regional comparison of average financial performance metrics (Revenue and Net Income) by Region and Year
SELECT 
  s.Region,
  i.Fiscal_Year,
  COUNT(DISTINCT s.Ticker) AS Company_Count,
  ROUND(AVG(i.Total_Revenue), 2) AS Avg_Revenue,
  ROUND(AVG(i.Net_Income), 2) AS Avg_Net_Income,
  ROUND(AVG(i.Net_Income) / NULLIF(AVG(i.Total_Revenue), 0) * 100, 2) AS Avg_Net_Profit_Margin_Pct
FROM stock_financials_db.income_statement i
INNER JOIN stock_financials_db.stock_metadata s 
  ON i.Ticker = s.Ticker
GROUP BY s.Region, i.Fiscal_Year
ORDER BY i.Fiscal_Year DESC, s.Region;


-- 4. Query to analyze corporate cash flow movements, capital expenditures, free cash flow generation, and net cash changes
SELECT 
 c.Ticker,
 c.Fiscal_Year,
 c.Operating_Cash_Flow,
 c.Investing_Cash_Flow,
 c.Financing_Cash_Flow,
 c.Capital_Expenditures,
 (c.Operating_Cash_Flow - c.Capital_Expenditures) as Free_Cash_Flow,
 (Operating_Cash_Flow + Investing_Cash_Flow + Financing_Cash_Flow) as Net_change_in_cash
FROM stock_financials_db.cash_flow_statement c
INNER JOIN stock_financials_db.stock_metadata s
 ON c.Ticker = s.Ticker;
;
  
  
-- 5. Query to rank energy companies by Free Cash Flow generation for the fiscal year 2025
SELECT 
 Ticker, 
 Fiscal_Year, 
 (Operating_Cash_Flow - Capital_Expenditures) AS Free_Cash_Flow
FROM `Stock_financials_db`.`Cash_Flow_Statement`
WHERE Fiscal_Year = 2025
ORDER BY Free_Cash_Flow DESC;


-- 6. Capital expenditure intensity (CapEx as a percentage of Operating Cash Flow) to evaluate reinvestment rates
SELECT 
  c.Ticker,
  s.Stock_Name,
  c.Fiscal_Year,
  c.Operating_Cash_Flow,
  c.Capital_Expenditures,
  CONCAT( ROUND((c.Capital_Expenditures / NULLIF(c.Operating_Cash_Flow, 0)) * 100, 2), '%') AS CapEx_To_OCF_Pct
FROM stock_financials_db.cash_flow_statement c
INNER JOIN stock_financials_db.stock_metadata s 
  ON c.Ticker = s.Ticker
ORDER BY CapEx_To_OCF_Pct DESC;


-- 7. Query to calculate Return on Assets (ROA) and Return on Equity (ROE) for energy companies in fiscal year 2025
SELECT 
    i.Ticker,
    s.Stock_Name,
    s.Region,
    i.Fiscal_Year,
    i.Net_Income,
    b.Total_Assets,
    b.Total_Stockholders_Equity,
    
    -- ROA (%)
    CONCAT( ROUND((i.Net_Income / NULLIF(b.Total_Assets, 0)) * 100, 2), '%') AS ROA_Pct,
    
    -- ROE (%)
    CONCAT( ROUND((i.Net_Income / NULLIF(b.Total_Stockholders_Equity, 0)) * 100, 2), '%') AS ROE_Pct
    
FROM stock_financials_db.income_statement i
JOIN stock_financials_db.balance_sheet b 
    ON i.Ticker = b.Ticker AND i.Fiscal_Year = b.Fiscal_Year
JOIN stock_financials_db.stock_metadata s
    ON i.Ticker = s.Ticker
WHERE i.Fiscal_Year = 2025
ORDER BY s.Region ;

