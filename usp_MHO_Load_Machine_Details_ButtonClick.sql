USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
    usp_MHO_Load_Machine_Details_ButtonClick
    Load machines (fixed assets) of the salesman into the grid.

    Salesman rule
      1. Salesman tagged on the logged-in user (user master USER_DEFAULT_SMAN_DOCNO) -> always used,
         the header value is ignored so a user can only load his own machines.
      2. User not tagged -> header DFES_MODE (salesman code) if given.
      3. Neither -> all machines that have a salesman.

    ==== NAMES TO CONFIRM (assumed, adjust to your schema) ====
      User master      : USER_MASTER        (USER_LOGINID, USER_DEFAULT_SMAN_DOCNO)
      Fixed asset      : FIXED_ASSET_MASTER (FAMST_DOCNO, FAMST_DESC, FAMST_SMAN_DOCNO, FAMST_ACTIVE_STATUS)
      Salesman master  : SALESMAN_MASTER    (SMAN_DOCNO, SMAN_DESC)
    The grid output columns / REPLACE_SOURCE are unchanged from the old procedure.
*/
ALTER PROCEDURE [dbo].[usp_MHO_Load_Machine_Details_ButtonClick]
    @strFyCode              NVARCHAR(6),
    @strLoginId             NVARCHAR(20),
    @strDocType             NVARCHAR(6),
    @strDocNo               NVARCHAR(20),
    @strHeaderFormParameter NVARCHAR(MAX) = '',
    @strDetailFormParameter NVARCHAR(MAX) = '',
    @strXmlDocDetails1      NVARCHAR(MAX) = ''
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @strHeaderSman NVARCHAR(100),
            @strUserSman   NVARCHAR(100),
            @strSman       NVARCHAR(100)

    -- header salesman (optional)
    IF ISNULL(@strHeaderFormParameter, '') = ''
        SET @strHeaderFormParameter = '<FACTS><PARAMETERS /></FACTS>'

    SELECT  @strHeaderSman = NULLIF(LTRIM(RTRIM(x.p.value('(DFES_MODE)[1]', 'NVARCHAR(100)'))), N'')
    FROM    (SELECT CAST(@strHeaderFormParameter AS XML) AS xm) h
    CROSS APPLY h.xm.nodes('/FACTS/PARAMETERS') AS x(p)

    -- salesman tagged on the user master
    SELECT  @strUserSman = NULLIF(LTRIM(RTRIM(u.USER_DEFAULT_SMAN_DOCNO)), N'')
    FROM    USER_MASTER u
    WHERE   u.USER_LOGINID = @strLoginId

    SET @strSman = ISNULL(@strUserSman, @strHeaderSman)

    DECLARE @tempTable AS TABLE
    (
        CCLDET_FYCODE           NVARCHAR(6),
        CCLDET_DOCTYPE          NVARCHAR(6),
        CCLDET_DOCNO            NVARCHAR(20),
        CCLDET_DOCSRNO          INT,
        CCLDET_DOCDATE          DATETIME,
        CCLDET_SALESMAN_CODE    NVARCHAR(100),
        CCLDET_SALESMAN_NAME    NVARCHAR(MAX),
        CCLDET_MACHINE_CODE     NVARCHAR(100),
        CCLDET_MACHINE_NAME     NVARCHAR(MAX)
    )

    INSERT INTO @tempTable
    SELECT  @strFyCode,
            @strDocType,
            @strDocNo,
            ROW_NUMBER() OVER (ORDER BY fa.FAMST_SMAN_DOCNO, fa.FAMST_DOCNO),
            GETDATE(),
            fa.FAMST_SMAN_DOCNO,
            sm.SMAN_DESC,
            fa.FAMST_DOCNO,
            fa.FAMST_DESC
    FROM    FIXED_ASSET_MASTER fa
    LEFT OUTER JOIN SALESMAN_MASTER sm ON sm.SMAN_DOCNO = fa.FAMST_SMAN_DOCNO
    WHERE   fa.FAMST_SMAN_DOCNO IS NOT NULL
    AND     (@strSman IS NULL OR fa.FAMST_SMAN_DOCNO = @strSman)
    AND     ISNULL(fa.FAMST_ACTIVE_STATUS, 0) = 0       -- confirm active-status convention

    IF NOT EXISTS (SELECT 1 FROM @tempTable)
    BEGIN
        RAISERROR('No machines (fixed assets) found for the salesman', 16, 1)
        RETURN
    END

    SELECT 0 AS UPDATE_SOURCE

    SELECT  CCLDET_FYCODE, CCLDET_DOCTYPE, CCLDET_DOCNO, CCLDET_DOCSRNO, CCLDET_DOCDATE,
            CCLDET_SALESMAN_CODE, CCLDET_SALESMAN_NAME, CCLDET_MACHINE_CODE, CCLDET_MACHINE_NAME,
            0 AS IsError,
            1 AS REPLACE_SOURCE
    FROM    @tempTable
    ORDER BY CCLDET_DOCSRNO
END
GO
