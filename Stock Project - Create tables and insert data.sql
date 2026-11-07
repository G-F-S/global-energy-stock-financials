-- Create the central financial database repository
CREATE DATABASE `Stock_financials_db`;

-- Select the active database for subsequent table creation statements
USE `Stock_financials_db`;

-- Create the metadata master table to store company profile details and regional attributes
CREATE TABLE `Stock_financials_db`.`Stock_Metadata` (
  `Ticker` VARCHAR(20) NOT NULL PRIMARY KEY, -- Ticker is the unique identifier (Primary Key)
  `Stock_Name` VARCHAR(100) NULL,
  `Sector` VARCHAR(50) NULL,
  `Industry` VARCHAR(50) NULL,
  `Region` VARCHAR(50) NULL,
  `Currency` VARCHAR(10) NULL
);

-- Create the balance sheet table to store annual asset, liability, and equity positions
CREATE TABLE `Stock_financials_db`.`Balance_Sheet` (
  `Ticker` VARCHAR(15) NOT NULL,
  `Fiscal_Year` INT NOT NULL,
  
  -- Assets
  `Cash_And_Short_Term_Investments` DECIMAL(18, 2) NULL,
  `Total_Current_Assets` DECIMAL(18, 2) NULL,
  `Total_Assets` DECIMAL(18, 2) NULL,
  
  -- Liabilities & Debt
  `Total_Current_Liabilities` DECIMAL(18, 2) NULL,
  `Total_Debt` DECIMAL(18, 2) NULL,
  `Total_Liabilities` DECIMAL(18, 2) NULL,
  
  -- Equity
  `Total_Stockholders_Equity` DECIMAL(18, 2) NULL,
  `Total_Equity` DECIMAL(18, 2) NULL,
  
  -- Primary & Foreign Keys
  PRIMARY KEY (`Ticker`, `Fiscal_Year`),
  FOREIGN KEY (`Ticker`) REFERENCES `Stock_financials_db`.`Stock_Metadata`(`Ticker`) ON DELETE CASCADE
);

-- Create the income statement table to track annual revenue, operating performance, and profitability
CREATE TABLE `Stock_financials_db`.`Income_Statement` (
  `Ticker` VARCHAR(15) NOT NULL,
  `Fiscal_Year` INT NOT NULL,
  
  -- Core Income Statement Metrics
  `Total_Revenue` DECIMAL(18, 2) NULL,
  `Cost_Of_Revenue` DECIMAL(18, 2) NULL,
  `Operating_Income` DECIMAL(18, 2) NULL,
  `Net_Income` DECIMAL(18, 2) NULL,
  `EBITDA` DECIMAL(18, 2) NULL,
  `EPS` DECIMAL(10, 2) NULL,           -- Earnings Per Share
  
  -- Primary & Foreign Keys
  PRIMARY KEY (`Ticker`, `Fiscal_Year`),
  FOREIGN KEY (`Ticker`) REFERENCES `Stock_financials_db`.`Stock_Metadata`(`Ticker`) ON DELETE CASCADE
);

-- Create the cash flow statement table to monitor liquidity movements across operating, investing, and financing activities
CREATE TABLE `Stock_financials_db`.`Cash_Flow_Statement` (
    `Ticker` VARCHAR(15) NOT NULL,
    `Fiscal_Year` INT NOT NULL,
    
    -- Core Financial Inputs
    `Operating_Cash_Flow` DECIMAL(18, 2) NULL,
    `Investing_Cash_Flow` DECIMAL(18, 2) NULL,
    `Financing_Cash_Flow` DECIMAL(18, 2) NULL,
    `Capital_Expenditures` DECIMAL(18, 2) NULL,

    -- Primary & Foreign Keys
    PRIMARY KEY (`Ticker`, `Fiscal_Year`),
    FOREIGN KEY (`Ticker`) REFERENCES `Stock_financials_db`.`Stock_Metadata`(`Ticker`) ON DELETE CASCADE
);

--- INSERT DATA

--- INSERT DATA in STOCK METADATA TABLE

