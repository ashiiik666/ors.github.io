USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*-------------------------------------------------------------------------------------------------------------
Revision History:
sl no 	Date		Modified By		Notes
1		29-12-2022	Alan			standard prcoedure
2		29-12-2022	SATHAR			Added column Avaialble qty -ZAHRAT
3		07-03-2023	Alan			Added Van Sales Location Filter
4		22-03-2024	SATHAR			FILTER CONDITION CHANGED. ADDED NEW COLUMN IN LOCATION MASTER
5		14-10-2024	Ashwin			For ABCON INTERNATIONAL DRUG STORE
6		21-12-2026					Removed stray comma, NULL-safe qty compare, release XML handles
----------------------------------------------------------------------------------------------------------------*/
ALTER PROCEDURE [dbo].[usp_GRN_BATCH_GridValidate]
			@strFyCode					NVARCHAR(6),
			@strDocType					NVARCHAR(6),
			@strStockDocType			NVARCHAR(6),
			@strStockDocno				NVARCHAR(20),
			@strUnitCode				NVARCHAR(20),
			@strLocationDocno			NVARCHAR(20),
			@strJobDocno				NVARCHAR(20),
			@strLoginId					NVARCHAR(20),
			@dblQty						NUMERIC(18,3),
			@strXmlHeaderFormParam		NVARCHAR(MAX),
			@strXmlDetailFormParam		NVARCHAR(MAX),
			@strXmlBacthDetails			NVARCHAR(MAX)
AS
BEGIN
	DECLARE	@idoc			INT,
			@idoc1			INT,
			@strProdQty		NUMERIC(18,3),
			@strAssigndQty	NUMERIC(18,3)

	EXEC sp_xml_preparedocument @idoc  OUTPUT, @strXmlDetailFormParam
	EXEC sp_xml_preparedocument @idoc1 OUTPUT, @strXmlBacthDetails

	DECLARE @tempTable AS TABLE
	(
		SRRDET_FYCODE		NVARCHAR(6),
		SRRDET_DOCTYPE		NVARCHAR(6),
		SRRDET_DOCNO		NVARCHAR(20),
		SRRDET_DOCSRNO		INT,
		SRRDET_QTY			NUMERIC(18,3)
	)

	DECLARE @tempTable1 AS TABLE
	(
		ASSIGNEDQTY			NUMERIC(18,3),
		STMLTRN_DOCSRSRNO	INT,
		SELECTION			INT
	)

	INSERT INTO @tempTable (SRRDET_FYCODE, SRRDET_DOCTYPE, SRRDET_DOCNO, SRRDET_DOCSRNO, SRRDET_QTY)
	SELECT SRRDET_FYCODE, SRRDET_DOCTYPE, SRRDET_DOCNO, SRRDET_DOCSRNO, SRRDET_QTY
	FROM OPENXML(@idoc, 'NewDataSet/TABLE1', 2)
	WITH (
			SRRDET_FYCODE		NVARCHAR(6),
			SRRDET_DOCTYPE		NVARCHAR(6),
			SRRDET_DOCNO		NVARCHAR(20),
			SRRDET_DOCSRNO		INT,
			SRRDET_QTY			NUMERIC(18,3)
		)

	INSERT INTO @tempTable1 (ASSIGNEDQTY, STMLTRN_DOCSRSRNO, SELECTION)
	SELECT STMLTRN_QTY, STMLTRN_DOCSRSRNO, SELECTION
	FROM OPENXML(@idoc1, 'NewDataSet1/TABLE1', 2)
	WITH (
			STMLTRN_QTY			NUMERIC(18,3),
			STMLTRN_DOCSRSRNO	INT,
			SELECTION			INT
		)

	EXEC sp_xml_removedocument @idoc
	EXEC sp_xml_removedocument @idoc1

	-- Line item quantity must not be zero
	IF EXISTS (SELECT 1 FROM @tempTable WHERE ISNULL(SRRDET_QTY,0) = 0)
	BEGIN
		RAISERROR ('Line item quantity cannot be zero. Enter the quantity before assigning batch details.',16,1)
		RETURN
	END

	SELECT @strProdQty = SRRDET_QTY FROM @tempTable
	-- only ticked batch rows count
	SELECT @strAssigndQty = SUM(ASSIGNEDQTY) FROM @tempTable1 WHERE ISNULL(SELECTION,0) <> 0

	DECLARE @nBatchRows	INT
	SELECT @nBatchRows = COUNT(*) FROM @tempTable1 WHERE ISNULL(SELECTION,0) <> 0

	DECLARE @strProdTxt NVARCHAR(30) = CONVERT(NVARCHAR(30),ISNULL(@strProdQty,0)),
			@strAssgnTxt NVARCHAR(30) = CONVERT(NVARCHAR(30),ISNULL(@strAssigndQty,0)),
			@strRowsTxt NVARCHAR(30) = CONVERT(NVARCHAR(30),@nBatchRows)

	-- Batch qty may be less than or equal to the line item qty, never greater
	IF ISNULL(@strAssigndQty,0) > ISNULL(@strProdQty,0)
	BEGIN
		RAISERROR ('Batch qty (%s) cannot be greater than line item qty (%s).',16,1,@strAssgnTxt,@strProdTxt)
		RETURN
	END

	-- Number of batch line items may be less than or equal to the line item qty, never greater
	IF @nBatchRows > ISNULL(@strProdQty,0)
	BEGIN
		RAISERROR ('Number of batch line items (%s) cannot be greater than line item qty (%s).',16,1,@strRowsTxt,@strProdTxt)
		RETURN
	END
END
