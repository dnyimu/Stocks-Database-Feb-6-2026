

CREATE TABLE Stocks_FEB_6_2026(
Stock_Name VARCHAR(60),
Ticker_Symbol VARCHAR(60),
Opening_Price DECIMAL(5,2),
Closing_Price DECIMAL(5,2),
Day_Return_Percentage DECIMAL(4,2),
Lowest_Price DECIMAL (6,2),
Highest_Price DECIMAL (6,2),
Volume INTEGER (10),
YTD_Return_Percentage DECIMAL(5,2),
Currency VARCHAR(60),
Fund_Manager VARCHAR (60)
);


--  ADD THE PERFORMANCE SUMMARY COLUMN TO MY ETF AND MY STOCKS TABLE AFTER THE DAY PERCENETAGE COLUMN

INSERT INTO Stocks_FEB_6_2026
VALUES
("Canadian National Railway Company" ,"CNR", 137.48 , 138.55 , 1.08 , 136.86 , 138.55 , 1405568, 1.81 ,"CAD", NULL),
( "Suncor Energy", "SU", 72.01 , 73.46, 1.02, 72, 73.55, 5512260, 20.49, "CAD", NULL),
("Canadian Imperial Bank of Commerce" , "CM", 130.28, 132.10, 2.60, 130.03, 132.12, 2332902, 5.42, "CAD", NULL),
("Telus Corporation" , "T" , 19.50, 19.32, -1.23, 19.17 , 19.52, 7262364, 8.11, "CAD", NULL),
("BCE INC", "BCE", 34.79, 34.25, -2.23, 34.21, 35.03, 6109796, 6.04, "CAD", NULL),
("Enbridge","ENB", 68.77, 68.74, -0.58, 68.43, 69.45, 12760433, 4.50, "CAD", NULL),
( "Microsoft Corporation", "MSFT", 399.17, 401.14, 1.90, 392.92, 401.79, 53515311, -17.05, "USD", NULL),
( "Proctor and Gamble", "PG", 158.24, 159.17, 0.35, 158.02, 159.98, 10178525, 11.07, "USD", NULL),
(" Draft Kings INC", "DKNG" , 25.98, 26.62, 4.31, 25.94, 27.53, 12838874, -22.75, "USD", NULL),
( "Neflix", "NFLX", 81.05, 82.20, 1.64, 80.65,82.49, 46154060, -12.33, "USD", NULL),
("NVIDIA", "NVDA", 176.69, 185.41, 7.92, 174.60, 187, 231346241, -0.58,"USD", NULL),
( "M&T Bank Corporation", "MTB", 236.17, 238.01, 1.74, 235.51, 238.54, 1069178, 18.13, "USD", NULL); 

-- Adding Performance Summary Column
ALTER table stocks_feb_6_2026
ADD
Performance_Summary Varchar(10);

-- Changing Position of Performance Summary Column in Table
ALTER TABLE stocks_feb_6_2026
MODIFY Performance_Summary Varchar (10)
AFTER Day_Return_Percentage;

-- Adding Values to Performance Summary

UPDATE stocks_feb_6_2026
SET Performance_Summary = "Profit"
WHERE Ticker_Symbol IN ("CNR", "SU","CM", "MSFT", "PG", "DKNG", "NFLX" , "NVDA", "MTB");

UPDATE stocks_feb_6_2026
SET Performance_Summary = "Loss"
WHERE Ticker_Symbol IN ("T","BCE", "ENB");

-- Deleting a row

DELETE 
from stocks_feb_6_2026
WHERE currency= "CAD";















