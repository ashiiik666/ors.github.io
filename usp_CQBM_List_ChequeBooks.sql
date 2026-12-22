USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Cheque book management list - Cheque books
          One row per cheque book: bank, cheque number range, leaves used and balance.
-----------------------------------------------------------------------------------------------------------------------
    EXEC usp_CQBM_List_ChequeBooks
            @strFyCode          = N'CFY',
            @strDocType         = N'CQBM',
            @strLoginId         = N'ashwin.facts',
            @nMaxRows           = 100000,
            @strModuleName      = N'usp_CQBM_List_ChequeBooks',
            @strLayoutKey       = N'',
            @strReserved        = N'',
            @nReserved          = 0,
            @strFilterCondition = N'2 = 2 and 1=1',
            @strFmDate          = N'2026-01-01',
            @strToDate          = N'2026-12-31'
-----------------------------------------------------------------------------------------------------------------------
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_CQBM_List_ChequeBooks]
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
                SELECT cm.CMDET_FYCODE AS CMDET_FYCODE,
                       cm.CMDET_DOCTYPE AS CMDET_DOCTYPE,
                       cm.CMDET_DOCNO AS CMDET_DOCNO,
                       cm.CMDET_DOCDATE AS CMDET_DOCDATE,
                       CAST(cm.CMDET_EMP_DOCNO AS NVARCHAR(100)) AS CMDET_EMP_DOCNO,
                       cm.CMDET_EMP_NAME AS CMDET_EMP_NAME,
                       cm.CMDET_STOCK_DOCNO AS CMDET_STOCK_DOCNO,
                       cm.CMDET_STOCK_DESC AS CMDET_STOCK_DESC,
                       cm.CMDET_PAGE_FMNO AS CMDET_PAGE_FMNO,
                       cm.CMDET_PAGE_TONO AS CMDET_PAGE_TONO,
                       lv.total_leaves AS TOTAL_LEAVES,
                       lv.used_leaves AS USED_LEAVES,
                       lv.total_leaves - lv.used_leaves AS BALANCE_LEAVES,
                       lv.last_used AS LAST_USED_CHEQUE,
                       cm.CMDET_EFFECTIVE_DATE AS CMDET_EFFECTIVE_DATE,
                       cm.CMDET_REMARKS AS CMDET_REMARKS
                FROM CHEQUE_MANAGE_DETAILS cm WITH (NOLOCK)
                OUTER APPLY (SELECT COUNT(*) AS total_leaves,
                        COUNT(r.RP_DOCNO) AS used_leaves,
                        MAX(CASE WHEN r.RP_DOCNO IS NOT NULL THEN lf.cheque_no END) AS last_used
                 FROM (
                        SELECT FORMAT(TRY_CAST(cm.CMDET_PAGE_FMNO AS INT) + n.srno, ''000000'') AS cheque_no
                        FROM (SELECT aa.sm_srno * 100 + bb.sm_srno * 10 + cc.sm_srno AS srno FROM srno_master aa, srno_master bb, srno_master cc) n
                        WHERE n.srno - 1 < TRY_CAST(cm.CMDET_PAGE_TONO AS INT) - TRY_CAST(cm.CMDET_PAGE_FMNO AS INT)) lf
                 OUTER APPLY (SELECT TOP 1 x.RP_DOCNO
                        FROM RP_HEADER x WITH (NOLOCK)
                        WHERE x.RP_DOCTYPE LIKE ''%PV%''
                          AND ISNULL(x.RP_CHEQUE_NO, '''') = lf.cheque_no
                          AND (ISNULL(x.RP_DEPOSIT_BANK, '''') = '''' OR x.RP_DEPOSIT_BANK = cm.CMDET_STOCK_DOCNO)) r) lv
                WHERE (@strDocType = N'''' OR cm.CMDET_DOCTYPE = @strDocType)
                  AND (@dtFm IS NULL OR cm.CMDET_DOCDATE >= @dtFm)
                  AND (@dtTo IS NULL OR cm.CMDET_DOCDATE < DATEADD(DAY, 1, @dtTo))
               ) q
        WHERE  1 = 1'
          + @strFilterCondition + N'
        ORDER BY q.CMDET_STOCK_DOCNO, TRY_CAST(q.CMDET_DOCNO AS BIGINT), q.CMDET_DOCNO;'

    EXEC sp_executesql @strSQLString,
         N'@strDocType NVARCHAR(6), @dtFm DATETIME, @dtTo DATETIME',
         @strDocType, @dtFm, @dtTo

    EXEC [usp_GRID_LoadGridSettings] @strLoginId, @strDocType, @strLayoutKey, @strModuleName, ''
END
GO