-- Insert the 10 core energy companies (5 US and 5 European) into the metadata master table
INSERT INTO `Stock_financials_db`.`Stock_Metadata` 
(`Ticker`, `Stock_Name`, `Sector`, `Industry`, `Region`, `Currency`) 
VALUES 
-- Top 5 US Energy
('XOM',  'Exxon Mobil Corporation',    'Energy', 'Integrated Oil & Gas',     'North America', 'USD'),
('CVX',  'Chevron Corporation',        'Energy', 'Integrated Oil & Gas',     'North America', 'USD'),
('COP',  'ConocoPhillips',             'Energy', 'Exploration & Production', 'North America', 'USD'),
('OXY',  'Occidental Petroleum Corp.', 'Energy', 'Exploration & Production', 'North America', 'USD'),
('EOG',  'EOG Resources, Inc.',        'Energy', 'Exploration & Production', 'North America', 'USD'),

-- Top 5 European Energy
('SHEL', 'Shell plc',                  'Energy', 'Integrated Oil & Gas',     'Europe',        'USD'),
('TTE',  'TotalEnergies SE',           'Energy', 'Integrated Oil & Gas',     'Europe',        'USD'),
('BP',   'BP plc',                     'Energy', 'Integrated Oil & Gas',     'Europe',        'USD'),
('EQNR', 'Equinor ASA',                'Energy', 'Integrated Oil & Gas',     'Europe',        'USD'),
('ENI',  'Eni S.p.A.',                 'Energy', 'Integrated Oil & Gas',     'Europe',        '');
;


-- INSERT DATA ON BALANCE SHEET TABLE

-- Insert multi-year (2021-2025) balance sheet financial line items for ExxonMobil (XOM)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('XOM', 2021, 6802000000, 59154000000, 338923000000, 56643000000, 47704000000, 163240000000, 168577000000, 175683000000),

-- Fiscal Year 2022
('XOM', 2022, 29665000000, 97631000000, 369067000000, 69045000000, 41193000000, 166594000000, 195049000000, 202473000000),

-- Fiscal Year 2023
('XOM', 2023, 31568000000, 96609000000, 376317000000, 65316000000, 41573000000, 163779000000, 204802000000, 212538000000),

-- Fiscal Year 2024
('XOM', 2024, 23187000000, 91990000000, 453475000000, 70307000000, 41710000000, 182869000000, 263705000000, 270606000000),

-- Fiscal Year 2025
('XOM', 2025, 10681000000, 83382000000, 448980000000, 72330000000, 43537000000, 182354000000, 259386000000, 266626000000)
;


-- Insert multi-year (2021-2025) balance sheet financial line items for Chevron (CVX)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('CVX', 2021, 5675000000, 33738000000, 239535000000, 26791000000, 27450000000, 99595000000, 139067000000, 139940000000),

-- Fiscal Year 2022
('CVX', 2022, 17901000000, 50343000000, 257709000000, 34208000000, 23340000000, 97467000000, 159282000000, 160242000000),

-- Fiscal Year 2023
('CVX', 2023, 8223000000, 41128000000, 261632000000, 32258000000, 20840000000, 99703000000, 160957000000, 161929000000),

-- Fiscal Year 2024
('CVX', 2024, 6785000000, 40911000000, 256938000000, 38558000000, 24540000000, 103781000000, 152318000000, 153157000000),

-- Fiscal Year 2025
('CVX', 2025, 6297000000, 38552000000, 324012000000, 33387000000, 40760000000, 131836000000, 186450000000, 192176000000)
;

-- Insert multi-year (2021-2025) balance sheet financial line items for Occidental Petroleum (OXY)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('OXY', 2021, 2764000000, 10211000000, 75036000000, 8324000000, 30388000000, 54709000000, 20327000000, 20327000000),

-- Fiscal Year 2022
('OXY', 2022, 984000000, 8886000000, 72609000000, 7757000000, 20765000000, 42524000000, 30085000000, 30085000000),

-- Fiscal Year 2023
('OXY', 2023, 1426000000, 8375000000, 74008000000, 9148000000, 20911000000, 43659000000, 30250000000, 30349000000),

-- Fiscal Year 2024
('OXY', 2024, 2132000000, 9070000000, 85445000000, 9521000000, 26920000000, 50965000000, 34159000000, 34480000000),

-- Fiscal Year 2025
('OXY', 2025, 1968000000, 8827000000, 84186000000, 9428000000, 23351000000, 47588000000, 36034000000, 36598000000)
;

