USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Item wise comparison of Sales Order (SO21) vs Sales Invoices (SI21) tagged with Fixed Asset serial number.
          Shows whether the invoiced qty / value exceeds the Sales Order qty / value.
-----------------------------------------------------------------------------------------------------------------------
    EXEC usp_SO_Serial_Exceed_Report
            @strFyCode          = N'CFY',
            @strDocType         = N'SI21',
            @strLoginId         = N'saneesh.a',
            @nMaxRows           = 100000,
            @strModuleName      = N'usp_SO_Serial_Exceed_Report',
            @strLayoutKey       = N'',
            @strReserved        = N'All',
            @nReserved          = 0,
            @strFilterCondition = N'2 = 2 and 1=1',
            @strFmDate          = N'2026-01-01',
            @strToDate          = N'2026-12-31'

    -- only exceeded :  @strFilterCondition = N'(ExcessValue > 0 OR ExcessQty > 0 OR SoStatus = ''EXCEEDED'')'
    -- one serial    :  @strFilterCondition = N'SerialNo = ''AB1135N/2025'''
    -- one SO        :  @strFilterCondition = N'DocNo = ''1001'''
-----------------------------------------------------------------------------------------------------------------------
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_SO_Serial_Exceed_Report]
(
    @strFyCode          NVARCHAR(6),
    @strDocType         NVARCHAR(6),
    @strLoginId         NVARCHAR(20),
    @nMaxRows           INT,
    @strModuleName      NVARCHAR(200),
    @strLayoutKey       NVARCHAR(50),
    @strReserved        NVARCHAR(100),
    @nReserved          NUMERIC(12,3),
    @strFilterCondition NVARCHAR(500) = NULL,
    @strFmDate          NVARCHAR(30)  = NULL,
    @strToDate          NVARCHAR(30)  = NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @strSQLString NVARCHAR(MAX),
            @strSoDocType NVARCHAR(6),
            @strRowCount  NVARCHAR(20),
            @dtFm         DATETIME,
            @dtTo         DATETIME

    SET @dtFm = CASE WHEN ISDATE(@strFmDate) = 1 THEN CONVERT(DATETIME, @strFmDate) END
    SET @dtTo = CASE WHEN ISDATE(@strToDate) = 1 THEN CONVERT(DATETIME, @strToDate) END

    SET @strSoDocType       = N'SO21'

    SET @strRowCount        = LTRIM(@nMaxRows)
    SET @strFilterCondition = NULLIF(ISNULL(@strFilterCondition,''),'')
    SET @strFilterCondition = ISNULL(@strFilterCondition,' 1 = 1')
    SET @strFilterCondition = ' and ' + @strFilterCondition

    -------------------------------------------------------------------------------------------------------------------
    -- Invoice lines linked to a Sales Order line, with serial number
    -------------------------------------------------------------------------------------------------------------------
    IF OBJECT_ID('tempdb..#inv') IS NOT NULL DROP TABLE #inv

    SELECT d.SALDET_PREVIOUS_FYCODE                                     AS SoFy,
           d.SALDET_PREVIOUS_DOCNO                                      AS SoNo,
           d.SALDET_PREVIOUS_DOCSRNO                                    AS SoSrNo,
           d.SALDET_COST_DOCNO                                          AS SerialNo,
           d.SALDET_DOCNO                                               AS SiNo,
           h.SAL_DOCDATE                                                AS SiDate,
           d.SALDET_QTY                                                 AS Qty,
           d.SALDET_RATE                                                AS Rate,
           ISNULL(d.SALDET_AMOUNT,0) + ISNULL(d.SALDET_VAT_AMOUNT,0)    AS LineValue
    INTO   #inv
    FROM   SALES_DETAILS d WITH (NOLOCK)
    INNER JOIN SALES_HEADER h WITH (NOLOCK) ON h.SAL_FYCODE = d.SALDET_FYCODE AND h.SAL_DOCTYPE = d.SALDET_DOCTYPE AND h.SAL_DOCNO = d.SALDET_DOCNO
    WHERE  d.SALDET_DOCTYPE          = 'SI21'
      AND  d.SALDET_PREVIOUS_DOCTYPE = @strSoDocType

    -------------------------------------------------------------------------------------------------------------------
    -- Sales Order total vs total invoiced
    -------------------------------------------------------------------------------------------------------------------
    IF OBJECT_ID('tempdb..#sotot') IS NOT NULL DROP TABLE #sotot

    SELECT so.SAL_FYCODE                                                AS SoFy,
           so.SAL_DOCNO                                                 AS SoNo,
           CAST(so.SAL_NET_AMOUNT AS NUMERIC(18,3))                     AS SoTotal,
           CAST(ISNULL((SELECT SUM(i.LineValue)
                        FROM   #inv i
                        WHERE  i.SoFy = so.SAL_FYCODE
                          AND  i.SoNo = so.SAL_DOCNO),0) AS NUMERIC(18,3)) AS SoInvoicedTotal
    INTO   #sotot
    FROM   SALES_HEADER so WITH (NOLOCK)
    WHERE  so.SAL_DOCTYPE = @strSoDocType
      AND  so.SAL_FYCODE  = @strFyCode

    -------------------------------------------------------------------------------------------------------------------
    -- Item (SO line) x Serial
    -------------------------------------------------------------------------------------------------------------------
    IF OBJECT_ID('tempdb..#result') IS NOT NULL DROP TABLE #result

    SELECT so.SAL_FYCODE                                                AS FyCode,
           so.SAL_DOCTYPE                                               AS DocType,
           so.SAL_DOCNO                                                 AS DocNo,
           so.SAL_DOCDATE                                               AS DocDate,
           so.SAL_SUBLEDGER_DOCNO                                       AS CustomerCode,
           COALESCE(NULLIF(so.SAL_CUSTOMER_NAME,''), NULLIF(so.SAL_BILL_ADDRESS,''), so.SAL_SHIP_ADDRESS) AS CustomerName,
           COALESCE(NULLIF(so.SAL_REFNO,''), NULLIF(so.SAL_REF1,''))     AS PoNo,
           sd.SALDET_LOCATION_DOCNO                                     AS Branch,
           CAST(NULL AS NVARCHAR(200))                                  AS BranchDesc,
           sd.SALDET_DOCSRNO                                            AS SrNo,
           sd.SALDET_STOCK_DOCNO                                        AS ItemCode,
           sd.SALDET_STOCK_DESC                                         AS ItemDescription,
           sd.SALDET_UNIT_DOCNO                                         AS Unit,
           MAX(i.SerialNo)                                              AS SerialNo,
           CAST(NULL AS NVARCHAR(500))                                  AS AssetDescription,
           sd.SALDET_QTY                                                AS SoQty,
           sd.SALDET_RATE                                               AS SoRate,
           ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0)  AS SoLineValue,
           ISNULL(SUM(i.Qty),0)                                         AS InvoicedQty,
           MAX(i.Rate)                                                  AS InvoiceRate,
           CAST(ISNULL(SUM(i.LineValue),0) AS NUMERIC(18,3))            AS InvoicedValue,
           sd.SALDET_QTY - ISNULL(SUM(i.Qty),0)                         AS BalanceQty,
           ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0) - ISNULL(SUM(i.LineValue),0) AS BalanceValue,
           CASE WHEN ISNULL(SUM(i.Qty),0) > sd.SALDET_QTY
                THEN SUM(i.Qty) - sd.SALDET_QTY ELSE 0 END             AS ExcessQty,
           CASE WHEN ISNULL(SUM(i.LineValue),0) > ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0)
                THEN SUM(i.LineValue) - (ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0)) ELSE 0 END AS ExcessValue,
           CASE WHEN SUM(i.LineValue) IS NULL THEN 'NOT INVOICED'
                WHEN SUM(i.LineValue) > ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0)
                  OR SUM(i.Qty) > sd.SALDET_QTY THEN 'EXCEEDED'
                WHEN SUM(i.LineValue) = ISNULL(sd.SALDET_AMOUNT,0) + ISNULL(sd.SALDET_VAT_AMOUNT,0) THEN 'FULLY INVOICED'
                ELSE 'WITHIN LIMIT' END                                 AS LineStatus,
           t.SoTotal                                                    AS SoTotalValue,
           t.SoInvoicedTotal                                            AS SoTotalInvoiced,
           t.SoTotal - t.SoInvoicedTotal                                AS SoBalance,
           CASE WHEN t.SoInvoicedTotal > t.SoTotal THEN 'EXCEEDED' ELSE 'WITHIN LIMIT' END AS SoStatus,
           COUNT(DISTINCT i.SiNo)                                       AS InvoiceCount,
           STRING_AGG(CAST(i.SiNo AS NVARCHAR(30)), ', ')               AS InvoiceNos,
           MIN(i.SiDate)                                                AS FirstInvoiceDate
    INTO   #result
    FROM   SALES_HEADER so WITH (NOLOCK)
    INNER JOIN SALES_DETAILS sd WITH (NOLOCK) ON sd.SALDET_FYCODE = so.SAL_FYCODE AND sd.SALDET_DOCTYPE = so.SAL_DOCTYPE AND sd.SALDET_DOCNO = so.SAL_DOCNO
    INNER JOIN #sotot t ON t.SoFy = so.SAL_FYCODE AND t.SoNo = so.SAL_DOCNO
    LEFT  JOIN #inv i ON i.SoFy = sd.SALDET_FYCODE AND i.SoNo = sd.SALDET_DOCNO AND i.SoSrNo = sd.SALDET_DOCSRNO
    WHERE  so.SAL_DOCTYPE = @strSoDocType
      AND  so.SAL_FYCODE  = @strFyCode
      AND  (@dtFm IS NULL OR so.SAL_DOCDATE >= @dtFm)
      AND  (@dtTo IS NULL OR so.SAL_DOCDATE <  DATEADD(DAY,1,@dtTo))
    GROUP BY so.SAL_FYCODE,
             so.SAL_DOCTYPE,
             so.SAL_DOCNO,
             so.SAL_DOCDATE,
             so.SAL_SUBLEDGER_DOCNO,
             so.SAL_CUSTOMER_NAME,
             so.SAL_BILL_ADDRESS,
             so.SAL_SHIP_ADDRESS,
             so.SAL_REFNO,
             so.SAL_REF1,
             sd.SALDET_LOCATION_DOCNO,
             sd.SALDET_DOCSRNO,
             sd.SALDET_STOCK_DOCNO,
             sd.SALDET_STOCK_DESC,
             sd.SALDET_UNIT_DOCNO,
             sd.SALDET_QTY,
             sd.SALDET_RATE,
             sd.SALDET_AMOUNT,
             sd.SALDET_VAT_AMOUNT,
             t.SoTotal,
             t.SoInvoicedTotal

    -- Branch description
    UPDATE r
    SET    r.BranchDesc = cm.COMMON_DESC
    FROM   #result r
    INNER JOIN COMMON_MASTER cm WITH (NOLOCK) ON cm.COMMON_DOCTYPE = 'BRDS' AND cm.COMMON_DOCNO = r.Branch

    -- Asset description of the (max) serial number
    UPDATE r
    SET    r.AssetDescription = fa.FAMST_DESC
    FROM   #result r
    INNER JOIN FA_MASTER fa WITH (NOLOCK) ON fa.FAMST_DET_NO1 = r.SerialNo

    -------------------------------------------------------------------------------------------------------------------
    -- Final list
    -------------------------------------------------------------------------------------------------------------------
    SET @strSQLString = '
        SELECT TOP(' + @strRowCount + ')
               0                                   AS SELECTION,
               r.FyCode               AS FYCODE,
               r.DocType              AS DOCTYPE,
               r.DocNo                AS DOCNO,
               r.DocDate              AS DOCDATE,
               r.CustomerCode         AS CUSTOMERCODE,
               r.CustomerName         AS CUSTOMERNAME,
               r.PoNo                 AS PONO,
               r.Branch               AS BRANCH,
               r.BranchDesc           AS BRANCHDESC,
               r.SrNo                 AS SRNO,
               r.ItemCode             AS ITEMCODE,
               r.ItemDescription      AS ITEMDESCRIPTION,
               r.Unit                 AS UNIT,
               r.SerialNo             AS SERIALNO,
               r.AssetDescription     AS ASSETDESCRIPTION,
               r.SoQty                AS SOQTY,
               r.SoRate               AS SORATE,
               r.SoLineValue          AS SOLINEVALUE,
               r.InvoicedQty          AS INVOICEDQTY,
               r.InvoiceRate          AS INVOICERATE,
               r.InvoicedValue        AS INVOICEDVALUE,
               r.BalanceQty           AS BALANCEQTY,
               r.BalanceValue         AS BALANCEVALUE,
               r.ExcessQty            AS EXCESSQTY,
               r.ExcessValue          AS EXCESSVALUE,
               r.LineStatus           AS LINESTATUS,
               r.SoTotalValue         AS SOTOTALVALUE,
               r.SoTotalInvoiced      AS SOTOTALINVOICED,
               r.SoBalance            AS SOBALANCE,
               r.SoStatus             AS SOSTATUS,
               r.InvoiceCount         AS INVOICECOUNT,
               r.InvoiceNos           AS INVOICENOS,
               r.FirstInvoiceDate     AS FIRSTINVOICEDATE,
               0                                   AS SERIAL_NO
        FROM   #result r
        WHERE  1 = 1'
          + @strFilterCondition + '
        ORDER BY r.DocDate DESC, r.DocNo, r.SrNo, r.SerialNo;'

    EXEC sp_executesql @strSQLString

    EXEC [usp_GRID_LoadGridSettings] @strLoginId, @strDocType, @strLayoutKey, @strModuleName, ''
END
GO
