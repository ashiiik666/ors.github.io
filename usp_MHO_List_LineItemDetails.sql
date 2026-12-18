USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : MHO list - Line item details
          Process header + cosmo header + process details, one row per line item.
-----------------------------------------------------------------------------------------------------------------------
    EXEC usp_MHO_List_LineItemDetails
            @strFyCode          = N'CFY',
            @strDocType         = N'MHO',
            @strLoginId         = N'ashwin.facts',
            @nMaxRows           = 100000,
            @strModuleName      = N'usp_MHO_List_LineItemDetails',
            @strLayoutKey       = N'',
            @strReserved        = N'',
            @nReserved          = 0,
            @strFilterCondition = N'2 = 2 and 1=1',
            @strFmDate          = N'2026-01-01',
            @strToDate          = N'2026-12-31'

    -- one document :  @strFilterCondition = N'PROC_DOCNO = ''1'''
-----------------------------------------------------------------------------------------------------------------------
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_MHO_List_LineItemDetails]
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

    SET @strRowCount        = LTRIM(@nMaxRows)
    SET @strFilterCondition = NULLIF(ISNULL(@strFilterCondition,''),'')
    SET @strFilterCondition = ISNULL(@strFilterCondition,' 1 = 1')
    SET @strFilterCondition = ' and ' + @strFilterCondition

    SET @strSQLString = N'
        SELECT TOP (' + @strRowCount + N')
               p.PROC_FYCODE                    AS PROC_FYCODE,
               p.PROC_DOCTYPE                   AS PROC_DOCTYPE,
               p.PROC_DOCNO                     AS PROC_DOCNO,
               p.PROC_MACHINE_DOCNO             AS PROC_MACHINE_DOCNO,
               p.PROC_EMP_DOCNO                 AS PROC_EMP_DOCNO,
               p.PROC_TROLLEY_DOCNO             AS PROC_TROLLEY_DOCNO,
               p.PROC_KILN_DOCNO                AS PROC_KILN_DOCNO,
               p.PROC_FIRING_DOCNO              AS PROC_FIRING_DOCNO,
               p.PROC_GAS_UNIT_DOCNO            AS PROC_GAS_UNIT_DOCNO,
               p.PROC_PROGRAM_DOCNO             AS PROC_PROGRAM_DOCNO,
               p.PROC_LOADING_MAN_HOURS         AS PROC_LOADING_MAN_HOURS,
               p.PROC_OPERATOR_DOCNO            AS PROC_OPERATOR_DOCNO,
               p.PROC_LOADING_EMP_DOCNO         AS PROC_LOADING_EMP_DOCNO,
               p.PROC_REMARKS                   AS PROC_REMARKS,
               p.PROC_QTY                       AS PROC_QTY,
               p.PROC_FIRING_NUMBER             AS PROC_FIRING_NUMBER,
               p.PROC_INSPECTION_DATE           AS PROC_INSPECTION_DATE,
               p.PROC_INSPECTOR                 AS PROC_INSPECTOR,
               p.PROC_OPENING_TIME              AS PROC_OPENING_TIME,
               p.PROC_OPENING_DATE              AS PROC_OPENING_DATE,
               p.PROC_COOLING_DURATION          AS PROC_COOLING_DURATION,
               p.PROC_FIRING_START_TIME         AS PROC_FIRING_START_TIME,
               p.PROC_FIRING_END_TIME           AS PROC_FIRING_END_TIME,
               p.PROC_FIRING_WEIGHT             AS PROC_FIRING_WEIGHT,
               p.PROC_GAS_UNIT_PER_KG           AS PROC_GAS_UNIT_PER_KG,
               p.PROC_MAIN_BATCH_DOCNO          AS PROC_MAIN_BATCH_DOCNO,
               p.PROC_PRODUCTION_PROCESS        AS PROC_PRODUCTION_PROCESS,
               p.PROC_PRODUCTION_PROCESS_DESC   AS PROC_PRODUCTION_PROCESS_DESC,
               p.PROC_BATCH_DETAILS             AS PROC_BATCH_DETAILS,
               p.PROC_BATCH_DETAILS2            AS PROC_BATCH_DETAILS2,
               p.PROC_PDV_FYCODE                AS PROC_PDV_FYCODE,
               p.PROC_PDV_DOCTYPE               AS PROC_PDV_DOCTYPE,
               p.PROC_PDV_DOCNO                 AS PROC_PDV_DOCNO,
               p.PROC_STOCK_DOCNO               AS PROC_STOCK_DOCNO,
               p.PROC_STOCK_DESC                AS PROC_STOCK_DESC,
               p.PROC_STOCK_UNIT                AS PROC_STOCK_UNIT,
               p.PROC_RATE                      AS PROC_RATE,
               p.PROC_AMOUNT                    AS PROC_AMOUNT,
               p.PROC_YIELD_PERC                AS PROC_YIELD_PERC,
               p.PROC_FROM_DATE                 AS PROC_FROM_DATE,
               p.PROC_TO_DATE                   AS PROC_TO_DATE,
               p.PROC_TOTAL_EXPENSE             AS PROC_TOTAL_EXPENSE,
               p.PROC_TOTAL_QTY                 AS PROC_TOTAL_QTY,
               p.PROC_COST_PER_UNIT             AS PROC_COST_PER_UNIT,
               p.PROC_LEDGER_DETAILS            AS PROC_LEDGER_DETAILS,
               p.PROC_STOCK_UNIT_DOCNO          AS PROC_STOCK_UNIT_DOCNO,
               p.PROC_KMT_BATCH                 AS PROC_KMT_BATCH,
               p.PROC_EXPIRY_DATE               AS PROC_EXPIRY_DATE,
               c.CSM_FYCODE                     AS CSM_FYCODE,
               c.CSM_DOCTYPE                    AS CSM_DOCTYPE,
               c.CSM_DOCNO                      AS CSM_DOCNO,
               c.CSM_DOCDATE                    AS CSM_DOCDATE,
               c.CSM_CREATED_BY                 AS CSM_CREATED_BY,
               c.CSM_CREATED_TS                 AS CSM_CREATED_TS,
               c.CSM_REMARKS                    AS CSM_REMARKS,
               c.CSM_POSTED_BY                  AS CSM_POSTED_BY,
               c.CSM_POSTED_TS                  AS CSM_POSTED_TS,
               c.CSM_MODE                       AS CSM_MODE,
               c.CSM_DOCUMENT_STATUS_DOCNO      AS CSM_DOCUMENT_STATUS_DOCNO,
               c.CSM_REF1                       AS CSM_REF1,
               c.CSM_REF2                       AS CSM_REF2,
               c.CSM_REF1_DATE                  AS CSM_REF1_DATE,
               c.CSM_REF2_DATE                  AS CSM_REF2_DATE,
               c.CSM_PREV_DOCNO                 AS CSM_PREV_DOCNO,
               c.CSM_PREV_DOC_TYPE              AS CSM_PREV_DOC_TYPE,
               c.CSM_PREV_FYCODE                AS CSM_PREV_FYCODE,
               c.CSM_DIVN_DOCNO                 AS CSM_DIVN_DOCNO,
               c.CSM_DEPT_DOCNO                 AS CSM_DEPT_DOCNO,
               c.CSM_UD_LETTER_TEXT             AS CSM_UD_LETTER_TEXT,
               c.CSM_UD_LABEL1                  AS CSM_UD_LABEL1,
               c.CSM_UD_LABEL2                  AS CSM_UD_LABEL2,
               c.CSM_UD_LABEL3                  AS CSM_UD_LABEL3,
               c.CSM_UD_LABEL4                  AS CSM_UD_LABEL4,
               c.CSM_UD_LABEL5                  AS CSM_UD_LABEL5,
               c.CSM_UD_LABEL6                  AS CSM_UD_LABEL6,
               c.CSM_UD_LABEL7                  AS CSM_UD_LABEL7,
               c.CSM_UD_LABEL8                  AS CSM_UD_LABEL8,
               c.CSM_UD_LABEL9                  AS CSM_UD_LABEL9,
               c.CSM_UD_LABEL10                 AS CSM_UD_LABEL10,
               c.CSM_ATTACHMENT_COUNT           AS CSM_ATTACHMENT_COUNT,
               c.CSM_ATTACHMENT_TS              AS CSM_ATTACHMENT_TS,
               d.PROCDET_FYCODE                 AS PROCDET_FYCODE,
               d.PROCDET_DOCTYPE                AS PROCDET_DOCTYPE,
               d.PROCDET_DOCNO                  AS PROCDET_DOCNO,
               d.PROCDET_DOCSRNO                AS PROCDET_DOCSRNO,
               d.PROCDET_ITEM_CODE              AS PROCDET_ITEM_CODE,
               d.PROCDET_ITEM_DESC              AS PROCDET_ITEM_DESC,
               d.PROCDET_GOOD_QTY               AS PROCDET_GOOD_QTY,
               d.PROCDET_DAMAGE_QTY             AS PROCDET_DAMAGE_QTY,
               d.PROCDET_REASON                 AS PROCDET_REASON,
               d.PROCDET_REMARKS                AS PROCDET_REMARKS,
               d.PROCDET_UNIT_DOCNO             AS PROCDET_UNIT_DOCNO,
               d.PROCDET_REWORK_QTY             AS PROCDET_REWORK_QTY,
               d.PROCDET_REWORK_CASTERS         AS PROCDET_REWORK_CASTERS,
               d.PROCDET_DAMAGE_CASTERS         AS PROCDET_DAMAGE_CASTERS,
               d.PROCDET_PREVIOUS_DOCTYPE       AS PROCDET_PREVIOUS_DOCTYPE,
               d.PROCDET_PREVIOUS_DOCNO         AS PROCDET_PREVIOUS_DOCNO,
               d.PROCDET_PREVIOUS_DOCSRNO       AS PROCDET_PREVIOUS_DOCSRNO,
               d.PROCDET_PREVIOUS_FYCODE        AS PROCDET_PREVIOUS_FYCODE,
               d.PROCDET_TROLLEY_DOCNO          AS PROCDET_TROLLEY_DOCNO,
               d.PROCDET_AFTER_DOC_QTY          AS PROCDET_AFTER_DOC_QTY,
               d.PROCDET_LEAK_QTY               AS PROCDET_LEAK_QTY,
               d.PROCDET_LINE_NUMBER            AS PROCDET_LINE_NUMBER,
               d.PROCDET_BATCH_DETAILS          AS PROCDET_BATCH_DETAILS,
               d.PROCDET_QTY                    AS PROCDET_QTY,
               d.PROCDET_MACHINE_NO             AS PROCDET_MACHINE_NO,
               d.PROCDET_EMPLOYEE_TARGET        AS PROCDET_EMPLOYEE_TARGET,
               d.PROCDET_PLAN_DAYS              AS PROCDET_PLAN_DAYS,
               d.PROCDET_PLANNING_CASTERS       AS PROCDET_PLANNING_CASTERS,
               d.PROCDET_OUTPUT_NORM            AS PROCDET_OUTPUT_NORM,
               d.PROCDET_MOULD_COUNT            AS PROCDET_MOULD_COUNT,
               d.PROCDET_DOCDATE                AS PROCDET_DOCDATE,
               d.PROCDET_FG_STOCK_DOCNO         AS PROCDET_FG_STOCK_DOCNO,
               d.PROCDET_FG_STOCK_DESC          AS PROCDET_FG_STOCK_DESC,
               d.PROCDET_FG_UNIT_DOCNO          AS PROCDET_FG_UNIT_DOCNO,
               d.PROCDET_FG_QTY                 AS PROCDET_FG_QTY,
               d.PROCDET_FG_SYSTEM_BATCH        AS PROCDET_FG_SYSTEM_BATCH,
               d.PROCDET_FG_MAIN_PDO_BATCH      AS PROCDET_FG_MAIN_PDO_BATCH,
               d.PROCDET_FG_EXPIRY_BATCH        AS PROCDET_FG_EXPIRY_BATCH,
               d.PROCDET_PDO_FYCODE             AS PROCDET_PDO_FYCODE,
               d.PROCDET_PDO_DOCTYPE            AS PROCDET_PDO_DOCTYPE,
               d.PROCDET_PDO_DOCNO              AS PROCDET_PDO_DOCNO,
               d.PROCDET_PDO_DOCSRNO            AS PROCDET_PDO_DOCSRNO,
               d.PROCDET_CURRENT_PDO_FYCODE     AS PROCDET_CURRENT_PDO_FYCODE,
               d.PROCDET_CURRENT_PDO_DOCTYPE    AS PROCDET_CURRENT_PDO_DOCTYPE,
               d.PROCDET_CURRENT_PDO_DOCNO      AS PROCDET_CURRENT_PDO_DOCNO,
               d.PROCDET_CURRENT_PDO_DOCSRNO    AS PROCDET_CURRENT_PDO_DOCSRNO,
               d.PROCDET_RATE                   AS PROCDET_RATE,
               d.PROCDET_AMOUNT                 AS PROCDET_AMOUNT,
               d.PROCDET_YIELD_PERC             AS PROCDET_YIELD_PERC,
               d.PROCDET_LOC_DOCNO              AS PROCDET_LOC_DOCNO,
               d.PROCDET_ETP_FROM_DATE          AS PROCDET_ETP_FROM_DATE,
               d.PROCDET_ETP_TO_DATE            AS PROCDET_ETP_TO_DATE,
               d.PROCDET_ETP_TOTAL_EXPENSE      AS PROCDET_ETP_TOTAL_EXPENSE,
               d.PROCDET_ETP_TOTAL_QTY          AS PROCDET_ETP_TOTAL_QTY,
               d.PROCDET_ETP_COST_PER_UNIT      AS PROCDET_ETP_COST_PER_UNIT,
               0 AS SERIAL_NO
        FROM   process_header p WITH (NOLOCK)
        LEFT OUTER JOIN cosmo_header c WITH (NOLOCK) ON c.CSM_FYCODE = p.PROC_FYCODE AND c.CSM_DOCTYPE = p.PROC_DOCTYPE AND c.CSM_DOCNO = p.PROC_DOCNO
        INNER JOIN process_details d WITH (NOLOCK) ON d.PROCDET_FYCODE = p.PROC_FYCODE AND d.PROCDET_DOCTYPE = p.PROC_DOCTYPE AND d.PROCDET_DOCNO = p.PROC_DOCNO
        WHERE  p.PROC_DOCTYPE = @strDocType
          AND  (@dtFm IS NULL OR c.CSM_DOCDATE >= @dtFm)
          AND  (@dtTo IS NULL OR c.CSM_DOCDATE <  DATEADD(DAY, 1, @dtTo))'
          + @strFilterCondition + N'
        ORDER BY c.CSM_DOCDATE DESC, TRY_CAST(p.PROC_DOCNO AS BIGINT) DESC, p.PROC_DOCNO, d.PROCDET_DOCSRNO;'

    EXEC sp_executesql @strSQLString,
         N'@strDocType NVARCHAR(6), @dtFm DATETIME, @dtTo DATETIME',
         @strDocType, @dtFm, @dtTo

    EXEC [usp_GRID_LoadGridSettings] @strLoginId, @strDocType, @strLayoutKey, @strModuleName, ''
END
GO