-- Insert multi-year (2021-2025) balance sheet financial line items for ConocoPhillips (COP)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('COP', 2021, 6591000000, 16050000000, 90661000000, 12021000000, 19530000000, 45255000000, 45406000000, 45406000000),

-- Fiscal Year 2022
('COP', 2022, 9243000000, 18749000000, 93829000000, 12847000000, 16640000000, 45826000000, 48003000000, 48003000000),

-- Fiscal Year 2023
('COP', 2023, 6606000000, 14330000000, 95924000000, 10005000000, 18940000000, 46645000000, 49279000000, 49279000000),

-- Fiscal Year 2024
('COP', 2024, 6114000000, 15647000000, 122780000000, 12124000000, 24320000000, 57984000000, 64796000000, 64796000000),

-- Fiscal Year 2025
('COP', 2025, 6981000000, 15532000000, 121939000000, 11972000000, 23440000000, 57452000000, 64487000000, 64487000000)
;

-- Insert multi-year (2021-2025) balance sheet financial line items for EOG Resources (EOG)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('EOG', 2021, 5738000000, 8584000000, 38236000000, 4042000000, 5618000000, 16056000000, 22180000000, 22180000000),

-- Fiscal Year 2022
('EOG', 2022, 7713000000, 10475000000, 41371000000, 5513000000, 5370000000, 16592000000, 24779000000, 24779000000),

-- Fiscal Year 2023
('EOG', 2023, 7358000000, 9935000000, 43857000000, 4074000000, 4120000000, 15767000000, 28090000000, 28090000000),

-- Fiscal Year 2024
('EOG', 2024, 8506000000, 11230000000, 47186000000, 5354000000, 5070000000, 17835000000, 29351000000, 29351000000),

-- Fiscal Year 2025
('EOG', 2025, 4583000000, 7656000000, 51799000000, 4691000000, 8410000000, 21966000000, 29833000000, 29833000000)
;


-- Insert multi-year (2021-2025) balance sheet financial line items for SHELL (SHEL)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('SHEL', 2021, 37002000000, 128765000000, 404379000000, 95547000000, 106284000000, 229053000000, 171966000000, 175326000000),

-- Fiscal Year 2022
('SHEL', 2022, 40248000000, 165937000000, 443024000000, 121311000000, 83800000000, 250426000000, 190473000000, 192598000000),

-- Fiscal Year 2023
('SHEL', 2023, 38349000000, 134115000000, 406270000000, 95467000000, 81540000000, 217908000000, 186607000000, 188362000000),

-- Fiscal Year 2024
('SHEL', 2024, 36252000000, 127926000000, 387609000000, 95034000000, 77080000000, 207441000000, 178307000000, 180168000000),

-- Fiscal Year 2025
('SHEL', 2025, 31374000000, 107173000000, 370350000000, 82415000000, 75640000000, 195031000000, 174392000000, 175319000000)
;

DELETE FROM `Stock_financials_db`.`Balance_Sheet`
WHERE `Ticker` = 'SHEL';


-- Insert multi-year (2021-2025) balance sheet financial line items for Total Energies (TTE)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('TTE', 2021, 30812000000, 111136000000, 293458000000, 95102000000, 53420000000, 178459000000, 111736000000, 114999000000),

-- Fiscal Year 2022
('TTE', 2022, 42654000000, 125724000000, 303864000000, 109778000000, 57020000000, 189294000000, 111724000000, 114570000000),

-- Fiscal Year 2023
('TTE', 2023, 32605000000, 99529000000, 283654000000, 88785000000, 47870000000, 164201000000, 116753000000, 119453000000),

-- Fiscal Year 2024
('TTE', 2024, 31540000000, 96571000000, 285487000000, 87960000000, 51240000000, 165232000000, 117858000000, 120255000000),

-- Fiscal Year 2025
('TTE', 2025, 28952000000, 89469000000, 291055000000, 92563000000, 60070000000, 173532000000, 114883000000, 117523000000)
;


-- Insert multi-year (2021-2025) balance sheet financial line items for Eni (ENI)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('ENI', 2021, 24432000000, 57877000000, 137765000000, 44002000000, 46257000000, 93246000000, 44437000000, 44519000000),

