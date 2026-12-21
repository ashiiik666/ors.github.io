USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Machine Handover (MHO) approval posting
	  1. Stock transaction: reduce the machine from the FROM person's location,
	                        add it to the TO person's location (same pattern as usp_STV_APPR_StockApproval)
	  2. Fixed asset master: machines tagged to the FROM person (FAMST_GRP3 = employee code)
	                        are re-tagged to the TO person's employee code

	EXEC usp_MHO_APPR_Posting
		@strFyCode = N'CFY', @strDocType = N'MHO',
		@strXmlDocDetails = N'<FACTS><PARAMETERS><COLUMN1>MHO</COLUMN1><COLUMN2>1</COLUMN2></PARAMETERS></FACTS>',
		@strLoginID = N'ashwin.facts', @strUniqueKey = N'TEST1'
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
			@strStockDocType	NVARCHAR(6)  = N'MM',		-- stock doc type of machine stock items
			@strLCCurrency		NVARCHAR(20),
			@intLCRate			INT          = 1,
			@strSourceDocType	NVARCHAR(20),
			@strMsg				NVARCHAR(500)

	DECLARE @tblDocuments AS TABLE
	(
		fycode		NVARCHAR(6),
		doctype		NVARCHAR(6),
		docno		NVARCHAR(20)
	)

	DECLARE @tblLines AS TABLE
	(
		fycode			NVARCHAR(6),
		doctype			NVARCHAR(6),
		docno			NVARCHAR(20),
		docsrno			INT,
		docdate			DATETIME,
		machine_code	NVARCHAR(100),
		qty				NUMERIC(18,3),
		from_user		NVARCHAR(100),
		to_user			NVARCHAR(100),
		from_loc		NVARCHAR(20),
		to_loc			NVARCHAR(20),
		from_emp		NVARCHAR(100),
		to_emp			NVARCHAR(100)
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

	SELECT	@strSourceDocType = dm_source_doctype
	FROM	document_master
	WHERE	dm_docno = @strDocType

	SELECT	@strLCCurrency = company_desc
	FROM	COMPANY_PARAMETER
	WHERE	COMPANY_CODE = 'CURRENCY'

	-- One row per machine line
	INSERT INTO @tblLines (fycode, doctype, docno, docsrno, docdate, machine_code, qty, from_user, to_user)
	SELECT	p.PROC_FYCODE, p.PROC_DOCTYPE, p.PROC_DOCNO, d.PROCDET_DOCSRNO,
			c.CSM_DOCDATE,
			CAST(d.PROCDET_ITEM_CODE AS NVARCHAR(100)),
			ISNULL(NULLIF(d.PROCDET_QTY, 0), 1),
			CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)),
			CAST(p.PROC_OPERATOR_DOCNO AS NVARCHAR(100))
	FROM	@tblDocuments t
	INNER JOIN process_header p
			ON	p.PROC_FYCODE  = t.fycode
			AND	p.PROC_DOCTYPE = t.doctype
			AND	p.PROC_DOCNO   = t.docno
	INNER JOIN process_details d
			ON	d.PROCDET_FYCODE  = p.PROC_FYCODE
			AND	d.PROCDET_DOCTYPE = p.PROC_DOCTYPE
			AND	d.PROCDET_DOCNO   = p.PROC_DOCNO
	LEFT OUTER JOIN cosmo_header c
			ON	c.CSM_FYCODE  = p.PROC_FYCODE
			AND	c.CSM_DOCTYPE = p.PROC_DOCTYPE
			AND	c.CSM_DOCNO   = p.PROC_DOCNO
	WHERE	ISNULL(CAST(d.PROCDET_ITEM_CODE AS NVARCHAR(100)), '') <> ''

	-- User location and employee code of both persons
	UPDATE	l
	SET		from_loc = fu.loc,
			from_emp = fu.emp,
			to_loc   = tu.loc,
			to_emp   = tu.emp
	FROM	@tblLines l
	OUTER APPLY (	SELECT TOP 1 CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
								CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM USER_MASTER u
					WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.from_user
					   OR CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.from_user) fu
	OUTER APPLY (	SELECT TOP 1 CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
								CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM USER_MASTER u
					WHERE CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.to_user
					   OR CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.to_user) tu

	-- Validations
	IF NOT EXISTS (SELECT 1 FROM @tblLines)
	BEGIN
		RAISERROR ('No machine lines found to post.', 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblLines WHERE ISNULL(from_user, '') = '' OR ISNULL(to_user, '') = '')
	BEGIN
		RAISERROR ('From Person and To Person are required for posting.', 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblLines WHERE ISNULL(from_loc, '') = '' OR ISNULL(to_loc, '') = '')
	BEGIN
		SELECT TOP 1 @strMsg = 'No default location is set in the user master for '
				+ CASE WHEN ISNULL(from_loc, '') = '' THEN 'From Person ' + from_user ELSE 'To Person ' + to_user END + '.'
		FROM @tblLines WHERE ISNULL(from_loc, '') = '' OR ISNULL(to_loc, '') = ''
		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblLines WHERE ISNULL(to_emp, '') = '')
	BEGIN
		SELECT TOP 1 @strMsg = 'No employee code is tagged to To Person ' + to_user + ' in the user master.'
		FROM @tblLines WHERE ISNULL(to_emp, '') = ''
		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	-------------------------------------------------------------------------------------------
	-- 1a. Reduce the machine from the FROM person's location
	-------------------------------------------------------------------------------------------
	INSERT INTO stock_transaction
	(
		sttrn_fycode, sttrn_doctype, sttrn_docno, sttrn_stock_doctype, sttrn_docsrno, sttrn_docdate,
		sttrn_stock_desc, sttrn_ac_docno, sttrn_subledger_docno, sttrn_curr_docno, sttrn_curr_rate,
		sttrn_qty, sttrn_unit_docno, sttrn_rate, sttrn_amount,
		sttrn_cost_value, sttrn_cost_rate,
		sttrn_cat_ref, sttrn_stock_docno, sttrn_location_docno, sttrn_source_doctype, sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID, STTRN_BATCH_DOCNO
	)
	SELECT	l.fycode, l.doctype, l.docno, @strStockDocType, (l.docsrno * 2) - 1, l.docdate,
			s.stkmst_desc, NULL, NULL, @strLCCurrency, @intLCRate,
			l.qty * -1, s.stkmst_unit_docno, 0, 0,
			0, 0,
			NULL, s.stkmst_docno, l.from_loc, @strSourceDocType, NULL,
			@strUniqueKey, NULL
	FROM	@tblLines l
	INNER JOIN stock_master s WITH (NOLOCK)
			ON CAST(s.stkmst_docno AS NVARCHAR(100)) = l.machine_code

	-------------------------------------------------------------------------------------------
	-- 1b. Add the machine to the TO person's location
	-------------------------------------------------------------------------------------------
	INSERT INTO stock_transaction
	(
		sttrn_fycode, sttrn_doctype, sttrn_docno, sttrn_stock_doctype, sttrn_docsrno, sttrn_docdate,
		sttrn_stock_desc, sttrn_ac_docno, sttrn_subledger_docno, sttrn_curr_docno, sttrn_curr_rate,
		sttrn_qty, sttrn_unit_docno, sttrn_rate, sttrn_amount,
		sttrn_cost_value, sttrn_cost_rate,
		sttrn_cat_ref, sttrn_stock_docno, sttrn_location_docno, sttrn_source_doctype, sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID, STTRN_BATCH_DOCNO
	)
	SELECT	l.fycode, l.doctype, l.docno, @strStockDocType, (l.docsrno * 2), l.docdate,
			s.stkmst_desc, NULL, NULL, @strLCCurrency, @intLCRate,
			l.qty, s.stkmst_unit_docno, 0, 0,
			0, 0,
			NULL, s.stkmst_docno, l.to_loc, @strSourceDocType, NULL,
			@strUniqueKey, NULL
	FROM	@tblLines l
	INNER JOIN stock_master s WITH (NOLOCK)
			ON CAST(s.stkmst_docno AS NVARCHAR(100)) = l.machine_code

	-------------------------------------------------------------------------------------------
	-- 2. Fixed asset master: re-tag the machines from the FROM person to the TO person
	-------------------------------------------------------------------------------------------
	UPDATE	f
	SET		FAMST_GRP3 = l.to_emp
	FROM	FA_MASTER f
	INNER JOIN @tblLines l
			ON CAST(f.FAMST_DOCNO AS NVARCHAR(100)) = l.machine_code
	WHERE	CAST(f.FAMST_GRP3 AS NVARCHAR(100)) = l.from_emp
	  AND	ISNULL(f.FAMST_ACTIVE_STATUS, 0) = 0
END
