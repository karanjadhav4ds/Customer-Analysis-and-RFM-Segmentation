---Creating table

CREATE TABLE Year2009to2010 (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INTEGER,
    InvoiceDate TIMESTAMP,
    Price NUMERIC(10,2),
    CustomerID INTEGER,
    Country VARCHAR(100)
);



CREATE TABLE Year2010to2011 (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INTEGER,
    InvoiceDate TIMESTAMP,
    Price NUMERIC(10,2),
    CustomerID INTEGER,
    Country VARCHAR(100)
);

select * from Year2009to2010
select * from Year2010to2011


select count(*) from Year2009to2010
select count(*) from Year2010to2011



-- COMBINE BOTH YEARS AND CONVERT TYPES SAFELY

SELECT
    Invoice, StockCode, Description, Quantity,
    CustomerID, Country

INTO RetailCombined
FROM Year2009to2010

UNION ALL

SELECT
    Invoice, StockCode, Description, Quantity,
    CustomerID, Country

FROM Year2010to2011;



-- CHECK 1 - MISSING CUSTOMERID

SELECT COUNT(*) AS Missing_CustomerID
FROM RetailCombined
WHERE CustomerID IS NULL;



-- CHECK 2 - NEGATIVE OR ZERO QUANTITY

SELECT COUNT(*) AS Negative_Qty
FROM RetailCombined
WHERE Quantity <= 0;


-- CHECK 3 - MISSING DESCRIPTION

SELECT COUNT(*) AS Missing_Description
FROM RetailCombined
WHERE Description IS NULL;


-- CHECK 4 - EXACT DUPLICATE ROWS

SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country,
       COUNT(*) AS ExactDuplicateCount
FROM RetailCombined
GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country
HAVING COUNT(*) > 1;




-- DEDUPLICATE AND PRODUCE THE FINAL CLEANED TABLE

WITH Deduped AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country
            ORDER BY (SELECT NULL)
        ) AS RowNum

    FROM RetailCombined
)

SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country, SourceSheet
INTO RetailCleaned
FROM Deduped
WHERE RowNum = 1;