-- Fiscal Year 2022
('ENI', 2022, 29985000000, 61861000000, 152130000000, 49531000000, 31870000000, 96900000000, 54759000000, 55230000000),

-- Fiscal Year 2023
('ENI', 2023, 24547000000, 49314000000, 142606000000, 38612000000, 34070000000, 88962000000, 53184000000, 53644000000),

-- Fiscal Year 2024
('ENI', 2024, 20387000000, 44002000000, 146939000000, 38677000000, 36840000000, 91291000000, 52785000000, 55648000000),

-- Fiscal Year 2025
('ENI', 2025, 18460000000, 48867000000, 137069000000, 36815000000, 34200000000, 84282000000, 47940000000, 52787000000)
;

-- Insert multi-year (2021-2025) balance sheet financial line items for Equinor (EQNR)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('EQNR', 2021, 33279000000, 62501000000, 147120000000, 39139000000, 41615000000, 108096000000, 39010000000, 39024000000),

-- Fiscal Year 2022
('EQNR', 2022, 39314000000, 78167000000, 158021000000, 43805000000, 32170000000, 104032000000, 53988000000, 53989000000),

-- Fiscal Year 2023
('EQNR', 2023, 37294000000, 62055000000, 143580000000, 36191000000, 31800000000, 95080000000, 48490000000, 48500000000),

-- Fiscal Year 2024
('EQNR', 2024, 21238000000, 53194000000, 131141000000, 36048000000, 30100000000, 88761000000, 42342000000, 42380000000),

-- Fiscal Year 2025
('EQNR', 2025, 19333000000, 38941000000, 131727000000, 30780000000, 31220000000, 91230000000, 40424000000, 40497000000)
;

-- Insert multi-year (2021-2025) balance sheet financial line items for BP plc (BP)
INSERT INTO `Stock_financials_db`.`Balance_Sheet` (
  `Ticker`, `Fiscal_Year`, `Cash_And_Short_Term_Investments`, `Total_Current_Assets`, `Total_Assets`, `Total_Current_Liabilities`, `Total_Debt`, `Total_Liabilities`, `Total_Stockholders_Equity`, `Total_Equity`
) VALUES
-- Fiscal Year 2021
('BP', 2021, 26221000000, 92590000000, 287272000000, 80287000000, 83708000000, 196833000000, 75463000000, 90439000000),

-- Fiscal Year 2022
('BP', 2022, 23907000000, 107688000000, 288120000000, 99018000000, 55490000000, 205130000000, 67553000000, 82990000000),

-- Fiscal Year 2023
('BP', 2023, 28591000000, 104146000000, 280294000000, 86078000000, 63080000000, 194801000000, 70283000000, 85493000000),

-- Fiscal Year 2024
('BP', 2024, 34525000000, 102834000000, 282228000000, 82241000000, 71550000000, 203910000000, 59246000000, 78318000000),

-- Fiscal Year 2025
('BP', 2025, 31989000000, 101786000000, 278526000000, 80581000000, 72530000000, 204526000000, 53052000000, 74000000000)
;

-- INSERT DATA ON INCOME_STATEMENT TABLE

-- Insert multi-year (2021-2025) income statement financial performance metrics for Chevron Corporation (CVX)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('CVX', 2021, 155606000000, 107297000000, 16180000000, 15625000000, 39250000000, 8.15),

-- Fiscal Year 2022
('CVX', 2022, 235717000000, 161735000000, 39950000000, 35465000000, 65000000000, 18.36),

-- Fiscal Year 2023
('CVX', 2023, 196913000000, 136522000000, 26229000000, 21369000000, 44610000000, 11.41),

-- Fiscal Year 2024
('CVX', 2024, 193414000000, 136488000000, 18917000000, 17661000000, 44300000000, 9.76),

-- Fiscal Year 2025
('CVX', 2025, 184432000000, 128346000000, 16674000000, 12299000000, 41420000000, 6.65)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for Exxon Mobile Corporation (XOM)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('XOM', 2021, 276692000000, 211806000000, 24019000000, 23040000000, 52790000000, 5.39),

-- Fiscal Year 2022
('XOM', 2022, 398675000000, 295608000000, 64028000000, 55740000000, 102590000000, 13.26),

-- Fiscal Year 2023
('XOM', 2023, 334697000000, 250555000000, 44461000000, 36010000000, 74270000000, 8.89),

