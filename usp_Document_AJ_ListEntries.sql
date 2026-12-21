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

    IF @strTableName = 'AJ_CONTRACT_AGREEMENT_LOCATION'
    BEGIN
        IF EXISTS (SELECT 1 FROM dbo.AJ_CONTRACT_AGREEMENT_LOCATION
                   WHERE AJCA_FYCODE   = @strFyCode
                     AND AJCA_DOCTYPE  = @strDocType
                     AND AJCA_DOCNO    = @strDocNo
                     AND AJCA_AJ_DOCNO = @strAJDocNo
                     AND ISNULL(AJCA_MACHINE_CODE, '') <> '')
        BEGIN
            -- Already saved with machine details: return what the user saved
            SELECT *
            FROM   dbo.AJ_CONTRACT_AGREEMENT_LOCATION
            WHERE  AJCA_FYCODE   = @strFyCode
              AND  AJCA_DOCTYPE  = @strDocType
              AND  AJCA_DOCNO    = @strDocNo
              AND  AJCA_AJ_DOCNO = @strAJDocNo
            ORDER BY AJCA_DOCSRNO;
        END
        ELSE
        BEGIN
            -- One row per unit of each machine line item (qty 10 -> 10 rows) with its code and name.
            -- AJCA_LOCATION_NAME stays blank for free-text entry.
            SELECT  @strFyCode                     AS AJCA_FYCODE,
                    @strDocType                    AS AJCA_DOCTYPE,
                    @strDocNo                      AS AJCA_DOCNO,
                    @strAJDocNo                    AS AJCA_AJ_DOCNO,
                    x.RowSr                        AS AJCA_DOCSRNO,
                    GETDATE()                      AS AJCA_DOCDATE,
                    CAST(NULL AS nvarchar(20))     AS AJCA_CREATED_BY,
                    CAST(NULL AS datetime)         AS AJCA_CREATED_TS,
                    CAST(NULL AS nvarchar(200))    AS AJCA_LOCATION_NAME,
                    x.ItemCode                     AS AJCA_MACHINE_CODE,
                    x.ItemDesc                     AS AJCA_MACHINE_NAME
            FROM (
                SELECT  d.SRRDET_STOCK_DOCNO AS ItemCode,
                        d.SRRDET_STOCK_DESC  AS ItemDesc,
                        ROW_NUMBER() OVER (ORDER BY d.SRRDET_DOCSRNO, n.n) AS RowSr
                FROM    SPACE_RENTAL_RATE_DETAILS d
                INNER JOIN (SELECT TOP (5000) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
                            FROM sys.all_objects a CROSS JOIN sys.all_objects b) n
                        ON n.n <= CAST(ISNULL(d.SRRDET_QTY, 0) AS int)
                WHERE   d.SRRDET_FYCODE  = @strFyCode
                  AND   d.SRRDET_DOCTYPE = @strDocType
                  AND   d.SRRDET_DOCNO   = @strDocNo
                  AND   d.SRRDET_STOCK_DOCTYPE = 'MM'          -- machine lines only
                  AND   ISNULL(d.SRRDET_STOCK_DOCNO, '') <> ''
            ) x
            ORDER BY x.RowSr;
        END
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
