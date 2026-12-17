/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Sales Order (SO21) vs Sales Invoice (SI21) tagged by Fixed Asset serial number.
          Shows, per Sales Order, how much has been invoiced against it and whether it EXCEEDS the SO value.
          Also lists the breakdown per serial number (FAMST) so you can see which serial consumed the SO.

    EXEC usp_SO_Serial_Exceed_Report
            @strFyCode  = N'CFY',
            @strFmDate  = N'2026-01-01',
            @strToDate  = N'2026-12-31',
            @strSerial  = NULL,          -- optional: one serial number
            @strSoDocNo = NULL,          -- optional: one SO number
            @bExceedOnly= 0              -- 1 = only SOs that exceed

ASSUMPTIONS - please verify (names taken from the sample data you pasted):
  1. Header table  = dbo.SALES_HEADER            (SAL_* columns)
     Detail table  = dbo.SALES_DETAILS    (SALDET_* columns)
     Fixed assets  = dbo.FA_MASTER (FAMST_* columns)
     -> If your physical table names differ, change them in the 3 places marked [TABLE].
  2. The serial number on the invoice line is stored in SALDET_SUPERVISOR_DOCNO
     (in your sample, 'AB1135N/2025' sits in that column position). Change @SerialCol below if it is another column.
  3. Invoice line is linked to its SO through SALDET_PREVIOUS_FYCODE / DOCTYPE / DOCNO (CFY / SO21 / 1001).
  4. SO value  = SAL_NET_AMOUNT of the SO header (incl. VAT).
     Invoiced  = SALDET_AMOUNT + SALDET_VAT_AMOUNT of the linked SI lines (incl. VAT).
