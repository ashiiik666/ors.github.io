USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Cheque book management list - Used cheques
          Payment vouchers that carry a cheque number: voucher, cheque, bank, party, amount, and the cheque book the number belongs to.
-----------------------------------------------------------------------------------------------------------------------
    EXEC usp_CQBM_List_UsedCheques
            @strFyCode          = N'CFY',
            @strDocType         = N'CQBM',
            @strLoginId         = N'ashwin.facts',
            @nMaxRows           = 100000,
            @strModuleName      = N'usp_CQBM_List_UsedCheques',
            @strLayoutKey       = N'',
            @strReserved        = N'',
            @nReserved          = 0,
            @strFilterCondition = N'2 = 2 and 1=1',
            @strFmDate          = N'2026-01-01',
            @strToDate          = N'2026-12-31'
-----------------------------------------------------------------------------------------------------------------------
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_CQBM_List_UsedCheques]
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
            @strRowCount  NVARCHAR(20),
            @dtFm         DATETIME,
            @dtTo         DATETIME

    SET @dtFm = CASE WHEN ISDATE(@strFmDate) = 1 THEN CONVERT(DATETIME, @strFmDate) END
    SET @dtTo = CASE WHEN ISDATE(@strToDate) = 1 THEN CONVERT(DATETIME, @strToDate) END

    SET @strDocType         = ISNULL(@strDocType, N'')
    SET @strRowCount        = LTRIM(@nMaxRows)
    SET @strFilterCondition = NULLIF(ISNULL(@strFilterCondition,''),'')
    SET @strFilterCondition = ISNULL(@strFilterCondition,' 1 = 1')
    SET @strFilterCondition = ' and ' + @strFilterCondition

    -- the inner query builds the columns, the outer query applies the screen filter on those column names
    SET @strSQLString = N'
        SELECT TOP (' + @strRowCount + N')
               q.*,
               0 AS SERIAL_NO
        FROM   (
                SELECT r.RP_FYCODE AS RP_FYCODE,
                       r.RP_DOCTYPE AS RP_DOCTYPE,
                       r.RP_DOCNO AS RP_DOCNO,
                       r.RP_DOCDATE AS RP_DOCDATE,
                       r.RP_CHEQUE_NO AS RP_CHEQUE_NO,
                       r.RP_CHEQUE_DATE AS RP_CHEQUE_DATE,
                       r.RP_DEPOSIT_BANK AS RP_DEPOSIT_BANK,
                       bk.CMDET_STOCK_DESC AS BANK_NAME,
                       bk.CMDET_DOCNO AS CHEQUE_BOOK_NO,
                       CASE WHEN bk.CMDET_DOCNO IS NULL THEN ''Not from a cheque book'' ELSE ''Cheque book'' END AS BOOK_STATUS,
                       r.RP_AC_DOCNO AS RP_AC_DOCNO,
                       r.RP_SUBLEDGER_DOCNO AS RP_SUBLEDGER_DOCNO,
                       pm.PARTYMST_DESC AS PARTY_NAME,
                       r.RP_CHEQUE_TO AS RP_CHEQUE_TO,
                       r.RP_CURR_DOCNO AS RP_CURR_DOCNO,
                       r.RP_AMOUNT AS RP_AMOUNT,
                       r.RP_FCAMOUNT AS RP_FCAMOUNT,
                       r.RP_MODE AS RP_MODE,
                       r.RP_CREATED_BY AS RP_CREATED_BY,
                       r.RP_POSTED_BY AS RP_POSTED_BY,
                       r.RP_POSTED_TS AS RP_POSTED_TS
                FROM RP_HEADER r WITH (NOLOCK)
                OUTER APPLY (SELECT TOP 1 cm.CMDET_DOCNO,
                                    cm.CMDET_STOCK_DESC
                             FROM CHEQUE_MANAGE_DETAILS cm WITH (NOLOCK)
                             WHERE cm.CMDET_STOCK_DOCNO = r.RP_DEPOSIT_BANK
                               AND TRY_CAST(r.RP_CHEQUE_NO AS INT) BETWEEN TRY_CAST(cm.CMDET_PAGE_FMNO AS INT) AND TRY_CAST(cm.CMDET_PAGE_TONO AS INT)
                             ORDER BY cm.CMDET_DOCDATE DESC) bk
                OUTER APPLY (SELECT TOP 1 p.PARTYMST_DESC
                             FROM PARTY_MASTER p WITH (NOLOCK)
                             WHERE p.PARTYMST_DOCTYPE = r.RP_AC_DOCNO
                               AND p.PARTYMST_DOCNO = r.RP_SUBLEDGER_DOCNO) pm
                WHERE r.RP_DOCTYPE LIKE ''%PV%''
                  AND ISNULL(r.RP_CHEQUE_NO, '''') <> ''''
                  AND (@dtFm IS NULL OR r.RP_DOCDATE >= @dtFm)
                  AND (@dtTo IS NULL OR r.RP_DOCDATE < DATEADD(DAY, 1, @dtTo))
               ) q
        WHERE  1 = 1'
          + @strFilterCondition + N'
        ORDER BY q.RP_DOCDATE DESC, q.RP_CHEQUE_NO DESC;'

    EXEC sp_executesql @strSQLString,
         N'@strDocType NVARCHAR(6), @dtFm DATETIME, @dtTo DATETIME',
         @strDocType, @dtFm, @dtTo

    EXEC [usp_GRID_LoadGridSettings] @strLoginId, @strDocType, @strLayoutKey, @strModuleName, ''
END
GO
