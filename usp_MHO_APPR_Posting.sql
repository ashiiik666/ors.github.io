USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Machine Handover (MHO) approval posting
	  1. Stock: the FULL stock balance of the FROM person's default location, as on the document date,
	     is transferred to the TO person's default location (minus row at FROM location, plus row at TO location,
	     item by item and batch by batch, at the balance's average cost).
	  2. Fixed asset master: machines on the document that are tagged to the FROM person (FAMST_GRP3 = employee code)
	     are re-tagged to the TO person's employee code.

	EXEC usp_MHO_APPR_Posting
		@strFyCode = N'CFY', @strDocType = N'MHO',
		@strXmlDocDetails = N'<FACTS><PARAMETERS><COLUMN1>MHO</COLUMN1><COLUMN2>1</COLUMN2></PARAMETERS></FACTS>',
		@strLoginID = N'ashwin.facts', @strUniqueKey = N'5D9EF407-2F4D-4051-8ECC-F188306357BC'
*/
ALTER PROCEDURE [dbo].[usp_MHO_APPR_Posting]
		@strFyCode				NVARCHAR(6),
		@strDocType				NVARCHAR(6),
		@strXmlDocDetails		NVARCHAR(MAX),
		@strLoginID				NVARCHAR(20),
		@strUniqueKey			NVARCHAR(50)
