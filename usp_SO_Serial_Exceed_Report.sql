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
    @strFyCode   NVARCHAR(6),
    @strFmDate   NVARCHAR(30)  = NULL,
    @strToDate   NVARCHAR(30)  = NULL,
    @strSerial   NVARCHAR(100) = NULL,
    @strSoDocNo  NVARCHAR(50)  = NULL,
    @bExceedOnly BIT           = 0
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @dtFm DATETIME = CASE WHEN ISDATE(@strFmDate) = 1 THEN CONVERT(DATETIME, @strFmDate) END,
            @dtTo DATETIME = CASE WHEN ISDATE(@strToDate) = 1 THEN CONVERT(DATETIME, @strToDate) END;

    ------------------------------------------------------------------------------------------------
    -- 1) Invoice lines that are linked to a Sales Order, with the serial number
    ------------------------------------------------------------------------------------------------
    IF OBJECT_ID('tempdb..#inv') IS NOT NULL DROP TABLE #inv;

    SELECT  d.SALDET_PREVIOUS_FYCODE                         AS SoFy,
            d.SALDET_PREVIOUS_DOCTYPE                        AS SoType,
            d.SALDET_PREVIOUS_DOCNO                          AS SoNo,
            d.SALDET_SUPERVISOR_DOCNO                        AS SerialNo,      -- <== @SerialCol
            d.SALDET_DOCTYPE                                 AS SiType,
            d.SALDET_DOCNO                                   AS SiNo,
            h.SAL_DOCDATE                                    AS SiDate,
            ISNULL(d.SALDET_AMOUNT,0) + ISNULL(d.SALDET_VAT_AMOUNT,0) AS LineValue
    INTO    #inv
    FROM    dbo.SALES_DETAILS d WITH (NOLOCK)                                  -- [TABLE]
    JOIN    dbo.SALES_HEADER         h WITH (NOLOCK)                                  -- [TABLE]
            ON  h.SAL_FYCODE  = d.SALDET_FYCODE
            AND h.SAL_DOCTYPE = d.SALDET_DOCTYPE
            AND h.SAL_DOCNO   = d.SALDET_DOCNO
    WHERE   d.SALDET_DOCTYPE = 'SI21'
      AND   d.SALDET_PREVIOUS_DOCTYPE = 'SO21'
      AND   (@dtFm IS NULL OR h.SAL_DOCDATE >= @dtFm)
      AND   (@dtTo IS NULL OR h.SAL_DOCDATE <  DATEADD(DAY,1,@dtTo));

    ------------------------------------------------------------------------------------------------
    -- 2) Result set 1 : Sales Order level  (Order value vs total invoiced)
    ------------------------------------------------------------------------------------------------
    IF OBJECT_ID('tempdb..#so') IS NOT NULL DROP TABLE #so;

    SELECT  so.SAL_FYCODE                                   AS SoFy,
            so.SAL_DOCTYPE                                  AS SoType,
            so.SAL_DOCNO                                    AS SoNo,
            so.SAL_DOCDATE                                  AS SoDate,
            so.SAL_SUBLEDGER_DOCNO                          AS CustomerCode,
            so.SAL_CUSTOMER_NAME                            AS CustomerName,
            so.SAL_REF1                                     AS PoNo,
            CAST(so.SAL_NET_AMOUNT AS NUMERIC(18,3))        AS SoValue,
            CAST(ISNULL(SUM(i.LineValue),0) AS NUMERIC(18,3)) AS InvoicedValue
    INTO    #so
    FROM    dbo.SALES_HEADER so WITH (NOLOCK)                                         -- [TABLE]
    LEFT JOIN #inv i
            ON  i.SoFy = so.SAL_FYCODE AND i.SoType = so.SAL_DOCTYPE AND i.SoNo = so.SAL_DOCNO
    WHERE   so.SAL_DOCTYPE = 'SO21'
      AND   so.SAL_FYCODE  = @strFyCode
      AND   (@strSoDocNo IS NULL OR so.SAL_DOCNO = @strSoDocNo)
      AND   (@strSerial  IS NULL OR EXISTS (SELECT 1 FROM #inv x
                                            WHERE x.SoNo = so.SAL_DOCNO AND x.SerialNo = @strSerial))
    GROUP BY so.SAL_FYCODE, so.SAL_DOCTYPE, so.SAL_DOCNO, so.SAL_DOCDATE,
             so.SAL_SUBLEDGER_DOCNO, so.SAL_CUSTOMER_NAME, so.SAL_REF1, so.SAL_NET_AMOUNT;

    SELECT  s.SoType, s.SoNo, s.SoDate, s.CustomerCode, s.CustomerName, s.PoNo,
            s.SoValue,
            s.InvoicedValue,
            s.SoValue - s.InvoicedValue                              AS BalanceValue,
            CASE WHEN s.InvoicedValue > s.SoValue THEN s.InvoicedValue - s.SoValue ELSE 0 END AS ExcessValue,
            CASE WHEN s.InvoicedValue > s.SoValue THEN 'EXCEEDED'
                 WHEN s.InvoicedValue = s.SoValue THEN 'FULLY INVOICED'
                 ELSE 'WITHIN LIMIT' END                             AS Status
    FROM    #so s
    WHERE   @bExceedOnly = 0 OR s.InvoicedValue > s.SoValue
    ORDER BY s.SoDate DESC, s.SoNo;

    ------------------------------------------------------------------------------------------------
    -- 3) Result set 2 : Serial number level  (which serial consumed how much of which SO)
    ------------------------------------------------------------------------------------------------
    SELECT  i.SoNo,
            i.SerialNo,
            fa.FAMST_DESC                                           AS AssetDescription,
            COUNT(DISTINCT i.SiNo)                                  AS InvoiceCount,
            CAST(SUM(i.LineValue) AS NUMERIC(18,3))                 AS SerialInvoicedValue,
            s.SoValue,
            s.InvoicedValue                                         AS SoTotalInvoiced,
            CASE WHEN s.InvoicedValue > s.SoValue THEN 'EXCEEDED' ELSE 'WITHIN LIMIT' END AS SoStatus
    FROM    #inv i
    JOIN    #so  s  ON s.SoNo = i.SoNo AND s.SoFy = i.SoFy
    LEFT JOIN dbo.FA_MASTER fa WITH (NOLOCK)                          -- [TABLE]
            ON  fa.FAMST_DET_NO1 = i.SerialNo                                  -- serial no on asset master
    WHERE   (@strSerial IS NULL OR i.SerialNo = @strSerial)
      AND   (@bExceedOnly = 0 OR s.InvoicedValue > s.SoValue)
    GROUP BY i.SoNo, i.SerialNo, fa.FAMST_DESC, s.SoValue, s.InvoicedValue
    ORDER BY i.SoNo, i.SerialNo;

    ------------------------------------------------------------------------------------------------
    -- 4) Result set 3 : Invoice detail (audit trail)
    ------------------------------------------------------------------------------------------------
    SELECT  i.SoNo, i.SiType, i.SiNo, i.SiDate, i.SerialNo, i.LineValue
    FROM    #inv i
    JOIN    #so  s ON s.SoNo = i.SoNo AND s.SoFy = i.SoFy
    WHERE   (@strSerial IS NULL OR i.SerialNo = @strSerial)
      AND   (@bExceedOnly = 0 OR s.InvoicedValue > s.SoValue)
    ORDER BY i.SoNo, i.SiDate, i.SiNo;
END
GO