-----------------------------------------------------------------------------------------------------------------------
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_SO_Serial_Exceed_Report]
(
    @strFyCode   NVARCHAR(6)   = 'CFY',
    @strFmDate   NVARCHAR(30)  = NULL,   -- SO date from
    @strToDate   NVARCHAR(30)  = NULL,   -- SO date to
    @strSerial   NVARCHAR(100) = NULL,
    @strSoDocNo  NVARCHAR(50)  = NULL,
    @bExceedOnly BIT           = 0       -- 1 = only lines / SOs that exceed
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @dtFm DATETIME = CASE WHEN ISDATE(@strFmDate) = 1 THEN CONVERT(DATETIME, @strFmDate) END,
            @dtTo DATETIME = CASE WHEN ISDATE(@strToDate) = 1 THEN CONVERT(DATETIME, @strToDate) END;

    -- Invoice lines linked to an SO line (line level), with serial
    IF OBJECT_ID('tempdb..#inv') IS NOT NULL DROP TABLE #inv;
    SELECT  d.SALDET_PREVIOUS_FYCODE  AS SoFy,
            d.SALDET_PREVIOUS_DOCNO   AS SoNo,
            d.SALDET_PREVIOUS_DOCSRNO AS SoSrNo,
            d.SALDET_SUPERVISOR_DOCNO AS SerialNo,            -- serial column
            d.SALDET_DOCNO            AS SiNo,
            h.SAL_DOCDATE             AS SiDate,
            d.SALDET_QTY              AS Qty,
            ISNULL(d.SALDET_AMOUNT,0) + ISNULL(d.SALDET_VAT_AMOUNT,0) AS LineValue
    INTO    #inv
    FROM    dbo.SALES_DETAILS d WITH (NOLOCK)
    JOIN    dbo.SALES_HEADER  h WITH (NOLOCK)
            ON  h.SAL_FYCODE = d.SALDET_FYCODE AND h.SAL_DOCTYPE = d.SALDET_DOCTYPE AND h.SAL_DOCNO = d.SALDET_DOCNO
    WHERE   d.SALDET_DOCTYPE = 'SI21' AND d.SALDET_PREVIOUS_DOCTYPE = 'SO21';

    -- SO total vs total invoiced (for the SO-level columns)
    IF OBJECT_ID('tempdb..#sotot') IS NOT NULL DROP TABLE #sotot;
    SELECT  so.SAL_FYCODE AS SoFy, so.SAL_DOCNO AS SoNo,
            CAST(so.SAL_NET_AMOUNT AS NUMERIC(18,3)) AS SoTotal,
            CAST(ISNULL((SELECT SUM(i.LineValue) FROM #inv i
                         WHERE i.SoFy = so.SAL_FYCODE AND i.SoNo = so.SAL_DOCNO),0) AS NUMERIC(18,3)) AS SoInvoicedTotal
    INTO    #sotot
    FROM    dbo.SALES_HEADER so WITH (NOLOCK)
    WHERE   so.SAL_DOCTYPE = 'SO21' AND so.SAL_FYCODE = @strFyCode;

    -- ONE LIST: item (SO line) x serial
    ;WITH x AS
    (
        SELECT  so.SAL_DOCNO                         AS SoNo,
                so.SAL_DOCDATE                       AS SoDate,
                so.SAL_SUBLEDGER_DOCNO               AS CustomerCode,
                so.SAL_CUSTOMER_NAME                 AS CustomerName,
                so.SAL_REF1                          AS PoNo,
                sd.SALDET_DOCSRNO                    AS SoLineNo,
                sd.SALDET_STOCK_DOCNO                AS ItemCode,
                sd.SALDET_STOCK_DESC                 AS ItemDescription,
                sd.SALDET_LOCATION_DOCNO             AS Branch,
                sd.SALDET_UNIT_DOCNO                 AS Unit,
                sd.SALDET_QTY                        AS SoQty,
                sd.SALDET_RATE                       AS SoRate,
                ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0) AS SoLineValue,
                i.SerialNo,
                fa.FAMST_DESC                        AS AssetDescription,
                MIN(i.SiDate)                        AS FirstInvoiceDate,
                COUNT(DISTINCT i.SiNo)               AS InvoiceCount,
                STRING_AGG(CAST(i.SiNo AS NVARCHAR(30)), ', ') AS InvoiceNos,
                SUM(i.Qty)                           AS InvQty,
                SUM(i.LineValue)                     AS InvValue,
                t.SoTotal, t.SoInvoicedTotal
        FROM    dbo.SALES_HEADER  so WITH (NOLOCK)
        JOIN    dbo.SALES_DETAILS sd WITH (NOLOCK)
                ON  sd.SALDET_FYCODE = so.SAL_FYCODE AND sd.SALDET_DOCTYPE = so.SAL_DOCTYPE AND sd.SALDET_DOCNO = so.SAL_DOCNO
        JOIN    #sotot t ON t.SoFy = so.SAL_FYCODE AND t.SoNo = so.SAL_DOCNO
        LEFT JOIN #inv i
                ON  i.SoFy = sd.SALDET_FYCODE AND i.SoNo = sd.SALDET_DOCNO AND i.SoSrNo = sd.SALDET_DOCSRNO
        LEFT JOIN dbo.FA_MASTER fa WITH (NOLOCK) ON fa.FAMST_DET_NO1 = i.SerialNo
        WHERE   so.SAL_DOCTYPE = 'SO21' AND so.SAL_FYCODE = @strFyCode
          AND   (@dtFm IS NULL OR so.SAL_DOCDATE >= @dtFm)
          AND   (@dtTo IS NULL OR so.SAL_DOCDATE <  DATEADD(DAY,1,@dtTo))
          AND   (@strSoDocNo IS NULL OR so.SAL_DOCNO = @strSoDocNo)
          AND   (@strSerial  IS NULL OR i.SerialNo = @strSerial)
        GROUP BY so.SAL_DOCNO, so.SAL_DOCDATE, so.SAL_SUBLEDGER_DOCNO, so.SAL_CUSTOMER_NAME, so.SAL_REF1,
                 sd.SALDET_DOCSRNO, sd.SALDET_STOCK_DOCNO, sd.SALDET_STOCK_DESC, sd.SALDET_LOCATION_DOCNO,
                 sd.SALDET_UNIT_DOCNO, sd.SALDET_QTY, sd.SALDET_RATE, sd.SALDET_AMOUNT, sd.SALDET_VAT_AMOUNT,
                 i.SerialNo, fa.FAMST_DESC, t.SoTotal, t.SoInvoicedTotal
    )
    SELECT  x.SoNo, x.SoDate, x.CustomerCode, x.CustomerName, x.PoNo, x.Branch,
            x.SoLineNo, x.ItemCode, x.ItemDescription, x.Unit,
            x.SerialNo, x.AssetDescription,
            x.SoQty, x.SoRate, x.SoLineValue,
            ISNULL(x.InvQty,0)                          AS InvoicedQty,
            CAST(ISNULL(x.InvValue,0) AS NUMERIC(18,3)) AS InvoicedValue,
            x.SoQty       - ISNULL(x.InvQty,0)          AS BalanceQty,
            x.SoLineValue - ISNULL(x.InvValue,0)        AS BalanceValue,
            CASE WHEN ISNULL(x.InvValue,0) > x.SoLineValue THEN x.InvValue - x.SoLineValue ELSE 0 END AS ExcessValue,
            CASE WHEN ISNULL(x.InvQty,0)   > x.SoQty       THEN x.InvQty   - x.SoQty       ELSE 0 END AS ExcessQty,
            CASE WHEN x.InvValue IS NULL                   THEN 'NOT INVOICED'
                 WHEN x.InvValue > x.SoLineValue OR x.InvQty > x.SoQty THEN 'EXCEEDED'
                 WHEN x.InvValue = x.SoLineValue           THEN 'FULLY INVOICED'
                 ELSE 'WITHIN LIMIT' END                AS LineStatus,
            x.SoTotal                                   AS SoTotalValue,
            x.SoInvoicedTotal                           AS SoTotalInvoiced,
            x.SoTotal - x.SoInvoicedTotal               AS SoBalance,
            CASE WHEN x.SoInvoicedTotal > x.SoTotal THEN 'EXCEEDED' ELSE 'WITHIN LIMIT' END AS SoStatus,
            x.InvoiceCount, x.InvoiceNos, x.FirstInvoiceDate
    FROM    x
    WHERE   @bExceedOnly = 0
         OR x.InvValue > x.SoLineValue OR x.InvQty > x.SoQty OR x.SoInvoicedTotal > x.SoTotal
    ORDER BY x.SoDate DESC, x.SoNo, x.SoLineNo, x.SerialNo;
END
GO
