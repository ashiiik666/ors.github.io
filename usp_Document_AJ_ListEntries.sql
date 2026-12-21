USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[usp_Document_AJ_ListEntries]
    @strFyCode    nvarchar(6),
    @strDocType   nvarchar(6),
    @strDocNo     nvarchar(20),
    @strAJDocNo   nvarchar(20),
    @strTableName nvarchar(50),
    @strLoginID   nvarchar(20)
AS
SET NOCOUNT ON;

DECLARE @strPrefix nvarchar(20), @strSQL nvarchar(max);

IF @strTableName = 'AJ_CCH_DENOMINATIONS'
BEGIN
    -- Fixed denominations, left-joined to whatever is already saved
    SELECT  @strFyCode                         AS CCHD_FYCODE,
            @strDocType                        AS CCHD_DOCTYPE,
            @strDocNo                          AS CCHD_DOCNO,
            @strAJDocNo                        AS CCHD_AJ_DOCNO,
            v.SrNo                             AS CCHD_DOCSRNO,
            ISNULL(d.CCHD_DOCDATE, GETDATE())  AS CCHD_DOCDATE,
            d.CCHD_REMARKS,
            v.Code                             AS CCHD_DENOMINATION_CODE,
            d.CCHD_DENOMINATION_AMOUNT,
            d.CCHD_CREATED_BY,
            d.CCHD_CREATED_TS
    FROM (VALUES (1,N'5'),(2,N'10'),(3,N'20'),(4,N'50'),
                 (5,N'100'),(6,N'500'),(7,N'1000')) AS v(SrNo, Code)
    LEFT JOIN dbo.AJ_CCH_DENOMINATIONS d
           ON  d.CCHD_FYCODE            = @strFyCode
           AND d.CCHD_DOCTYPE           = @strDocType
           AND d.CCHD_DOCNO             = @strDocNo
           AND d.CCHD_AJ_DOCNO          = @strAJDocNo
           AND d.CCHD_DENOMINATION_CODE = v.Code
    ORDER BY v.SrNo;
