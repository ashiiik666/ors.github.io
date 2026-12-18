USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Allocation details (invoices settled by a receipt/payment) - sub report of PWARWADocPrint.repx
Usage   : usp_PWARWA_DocPrint_Alloc @strFyCode = 'CFY', @strDocType = 'BPV', @strDocNo = '352'
          (no parameters = all receipts; the report's sub report filters by document on the client side)
-----------------------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER PROCEDURE [dbo].[usp_PWARWA_DocPrint_Alloc]
(
    @strFyCode   NVARCHAR(6)  = NULL,
    @strDocType  NVARCHAR(6)  = NULL,
    @strDocNo    NVARCHAR(20) = NULL
)
AS
BEGIN
    SET NOCOUNT ON

    -- Invoice date / reference column names differ between FACTS builds, so they are resolved at run time.
    DECLARE @strDateExpr NVARCHAR(100) = 'NULL'
    DECLARE @strRefExpr  NVARCHAR(200) = 'trn.actrn_doctype + ''-'' + CAST(trn.actrn_docno AS NVARCHAR(30))'
    DECLARE @strSQL      NVARCHAR(MAX)

    IF COL_LENGTH('account_transaction','actrn_docdate') IS NOT NULL
        SET @strDateExpr = 'trn.actrn_docdate'

    IF COL_LENGTH('account_transaction','actrn_ref_no') IS NOT NULL
        SET @strRefExpr  = 'trn.actrn_doctype + ''-'' + CAST(trn.actrn_docno AS NVARCHAR(30)) + COALESCE('' - '' + NULLIF(trn.actrn_ref_no,''''), '''')'

    SET @strSQL = N'
        SELECT CAST(a.rpadet_fycode AS NVARCHAR(6))                 AS rpadet_fycode,
               CAST(a.rpadet_doctype AS NVARCHAR(6))                AS rpadet_doctype,
               CAST(a.rpadet_docno AS NVARCHAR(20))                 AS rpadet_docno,
               ' + @strDateExpr + N'                                AS invoicedate,
               ' + @strRefExpr  + N'                                AS reference,
               a.rpadet_fcamount                                    AS allocatedamount,
               ISNULL(a.rpadet_discount_fcamount,0)                 AS discountamount
        FROM   rpa_details a WITH (NOLOCK)
        INNER JOIN account_transaction trn WITH (NOLOCK) ON trn.actrn_fycode  = a.rpadet_before_fycode
                                                       AND trn.actrn_doctype = a.rpadet_before_doctype
                                                       AND trn.actrn_docno   = a.rpadet_before_docno
                                                       AND trn.actrn_docsrno = a.rpadet_before_docsrno
        WHERE  (@strFyCode  IS NULL OR a.rpadet_fycode  = @strFyCode)
          AND  (@strDocType IS NULL OR a.rpadet_doctype = @strDocType)
          AND  (@strDocNo   IS NULL OR CAST(a.rpadet_docno AS NVARCHAR(20)) = @strDocNo)
        ORDER BY trn.actrn_docno'

    EXEC sp_executesql @strSQL,
         N'@strFyCode NVARCHAR(6), @strDocType NVARCHAR(6), @strDocNo NVARCHAR(20)',
         @strFyCode, @strDocType, @strDocNo
END
GO