-- Fiscal Year 2024
('XOM', 2024, 339247000000, 262505000000, 39652000000, 33680000000, 73310000000, 7.84),

-- Fiscal Year 2025
('XOM', 2025, 323905000000, 252665000000, 33938000000, 28844000000, 67860000000, 6.70)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for Exxon Occidental Petroleum (OXY)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('OXY', 2021, 25956000000, 18106000000, 4665000000, 1512000000, 13600000000, 1.62),

-- Fiscal Year 2022
('OXY', 2022, 36634000000, 18989000000, 13665000000, 12421000000, 21920000000, 13.41),

-- Fiscal Year 2023
('OXY', 2023, 28257000000, 18148000000, 6414000000, 3750000000, 14100000000, 4.22),

-- Fiscal Year 2024
('OXY', 2024, 26725000000, 17175000000, 5593000000, 2364000000, 12450000000, 2.59),

-- Fiscal Year 2025
('OXY', 2025, 21593000000, 14050000000, 3722000000, 1612000000, 11450000000, 1.65)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for ConocoPhillips (COP)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('COP', 2021, 45828000000, 31060000000, 12071000000, 8079000000, 21010000000, 6.09),

-- Fiscal Year 2022
('COP', 2022, 78494000000, 48481000000, 25462000000, 18620000000, 36590000000, 14.62),

-- Fiscal Year 2023
('COP', 2023, 56141000000, 37938000000, 15026000000, 10922000000, 25370000000, 9.08),

-- Fiscal Year 2024
('COP', 2024, 54745000000, 38362000000, 12783000000, 9218000000, 24020000000, 7.82),

-- Fiscal Year 2025
('COP', 2025, 58944000000, 44156000000, 11342000000, 7961000000, 25260000000, 6.36)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for EOG Resources (EOG)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('EOG', 2021, 19669000000, 6208000000, 7613000000, 4664000000, 9760000000, 8.03),

-- Fiscal Year 2022
('EOG', 2022, 29492000000, 6460000000, 14256000000, 7759000000, 13540000000, 13.31),

-- Fiscal Year 2023
('EOG', 2023, 23182000000, 6566000000, 8892000000, 7594000000, 13090000000, 13.07),

-- Fiscal Year 2024
('EOG', 2024, 23378000000, 7402000000, 8253000000, 6403000000, 12190000000, 11.31),

-- Fiscal Year 2025
('EOG', 2025, 22582000000, 8270000000, 7250000000, 4980000000, 10850000000, 9.17)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for Shell (SHEL)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('SHEL', 2021, 261504000000, 225655000000, 22283000000, 20101000000, 59500000000, 5.18),

-- Fiscal Year 2022
('SHEL', 2022, 381314000000, 302535000000, 63109000000, 42309000000, 86200000000, 11.52),

-- Fiscal Year 2023
('SHEL', 2023, 316620000000, 269413000000, 30737000000, 19359000000, 57790000000, 5.76),

-- Fiscal Year 2024
('SHEL', 2024, 284312000000, 238371000000, 29992000000, 16094000000, 55020000000, 5.10),

-- Fiscal Year 2025
('SHEL', 2025, 266886000000, 224391000000, 27582000000, 17837000000, 54590000000, 6.06)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for Total Energies (TTE)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('TTE', 2021, 184634000000, 132626000000, 23925000000, 16032000000, 41820000000, 5.95),

-- Fiscal Year 2022
('TTE', 2022, 263310000000, 182099000000, 49693000000, 20526000000, 57900000000, 7.91),

-- Fiscal Year 2023
('TTE', 2023, 218945000000, 156572000000, 30857000000, 21384000000, 48980000000, 8.72),

-- Fiscal Year 2024
('TTE', 2024, 195610000000, 140078000000, 24105000000, 15758000000, 40490000000, 6.74),

-- Fiscal Year 2025
('TTE', 2025, 182344000000, 130497000000, 19925000000, 13127000000, 37740000000, 5.84)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for BP plc (BP)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('BP', 2021, 157739000000, 134879000000, 10672000000, 7563000000, 31970000000, 2.25),

-- Fiscal Year 2022
('BP', 2022, 241392000000, 186296000000, 41447000000, -2488000000, 31320000000, -0.79),

