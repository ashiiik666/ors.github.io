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
               c.CSM_DOCDATE                    AS CSM_DOCDATE,
               c.CSM_DIVN_DOCNO                 AS CSM_DIVN_DOCNO,
               CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)) AS PROC_EMP_DOCNO,
               fu.USER_NAME                         AS PROC_EMP_NAME,
               CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100)) AS PROC_TROLLEY_DOCNO,
               tu.USER_NAME                         AS PROC_TROLLEY_NAME,
               d.PROCDET_DOCSRNO                AS PROCDET_DOCSRNO,
               CAST(d.PROCDET_ITEM_CODE AS NVARCHAR(100)) AS PROCDET_ITEM_CODE,
               fm.FAMST_DESC                        AS PROCDET_MACHINE_NAME,
               0 AS SERIAL_NO
        FROM   process_header p WITH (NOLOCK)
        LEFT OUTER JOIN cosmo_header c WITH (NOLOCK) ON c.CSM_FYCODE = p.PROC_FYCODE AND c.CSM_DOCTYPE = p.PROC_DOCTYPE AND c.CSM_DOCNO = p.PROC_DOCNO
        OUTER APPLY (SELECT TOP 1 u.USER_NAME FROM USER_MASTER u WITH (NOLOCK) WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)) OR u.USER_LOGINID = CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)) OR CAST(u.USER_NAME AS NVARCHAR(200)) = CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100))) fu
        OUTER APPLY (SELECT TOP 1 u.USER_NAME FROM USER_MASTER u WITH (NOLOCK) WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100)) OR u.USER_LOGINID = CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100)) OR CAST(u.USER_NAME AS NVARCHAR(200)) = CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100))) tu
        INNER JOIN process_details d WITH (NOLOCK) ON d.PROCDET_FYCODE = p.PROC_FYCODE AND d.PROCDET_DOCTYPE = p.PROC_DOCTYPE AND d.PROCDET_DOCNO = p.PROC_DOCNO
        OUTER APPLY (SELECT TOP 1 m.FAMST_DESC FROM FA_MASTER m WITH (NOLOCK) WHERE CAST(m.FAMST_DOCNO AS NVARCHAR(100)) = CAST(d.PROCDET_ITEM_CODE AS NVARCHAR(100))) fm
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
