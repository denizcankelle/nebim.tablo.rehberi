-- Monthly sales, returns and net sales
-- Source: trInvoiceHeader, trInvoiceLine. Expense and service lines are included.
-- Amount = quantity x unit price. Discounts are not deducted and currencies are not converted; this is not accounting revenue.
-- Return quantities can be stored as positive or negative. ABS drops the sign, IsReturn sets the direction.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS START_DATE, CAST('2026-12-31' AS date) AS END_DATE
), LINES AS (
    SELECT YEAR(h.InvoiceDate) AS SALES_YEAR, MONTH(h.InvoiceDate) AS SALES_MONTH, h.IsReturn,
           ABS(l.Qty1) AS QTY, ABS(l.Qty1 * l.Price) AS AMOUNT
    FROM dbo.trInvoiceHeader h
    JOIN dbo.trInvoiceLine l ON l.InvoiceHeaderID = h.InvoiceHeaderID
    CROSS JOIN P
    WHERE h.ProcessCode IN ('R', 'WS')
      AND h.InvoiceDate >= P.START_DATE
      AND h.InvoiceDate < DATEADD(day, 1, P.END_DATE)
)
SELECT SALES_YEAR, SALES_MONTH,
       SUM(CASE WHEN IsReturn = 0 THEN QTY ELSE 0 END)        AS SOLD_QTY,
       SUM(CASE WHEN IsReturn = 1 THEN QTY ELSE 0 END)        AS RETURNED_QTY,
       SUM(CASE WHEN IsReturn = 1 THEN -QTY ELSE QTY END)  AS NET_QTY,
       SUM(CASE WHEN IsReturn = 0 THEN AMOUNT ELSE 0 END)         AS SALES_AMOUNT,
       SUM(CASE WHEN IsReturn = 1 THEN AMOUNT ELSE 0 END)         AS RETURN_AMOUNT,
       SUM(CASE WHEN IsReturn = 1 THEN -AMOUNT ELSE AMOUNT END)    AS NET_AMOUNT
FROM LINES
GROUP BY SALES_YEAR, SALES_MONTH
ORDER BY SALES_YEAR, SALES_MONTH;