-- Fiscal Year 2023
('BP', 2023, 210130000000, 162058000000, 31049000000, 15238000000, 41870000000, 5.27),

-- Fiscal Year 2024
('BP', 2024, 189185000000, 158946000000, 13615000000, 390000000, 25210000000, 0.14),

-- Fiscal Year 2025
('BP', 2025, 189335000000, 155806000000, 15808000000, 54000000, 29090000000, 0.02)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for Eni (ENI)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('ENI', 2021, 76575000000, 62612000000, 10796000000, 5726000000, 18240000000, 3.22),

-- Fiscal Year 2022
('ENI', 2022, 132512000000, 109734000000, 19810000000, 13778000000, 30140000000, 7.92),

-- Fiscal Year 2023
('ENI', 2023, 93717000000, 81315000000, 9017000000, 4671000000, 18400000000, 2.82),

-- Fiscal Year 2024
('ENI', 2024, 88797000000, 78714000000, 6653000000, 2523000000, 15350000000, 1.58),

-- Fiscal Year 2025
('ENI', 2025, 82151000000, 74405000000, 4506000000, 2402000000, 14100000000, 1.56)
;

-- Insert multi-year (2021-2025) income statement financial performance metrics for EQUINOR (EQNR)
INSERT INTO `Stock_financials_db`.`Income_Statement` (
  `Ticker`, `Fiscal_Year`, `Total_Revenue`, `Cost_Of_Revenue`, `Operating_Income`, `Net_Income`, `EBITDA`, `EPS`
) VALUES
-- Fiscal Year 2021
('EQNR', 2021, 88744000000, 46879000000, 32951000000, 8563000000, 43960000000, 2.64),

-- Fiscal Year 2022
('EQNR', 2022, 149004000000, 60197000000, 77741000000, 28746000000, 84800000000, 9.06),

-- Fiscal Year 2023
('EQNR', 2023, 106848000000, 58809000000, 35233000000, 11885000000, 46130000000, 3.93),

-- Fiscal Year 2024
('EQNR', 2024, 102502000000, 59875000000, 30354000000, 8806000000, 40150000000, 3.12),

-- Fiscal Year 2025
('EQNR', 2025, 105828000000, 67482000000, 24730000000, 5043000000, 37360000000, 1.94)
;

-- INSERT DATA IN CASH FLOW STATEMENT TABLE

-- Insert multi-year (2021-2025) cash flow statement line items for Chevron Corporation (CVX)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('CVX', 2021, 29187000000, -5865000000, -23113000000, 8056000000),

-- Fiscal Year 2022
('CVX', 2022, 49602000000, -12108000000, -24978000000, 11974000000),

-- Fiscal Year 2023
('CVX', 2023, 35609000000, -15232000000, -30109000000, 15829000000),

-- Fiscal Year 2024
('CVX', 2024, 31492000000, -8936000000, -23472000000, 16448000000),