END
ELSE
BEGIN
    SELECT TOP 1 @strPrefix = REPLACE(c.name, 'FYCODE', '')
    FROM sys.columns c
    JOIN sys.objects o ON o.object_id = c.object_id
    WHERE o.name = @strTableName AND c.name LIKE '%FYCODE'
    ORDER BY c.column_id ASC;

    DECLARE @nSaved int = 0;

    IF @strTableName = 'AJ_CONTRACT_AGREEMENT_LOCATION'
    BEGIN
        -- Already saved rows for this annexure?
        SET @strSQL = N'SELECT @cnt = COUNT(*) FROM ' + QUOTENAME(@strTableName) + N'
            WHERE ' + QUOTENAME(@strPrefix + 'FYCODE')   + N' = @fy  AND '
                    + QUOTENAME(@strPrefix + 'DOCTYPE')  + N' = @dt  AND '
                    + QUOTENAME(@strPrefix + 'DOCNO')    + N' = @dn  AND '
                    + QUOTENAME(@strPrefix + 'AJ_DOCNO') + N' = @aj';

        EXEC sp_executesql @strSQL,
             N'@fy nvarchar(6), @dt nvarchar(6), @dn nvarchar(20), @aj nvarchar(20), @cnt int OUTPUT',
             @fy = @strFyCode, @dt = @strDocType, @dn = @strDocNo, @aj = @strAJDocNo, @cnt = @nSaved OUTPUT;
    END

    IF @strTableName = 'AJ_CONTRACT_AGREEMENT_LOCATION' AND @nSaved = 0
    BEGIN
        -- Nothing saved yet: one row per unit of each machine line item (qty 10 -> 10 rows),
        -- carrying the line's item code. The location column is left blank for free-text entry.
        DECLARE @strItemCol sysname, @strDescCol sysname, @strCols nvarchar(max);

        SELECT TOP 1 @strItemCol = c.name
        FROM sys.columns c
        WHERE c.object_id = OBJECT_ID(@strTableName)
          AND (   c.name LIKE @strPrefix + '%ITEM%CODE%'
               OR c.name LIKE @strPrefix + '%ITEM%DOCNO%'
               OR c.name LIKE @strPrefix + '%STOCK%DOCNO%'
               OR c.name LIKE @strPrefix + '%MACHINE%')
        ORDER BY c.column_id;

        -- Description column: first column with DESC in its name (item/line item description)
        SELECT TOP 1 @strDescCol = c.name
        FROM sys.columns c
        WHERE c.object_id = OBJECT_ID(@strTableName)
          AND c.name LIKE @strPrefix + '%DESC%'
          AND c.name <> ISNULL(@strItemCol, '')
        ORDER BY CASE WHEN c.name LIKE @strPrefix + '%ITEM%DESC%' THEN 0 ELSE 1 END, c.column_id;

        -- Every column of the table is returned, in table order and with its own data type
        SET @strCols = STUFF((
            SELECT  N', ' +
                    CASE
                        WHEN c.name = @strPrefix + 'FYCODE'    THEN N'@fy'
                        WHEN c.name = @strPrefix + 'DOCTYPE'   THEN N'@dt'
                        WHEN c.name = @strPrefix + 'DOCNO'     THEN N'@dn'
                        WHEN c.name = @strPrefix + 'AJ_DOCNO'  THEN N'@aj'
                        WHEN c.name = @strPrefix + 'DOCSRNO'   THEN N'x.RowSr'
                        WHEN c.name = @strItemCol              THEN N'x.ItemCode'
                        WHEN c.name = @strDescCol              THEN N'x.ItemDesc'
                        ELSE N'CAST(NULL AS ' +
                             CASE
                                WHEN t.name IN ('char','varchar','binary','varbinary')
                                     THEN t.name + '(' + CASE WHEN c.max_length = -1 THEN 'max' ELSE CAST(c.max_length AS varchar(10)) END + ')'
                                WHEN t.name IN ('nchar','nvarchar')
                                     THEN t.name + '(' + CASE WHEN c.max_length = -1 THEN 'max' ELSE CAST(c.max_length / 2 AS varchar(10)) END + ')'
                                WHEN t.name IN ('decimal','numeric')
                                     THEN t.name + '(' + CAST(c.precision AS varchar(5)) + ',' + CAST(c.scale AS varchar(5)) + ')'
                                ELSE t.name
                             END + N')'
                    END + N' AS ' + QUOTENAME(c.name)
            FROM sys.columns c
            JOIN sys.types t ON t.user_type_id = c.user_type_id
            WHERE c.object_id = OBJECT_ID(@strTableName)
            ORDER BY c.column_id
            FOR XML PATH(''), TYPE).value('.', 'nvarchar(max)'), 1, 2, '');

        SET @strSQL = N'SELECT ' + @strCols + N'
        FROM (
            SELECT  d.SRRDET_STOCK_DOCNO AS ItemCode,
                    d.SRRDET_STOCK_DESC  AS ItemDesc,
                    ROW_NUMBER() OVER (ORDER BY d.SRRDET_DOCSRNO, n.n) AS RowSr
            FROM    SPACE_RENTAL_RATE_DETAILS d
            INNER JOIN (SELECT TOP (5000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
                        FROM sys.all_objects a CROSS JOIN sys.all_objects b) n
                    ON n.n <= CAST(ISNULL(d.SRRDET_QTY, 0) AS int)
            WHERE   d.SRRDET_FYCODE  = @fy
              AND   d.SRRDET_DOCTYPE = @dt
              AND   d.SRRDET_DOCNO   = @dn
              AND   d.SRRDET_STOCK_DOCTYPE = ''MM''          -- machine lines only
              AND   ISNULL(d.SRRDET_STOCK_DOCNO, '''') <> ''''
        ) x
        ORDER BY x.RowSr';

        EXEC sp_executesql @strSQL,
             N'@fy nvarchar(6), @dt nvarchar(6), @dn nvarchar(20), @aj nvarchar(20)',
             @fy = @strFyCode, @dt = @strDocType, @dn = @strDocNo, @aj = @strAJDocNo;
    END
    ELSE
    BEGIN
        -- QUOTENAME + parameters: no SQL injection, plan reuse
        SET @strSQL = N'SELECT * FROM ' + QUOTENAME(@strTableName) + N'
            WHERE ' + QUOTENAME(@strPrefix + 'FYCODE')   + N' = @fy  AND '
                    + QUOTENAME(@strPrefix + 'DOCTYPE')  + N' = @dt  AND '
                    + QUOTENAME(@strPrefix + 'DOCNO')    + N' = @dn  AND '
                    + QUOTENAME(@strPrefix + 'AJ_DOCNO') + N' = @aj
            ORDER BY ' + QUOTENAME(@strPrefix + 'DOCSRNO') + N' ASC';

        EXEC sp_executesql @strSQL,
             N'@fy nvarchar(6), @dt nvarchar(6), @dn nvarchar(20), @aj nvarchar(20)',
             @fy = @strFyCode, @dt = @strDocType, @dn = @strDocNo, @aj = @strAJDocNo;
    END
END

-- Foreign-key metadata result set (unchanged)
SELECT  pk.COLUMN_NAME AS MasterKeyColum,
        t.name         AS TableName,
        COL_NAME(fc.parent_object_id, fc.parent_column_id) AS ColName
FROM sys.foreign_keys AS f
INNER JOIN sys.foreign_key_columns AS fc ON f.object_id = fc.constraint_object_id
INNER JOIN sys.tables t ON t.object_id = fc.referenced_object_id
OUTER APPLY (
    SELECT TOP 1 column_name
    FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
    WHERE OBJECTPROPERTY(OBJECT_ID(constraint_name), 'IsPrimaryKey') = 1
      AND table_name = t.name
) pk
WHERE OBJECT_NAME(f.parent_object_id) = 'annexure_journal_details'