AS
BEGIN
	SET NOCOUNT ON;

	DECLARE	@idoc				INT,
			@strLCCurrency		NVARCHAR(20),
			@intLCRate			INT = 1,
			@strSourceDocType	NVARCHAR(20),
			@strMsg				NVARCHAR(500),
			@gUniqueKey			UNIQUEIDENTIFIER = NEWID()

	DECLARE @tblDocuments AS TABLE
	(
		fycode		NVARCHAR(6),
		doctype		NVARCHAR(6),
		docno		NVARCHAR(20)
	)

	-- One row per MHO document
	DECLARE @tblDocs AS TABLE
	(
		fycode		NVARCHAR(6),
		doctype		NVARCHAR(6),
		docno		NVARCHAR(20),
		docdate		DATETIME,
		from_user	NVARCHAR(100),
		to_user		NVARCHAR(100),
		from_loc	NVARCHAR(20),
		to_loc		NVARCHAR(20),
		from_emp	NVARCHAR(100),
		to_emp		NVARCHAR(100)
	)

	-- Machine lines (used for the fixed asset re-tag)
	DECLARE @tblLines AS TABLE
	(
		docno			NVARCHAR(20),
		machine_code	NVARCHAR(100)
	)

	-- Stock balance to transfer
	DECLARE @tblBal AS TABLE
	(
		srno			INT IDENTITY(1,1),
		fycode			NVARCHAR(6),
		doctype			NVARCHAR(6),
		docno			NVARCHAR(20),
		docdate			DATETIME,
		stock_docno		NVARCHAR(40),
		stock_doctype	NVARCHAR(20),
		batch_docno		NVARCHAR(100),
		qty				NUMERIC(18,3),
		cost_value		NUMERIC(18,3),
		from_loc		NVARCHAR(20),
		to_loc			NVARCHAR(20)
	)

	-- Documents being approved
	EXEC sp_xml_preparedocument @idoc OUTPUT, @strXmlDocDetails

	INSERT INTO @tblDocuments (fycode, doctype, docno)
	SELECT	@strFyCode, COLUMN1, COLUMN2
	FROM OPENXML(@idoc, 'FACTS/PARAMETERS', 2)
	WITH (
			COLUMN1		NVARCHAR(6),
			COLUMN2		NVARCHAR(20)
		)

	EXEC sp_xml_removedocument @idoc

	-- The stock trigger needs a GUID as the history tracking id
	SET @gUniqueKey = ISNULL(TRY_CONVERT(UNIQUEIDENTIFIER, @strUniqueKey), NEWID())

	SELECT	@strSourceDocType = dm_source_doctype
	FROM	document_master
	WHERE	dm_docno = @strDocType

	SELECT	@strLCCurrency = company_desc
	FROM	COMPANY_PARAMETER
	WHERE	COMPANY_CODE = 'CURRENCY'

	INSERT INTO @tblDocs (fycode, doctype, docno, docdate, from_user, to_user)
	SELECT	p.PROC_FYCODE, p.PROC_DOCTYPE, p.PROC_DOCNO,
			ISNULL(c.CSM_DOCDATE, GETDATE()),
			CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)),
			CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100))
	FROM	@tblDocuments t
	INNER JOIN process_header p
			ON	p.PROC_FYCODE  = t.fycode
			AND	p.PROC_DOCTYPE = t.doctype
			AND	p.PROC_DOCNO   = t.docno
	LEFT OUTER JOIN cosmo_header c
			ON	c.CSM_FYCODE  = p.PROC_FYCODE
			AND	c.CSM_DOCTYPE = p.PROC_DOCTYPE
			AND	c.CSM_DOCNO   = p.PROC_DOCNO

	-- Default location and employee code of both persons
	UPDATE	d
	SET		from_loc = fu.loc,
			from_emp = fu.emp,
			to_loc   = tu.loc,
			to_emp   = tu.emp
	FROM	@tblDocs d
	OUTER APPLY (	SELECT TOP 1 CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
								CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM USER_MASTER u
					WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.from_user
					   OR CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.from_user
					   OR CAST(u.USER_NAME AS NVARCHAR(200)) = d.from_user
					ORDER BY CASE WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.from_user THEN 0
					              WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.from_user THEN 1 ELSE 2 END) fu
	OUTER APPLY (	SELECT TOP 1 CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
								CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM USER_MASTER u
					WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.to_user
					   OR CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.to_user
					   OR CAST(u.USER_NAME AS NVARCHAR(200)) = d.to_user
					ORDER BY CASE WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.to_user THEN 0
					              WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.to_user THEN 1 ELSE 2 END) tu

	INSERT INTO @tblLines (docno, machine_code)
	SELECT	d.docno, CAST(x.PROCDET_ITEM_CODE AS NVARCHAR(100))
	FROM	@tblDocs d
	INNER JOIN process_details x
			ON	x.PROCDET_FYCODE  = d.fycode
			AND	x.PROCDET_DOCTYPE = d.doctype
			AND	x.PROCDET_DOCNO   = d.docno
	WHERE	ISNULL(CAST(x.PROCDET_ITEM_CODE AS NVARCHAR(100)), '') <> ''

	-- Validations
	IF NOT EXISTS (SELECT 1 FROM @tblDocs)
	BEGIN
		RAISERROR ('Document not found for posting.', 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblDocs WHERE ISNULL(from_user, '') = '' OR ISNULL(to_user, '') = '')
	BEGIN
		RAISERROR ('From Person and To Person are required for posting.', 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblDocs WHERE ISNULL(from_loc, '') = '' OR ISNULL(to_loc, '') = '')
	BEGIN
		SELECT TOP 1 @strMsg = 'No default location is set in the user master for '
				+ CASE WHEN ISNULL(from_loc, '') = '' THEN 'From Person ' + from_user ELSE 'To Person ' + to_user END + '.'
		FROM @tblDocs WHERE ISNULL(from_loc, '') = '' OR ISNULL(to_loc, '') = ''
		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblDocs WHERE ISNULL(to_emp, '') = '')
	BEGIN
		SELECT TOP 1 @strMsg = 'No employee code is tagged to To Person ' + to_user + ' in the user master.'
		FROM @tblDocs WHERE ISNULL(to_emp, '') = ''
		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	-- A document that already has stock rows is not posted again
	IF EXISTS (SELECT 1 FROM @tblDocs d
			   INNER JOIN stock_transaction x WITH (NOLOCK)
					   ON x.sttrn_fycode = d.fycode AND x.sttrn_doctype = d.doctype AND x.sttrn_docno = d.docno)
	BEGIN
		SELECT TOP 1 @strMsg = 'Stock for document ' + d.doctype + '-' + d.docno + ' is already posted.'
		FROM @tblDocs d
		INNER JOIN stock_transaction x WITH (NOLOCK)
				ON x.sttrn_fycode = d.fycode AND x.sttrn_doctype = d.doctype AND x.sttrn_docno = d.docno
		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	-------------------------------------------------------------------------------------------
	-- 1. Stock balance of the FROM location as on the document date (item + batch wise)
	--    The document's own rows are excluded and a document already posted is skipped.
	-------------------------------------------------------------------------------------------
	INSERT INTO @tblBal (fycode, doctype, docno, docdate, stock_docno, stock_doctype, batch_docno, qty, cost_value, from_loc, to_loc)
	SELECT	d.fycode, d.doctype, d.docno, d.docdate,
			st.sttrn_stock_docno,
			MAX(st.sttrn_stock_doctype),
			st.STTRN_BATCH_DOCNO,
			SUM(st.sttrn_qty),
			SUM(ISNULL(st.sttrn_cost_value, 0)),
			d.from_loc, d.to_loc
	FROM	@tblDocs d
	INNER JOIN stock_transaction st WITH (NOLOCK)
			ON	st.sttrn_location_docno = d.from_loc
			AND	st.sttrn_docdate < DATEADD(DAY, 1, CAST(d.docdate AS DATE))
			AND	NOT (st.sttrn_fycode = d.fycode AND st.sttrn_doctype = d.doctype AND st.sttrn_docno = d.docno)
	WHERE	NOT EXISTS (SELECT 1 FROM stock_transaction x WITH (NOLOCK)
						WHERE x.sttrn_fycode = d.fycode AND x.sttrn_doctype = d.doctype AND x.sttrn_docno = d.docno)
	GROUP BY d.fycode, d.doctype, d.docno, d.docdate, d.from_loc, d.to_loc,
			st.sttrn_stock_docno, st.STTRN_BATCH_DOCNO
	HAVING	SUM(st.sttrn_qty) > 0

	-- Minus at the FROM location
	INSERT INTO stock_transaction
	(
		sttrn_fycode, sttrn_doctype, sttrn_docno, sttrn_stock_doctype, sttrn_docsrno, sttrn_docdate,
		sttrn_stock_desc, sttrn_ac_docno, sttrn_subledger_docno, sttrn_curr_docno, sttrn_curr_rate,
		sttrn_qty, sttrn_unit_docno, sttrn_rate, sttrn_amount,
		sttrn_cost_value, sttrn_cost_rate,
		sttrn_cat_ref, sttrn_stock_docno, sttrn_location_docno, sttrn_source_doctype, sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID, STTRN_BATCH_DOCNO
	)
	SELECT	b.fycode, b.doctype, b.docno, b.stock_doctype, (b.srno * 2) - 1, b.docdate,
			s.stkmst_desc, NULL, NULL, @strLCCurrency, @intLCRate,
			b.qty * -1, s.stkmst_unit_docno, b.cost_value / b.qty, b.cost_value * -1,
			b.cost_value * -1, b.cost_value / b.qty,
			NULL, b.stock_docno, b.from_loc, @strSourceDocType, NULL,
			@gUniqueKey, b.batch_docno
	FROM	@tblBal b
	INNER JOIN stock_master s WITH (NOLOCK)
			ON s.stkmst_docno = b.stock_docno

	-- Plus at the TO location
	INSERT INTO stock_transaction
	(
		sttrn_fycode, sttrn_doctype, sttrn_docno, sttrn_stock_doctype, sttrn_docsrno, sttrn_docdate,
		sttrn_stock_desc, sttrn_ac_docno, sttrn_subledger_docno, sttrn_curr_docno, sttrn_curr_rate,
		sttrn_qty, sttrn_unit_docno, sttrn_rate, sttrn_amount,
		sttrn_cost_value, sttrn_cost_rate,
		sttrn_cat_ref, sttrn_stock_docno, sttrn_location_docno, sttrn_source_doctype, sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID, STTRN_BATCH_DOCNO
	)
	SELECT	b.fycode, b.doctype, b.docno, b.stock_doctype, (b.srno * 2), b.docdate,
			s.stkmst_desc, NULL, NULL, @strLCCurrency, @intLCRate,
			b.qty, s.stkmst_unit_docno, b.cost_value / b.qty, b.cost_value,
			b.cost_value, b.cost_value / b.qty,
			NULL, b.stock_docno, b.to_loc, @strSourceDocType, NULL,
			@gUniqueKey, b.batch_docno
	FROM	@tblBal b
	INNER JOIN stock_master s WITH (NOLOCK)
			ON s.stkmst_docno = b.stock_docno

	-------------------------------------------------------------------------------------------
	-- 2. Fixed asset master: re-tag the document's machines from the FROM person to the TO person
	-------------------------------------------------------------------------------------------
	UPDATE	f
	SET		FAMST_GRP3 = d.to_emp
	FROM	FA_MASTER f
	INNER JOIN @tblLines l
			ON CAST(f.FAMST_DOCNO AS NVARCHAR(100)) = l.machine_code
	INNER JOIN @tblDocs d
			ON d.docno = l.docno
	WHERE	CAST(f.FAMST_GRP3 AS NVARCHAR(100)) = d.from_emp
	  AND	ISNULL(f.FAMST_ACTIVE_STATUS, 0) = 0
END
