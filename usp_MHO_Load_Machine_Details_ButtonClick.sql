USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
    usp_MHO_Load_Machine_Details_ButtonClick
    "Load Corresponding Machines" button.

    Header fields (from @strHeaderFormParameter)
        PROC_EMP_DOCNO       From Person (user code)  -> required
        PROC_TROLLEY_DOCNO   To Person   (user code)  -> not used for loading

    Logic
        1. From Person blank                      -> error
        2. From Person not found in user master   -> error
        3. User has no employee code (USER_EMP_DOCNO)            -> error
        4. Machines = FA_MASTER rows whose FAMST_GRP3 (employee code) = employee code of the From Person (USER_MASTER.USER_EMP_DOCNO)
        5. No machines                            -> error
        6. Grid (replaced) :  PROCDET_ITEM_DESC   = machine code only
                              PROCDET_REASON      = assigned user code
                              PROCDET_REMARKS     = assigned user name

    ==== NAMES TO CONFIRM (assumed, adjust to your schema) ====
      User master : USER_MASTER (USER_DOCNO, USER_LOGINID, USER_EMP_DOCNO, USER_NAME, USER_EMP_DOCNO)
                    From Person is matched on USER_DOCNO / USER_LOGINID; employee code = USER_EMP_DOCNO
      Fixed asset : FA_MASTER    (FAMST_DOCNO, FAMST_GRP3, FAMST_ACTIVE_STATUS)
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

    DECLARE @strFromPerson  NVARCHAR(100),
            @strUserCode    NVARCHAR(100),
            @strUserName    NVARCHAR(MAX),
            @strEmpCode        NVARCHAR(100),
            @intFound       INT = 0

    IF ISNULL(@strHeaderFormParameter, '') = ''
        SET @strHeaderFormParameter = '<FACTS><PARAMETERS /></FACTS>'

    SELECT  @strFromPerson = NULLIF(LTRIM(RTRIM(x.p.value('(PROC_EMP_DOCNO)[1]', 'NVARCHAR(100)'))), N'')
    FROM    (SELECT CAST(@strHeaderFormParameter AS XML) AS xm) h
    CROSS APPLY h.xm.nodes('/FACTS/PARAMETERS') AS x(p)

    --=========================== VALIDATION ===========================--
    IF @strFromPerson IS NULL
    BEGIN
        RAISERROR('From Person is required to load the machines.', 16, 1)
        RETURN
    END

    SELECT TOP 1
            @intFound    = 1,
            @strUserCode = u.USER_DOCNO,
            @strUserName = u.USER_NAME,
            @strEmpCode     = NULLIF(LTRIM(RTRIM(CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)))), N'')
    FROM    USER_MASTER u
    WHERE   CAST(u.USER_DOCNO AS NVARCHAR(100)) = @strFromPerson
       OR   u.USER_LOGINID = @strFromPerson
       OR   CAST(u.USER_NAME AS NVARCHAR(200)) = @strFromPerson
    ORDER BY CASE WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = @strFromPerson THEN 0
                  WHEN u.USER_LOGINID = @strFromPerson THEN 1 ELSE 2 END

    IF @intFound = 0
    BEGIN
        RAISERROR('From Person %s was not found in the user master.', 16, 1, @strFromPerson)
        RETURN
    END

    IF @strEmpCode IS NULL
    BEGIN
        RAISERROR('No employee code is tagged to From Person %s in the user master.', 16, 1, @strFromPerson)
        RETURN
    END

    --=========================== MACHINES ===========================--
    DECLARE @tempTable AS TABLE
    (
        PROCDET_FYCODE      NVARCHAR(6),
        PROCDET_DOCTYPE     NVARCHAR(6),
        PROCDET_DOCNO       NVARCHAR(20),
        PROCDET_DOCSRNO     INT,
        PROCDET_ITEM_CODE   NVARCHAR(100),
        PROCDET_ITEM_DESC   NVARCHAR(100),
        PROCDET_REASON      NVARCHAR(100),
        PROCDET_REMARKS     NVARCHAR(MAX)
    )

    INSERT INTO @tempTable
    SELECT  @strFyCode,
            @strDocType,
            @strDocNo,
            ROW_NUMBER() OVER (ORDER BY fa.FAMST_DOCNO),
            fa.FAMST_DOCNO,
            fa.FAMST_DOCNO,                 -- machine column : machine code only
            ISNULL(@strUserCode, @strFromPerson),
            @strUserName
    FROM    FA_MASTER fa
    WHERE   fa.FAMST_GRP3 = @strEmpCode
    AND     ISNULL(fa.FAMST_ACTIVE_STATUS, 0) = 0       -- confirm active-status convention

    IF NOT EXISTS (SELECT 1 FROM @tempTable)
    BEGIN
        RAISERROR('No machines found in the fixed asset master for employee code %s (From Person %s).', 16, 1, @strEmpCode, @strFromPerson)
        RETURN
    END

    SELECT 0 AS UPDATE_SOURCE

    SELECT  PROCDET_FYCODE, PROCDET_DOCTYPE, PROCDET_DOCNO, PROCDET_DOCSRNO,
            PROCDET_ITEM_CODE, PROCDET_ITEM_DESC, PROCDET_REASON, PROCDET_REMARKS,
            0 AS IsError,
            1 AS REPLACE_SOURCE
    FROM    @tempTable
    ORDER BY PROCDET_DOCSRNO
END
GO