-- Fiscal Year 2025
('CVX', 2025, 33939000000, -15911000000, -19063000000, 17347000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for Exxon Mobile (XOM)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('XOM', 2021, 48129000000, -10235000000, -35423000000, 12076000000),

-- Fiscal Year 2022
('XOM', 2022, 76797000000, -14742000000, -39114000000, 18407000000),

-- Fiscal Year 2023
('XOM', 2023, 55369000000, -19274000000, -34297000000, 21919000000),

-- Fiscal Year 2024
('XOM', 2024, 55022000000, -19938000000, -42789000000, 24306000000),

-- Fiscal Year 2025
('XOM', 2025, 51970000000, -25927000000, -39081000000, 28358000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for Occidental Petroleum (OXY)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- 2021
('OXY', '2021', 10434000000, -1253000000, -8572000000, 3200000000),

-- 2022
('OXY', '2022', 16810000000, -4872000000, -13715000000, 4500000000),

-- 2023
('OXY', '2023', 12308000000, -6980000000, -4890000000, 5700000000),

-- 2024
('OXY', '2024', 11439000000, -14590000000, 3840000000, 6260000000),

-- 2025
('OXY', '2025', 10532000000, -5799000000, -4844000000, 6430000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for ConocoPhillips (CVX)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('COP', 2021, 16996000000, -8544000000, -6335000000, 5324000000),

-- Fiscal Year 2022
('COP', 2022, 28314000000, -8741000000, -18053000000, 10159000000),

-- Fiscal Year 2023
('COP', 2023, 19965000000, -12000000000, -8661000000, 11248000000),

-- Fiscal Year 2024
('COP', 2024, 20124000000, -11150000000, -8835000000, 12118000000),

-- Fiscal Year 2025
('COP', 2025, 19796000000, -8836000000, -10102000000, 12553000000)
;


-- Insert multi-year (2021-2025) cash flow statement line items for EOG Resources (EOG)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('EOG', 2021, 8791000000, -3419000000, -3493000000, 3850000000),

-- Fiscal Year 2022
('EOG', 2022, 11093000000, -5056000000, -5273000000, 5000000000),

-- Fiscal Year 2023
('EOG', 2023, 11340000000, -6340000000, -5694000000, 6185000000),

-- Fiscal Year 2024
('EOG', 2024, 12143000000, -5967000000, -4361000000, 6372000000),

-- Fiscal Year 2025
('EOG', 2025, 10044000000, -10936000000, -2804000000, 6594000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for Shell (SHEL)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- 2021
('SHEL', '2021', 45104000000, -4761000000, -34664000000, 19000000000),

-- 2022
('SHEL', '2022', 68414000000, -22448000000, -41954000000, 22600000000),

-- 2023
('SHEL', '2023', 54191000000, -17734000000, -38235000000, 22993000000),

-- 2024
('SHEL', '2024', 54687000000, -15155000000, -38435000000, 19601000000),

-- 2025
('SHEL', '2025', 42863000000, -16811000000, -35812000000, 18947000000)
;


-- Insert multi-year (2021-2025) cash flow statement line items for Eni (ENI)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- 2021
('ENI', '2021', 12861000000, -12022000000, -2039000000, 5234000000),

-- 2022
('ENI', '2022', 17460000000, -7018000000, -8542000000, 8060000000),

-- 2023
('ENI', '2023', 15119000000, -9365000000, -5668000000, 9220000000),

-- 2024
('ENI', '2024', 13092000000, -9817000000, -5380000000, 8490000000),

-- 2025
('ENI', '2025', 13330000000, -9298000000, -3596000000, 9230000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for Total Energies (TTE)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- 2021
('TTE', '2021', 30410000000, -13656000000, -25497000000, 11573000000),

-- 2022 
('TTE', '2022', 47370000000, -15120000000, -19270000000, 15690000000),

-- 2023
('TTE', '2023', 40680000000, -16450000000, -29730000000, 17720000000),

-- 2024
('TTE', '2024', 30850000000, -17330000000, -14430000000, 14910000000),

-- 2025
('TTE', '2025', 27340000000, -18130000000, -9930000000, 16950000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for Equinor (EQNR)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('EQNR', 2021, 28816000000, -16211000000, -4836000000, 8040000000),

-- Fiscal Year 2022
('EQNR', 2022, 35136000000, -15863000000, -15414000000, 8611000000),

-- Fiscal Year 2023
('EQNR', 2023, 24701000000, -12409000000, -18142000000, 10575000000),

-- Fiscal Year 2024
('EQNR', 2024, 20110000000, -3532000000, -17741000000, 12177000000),

-- Fiscal Year 2025
('EQNR', 2025, 19971000000, -9596000000, -11526000000, 13994000000)
;

-- Insert multi-year (2021-2025) cash flow statement line items for BP plc (BP)
INSERT INTO `Stock_financials_db`.`Cash_Flow_Statement` (
  `Ticker`, `Fiscal_Year`, `Operating_Cash_Flow`, `Investing_Cash_Flow`, `Financing_Cash_Flow`, `Capital_Expenditures`
) VALUES
-- Fiscal Year 2021
('BP', 2021, 23612000000, -5694000000, -18079000000, 10887000000),

-- Fiscal Year 2022
('BP', 2022, 40932000000, -13713000000, -28021000000, 12069000000),

-- Fiscal Year 2023
('BP', 2023, 32039000000, -14872000000, -13359000000, 14285000000),

-- Fiscal Year 2024
('BP', 2024, 27297000000, -13250000000, -7297000000, 15297000000),

-- Fiscal Year 2025
('BP', 2025, 24493000000, -11504000000, -15880000000, 13221000000)
;



