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
	  2. Fixed asset master: each machine on the document that is tagged to the FROM person (FAMST_GRP3 = employee code)
	     is re-tagged to its line user's employee code (TO person when the line has no user).
	  3. Service call log: one call per machine, assigned to the line user's employee code.

	EXEC usp_MHO_APPR_Posting
		@strFyCode			= N'CFY',
		@strDocType			= N'MHO',
		@strXmlDocDetails	= N'<FACTS><PARAMETERS><COLUMN1>MHO</COLUMN1><COLUMN2>1</COLUMN2></PARAMETERS></FACTS>',
		@strLoginID			= N'ashwin.facts',
		@strUniqueKey		= N'5D9EF407-2F4D-4051-8ECC-F188306357BC'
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

	-- Machine lines: each line carries its own assigned user (PROCDET_REASON = user, PROCDET_REMARKS = user name)
	DECLARE @tblLines AS TABLE
	(
		docno			NVARCHAR(20),
		docsrno			INT,
		machine_code	NVARCHAR(100),
		line_user		NVARCHAR(100),
		line_user2		NVARCHAR(100),
		line_emp		NVARCHAR(100)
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

	INSERT INTO @tblDocuments
	(
		fycode,
		doctype,
		docno
	)
	SELECT	@strFyCode,
			COLUMN1,
			COLUMN2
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

	INSERT INTO @tblDocs
	(
		fycode,
		doctype,
		docno,
		docdate,
		from_user,
		to_user
	)
	SELECT	p.PROC_FYCODE,
			p.PROC_DOCTYPE,
			p.PROC_DOCNO,
			ISNULL(c.CSM_DOCDATE, GETDATE()),
			CAST(p.PROC_EMP_DOCNO AS NVARCHAR(100)),
			CAST(p.PROC_TROLLEY_DOCNO AS NVARCHAR(100))
	FROM	@tblDocuments t
	INNER JOIN process_header p ON
				p.PROC_FYCODE = t.fycode AND
				p.PROC_DOCTYPE = t.doctype AND
				p.PROC_DOCNO = t.docno
	LEFT OUTER JOIN cosmo_header c ON
				c.CSM_FYCODE = p.PROC_FYCODE AND
				c.CSM_DOCTYPE = p.PROC_DOCTYPE AND
				c.CSM_DOCNO = p.PROC_DOCNO

	-- Default location and employee code of both persons
	UPDATE	d
	SET		from_loc = fu.loc,
			from_emp = fu.emp,
			to_loc   = tu.loc,
			to_emp   = tu.emp
	FROM	@tblDocs d
	OUTER APPLY (	SELECT TOP 1
							CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
							CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM	USER_MASTER u
					WHERE	CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.from_user
					   OR	CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.from_user
					   OR	CAST(u.USER_NAME AS NVARCHAR(200)) = d.from_user
					ORDER BY CASE	WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.from_user THEN 0
									WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.from_user THEN 1
									ELSE 2 END) fu
	OUTER APPLY (	SELECT TOP 1
							CAST(u.USER_DEFAULT_LOCATION_DOCNO AS NVARCHAR(20)) AS loc,
							CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)) AS emp
					FROM	USER_MASTER u
					WHERE	CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.to_user
					   OR	CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.to_user
					   OR	CAST(u.USER_NAME AS NVARCHAR(200)) = d.to_user
					ORDER BY CASE	WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = d.to_user THEN 0
									WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = d.to_user THEN 1
									ELSE 2 END) tu

	INSERT INTO @tblLines
	(
		docno,
		docsrno,
		machine_code,
		line_user,
		line_user2
	)
	SELECT	d.docno,
			x.PROCDET_DOCSRNO,
			CAST(x.PROCDET_ITEM_CODE AS NVARCHAR(100)),
			NULLIF(LTRIM(RTRIM(CAST(x.PROCDET_REASON AS NVARCHAR(100)))), ''),
			NULLIF(LTRIM(RTRIM(CAST(x.PROCDET_REMARKS AS NVARCHAR(100)))), '')
	FROM	@tblDocs d
	INNER JOIN process_details x ON
				x.PROCDET_FYCODE = d.fycode AND
				x.PROCDET_DOCTYPE = d.doctype AND
				x.PROCDET_DOCNO = d.docno
	WHERE	ISNULL(CAST(x.PROCDET_ITEM_CODE AS NVARCHAR(100)), '') <> ''

	-- Employee code of each line's assigned user (user code / login id / name; REASON first, then REMARKS)
	UPDATE	l
	SET		line_emp = ISNULL(lu1.emp, lu2.emp)
	FROM	@tblLines l
	OUTER APPLY (	SELECT TOP 1
							NULLIF(CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)), '') AS emp
					FROM	USER_MASTER u
					WHERE	CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.line_user
					   OR	CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.line_user
					   OR	CAST(u.USER_NAME AS NVARCHAR(200)) = l.line_user
					ORDER BY CASE	WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.line_user THEN 0
									WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.line_user THEN 1
									ELSE 2 END) lu1
	OUTER APPLY (	SELECT TOP 1
							NULLIF(CAST(u.USER_EMP_DOCNO AS NVARCHAR(100)), '') AS emp
					FROM	USER_MASTER u
					WHERE	CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.line_user2
					   OR	CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.line_user2
					   OR	CAST(u.USER_NAME AS NVARCHAR(200)) = l.line_user2
					ORDER BY CASE	WHEN CAST(u.USER_DOCNO AS NVARCHAR(100)) = l.line_user2 THEN 0
									WHEN CAST(u.USER_LOGINID AS NVARCHAR(100)) = l.line_user2 THEN 1
									ELSE 2 END) lu2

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
		SELECT TOP 1
				@strMsg = 'No default location is set in the user master for '
						+ CASE WHEN ISNULL(from_loc, '') = '' THEN 'From Person ' + from_user ELSE 'To Person ' + to_user END
						+ '.'
		FROM	@tblDocs
		WHERE	ISNULL(from_loc, '') = ''
		   OR	ISNULL(to_loc, '') = ''

		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	IF EXISTS (SELECT 1 FROM @tblDocs WHERE ISNULL(to_emp, '') = '')
	BEGIN
		SELECT TOP 1
				@strMsg = 'No employee code is tagged to To Person ' + to_user + ' in the user master.'
		FROM	@tblDocs
		WHERE	ISNULL(to_emp, '') = ''

		RAISERROR (@strMsg, 16, 1)
		RETURN
	END

	-- Re-posting: remove this document's earlier stock rows (only this document), then post afresh
	DELETE	st
	FROM	stock_transaction st
	INNER JOIN @tblDocs d ON
				st.sttrn_fycode = d.fycode AND
				st.sttrn_doctype = d.doctype AND
				st.sttrn_docno = d.docno

	-------------------------------------------------------------------------------------------
	-- 1. Stock balance of the FROM location as on the document date (item + batch wise)
	--    The document's own earlier rows were deleted above, so they never count.
	-------------------------------------------------------------------------------------------
	INSERT INTO @tblBal
	(
		fycode,
		doctype,
		docno,
		docdate,
		stock_docno,
		stock_doctype,
		batch_docno,
		qty,
		cost_value,
		from_loc,
		to_loc
	)
	SELECT	d.fycode,
			d.doctype,
			d.docno,
			d.docdate,
			st.sttrn_stock_docno,
			MAX(st.sttrn_stock_doctype),
			st.STTRN_BATCH_DOCNO,
			SUM(st.sttrn_qty),
			SUM(ISNULL(st.sttrn_cost_value, 0)),
			d.from_loc,
			d.to_loc
	FROM	@tblDocs d
	INNER JOIN stock_transaction st WITH (NOLOCK) ON
				st.sttrn_location_docno = d.from_loc AND
				st.sttrn_docdate < DATEADD(DAY, 1, CAST(d.docdate AS DATE))
	GROUP BY	d.fycode,
				d.doctype,
				d.docno,
				d.docdate,
				d.from_loc,
				d.to_loc,
				st.sttrn_stock_docno,
				st.STTRN_BATCH_DOCNO
	HAVING	SUM(st.sttrn_qty) > 0

	-- Minus at the FROM location
	INSERT INTO stock_transaction
	(
		sttrn_fycode,
		sttrn_doctype,
		sttrn_docno,
		sttrn_stock_doctype,
		sttrn_docsrno,
		sttrn_docdate,
		sttrn_stock_desc,
		sttrn_ac_docno,
		sttrn_subledger_docno,
		sttrn_curr_docno,
		sttrn_curr_rate,
		sttrn_qty,
		sttrn_unit_docno,
		sttrn_rate,
		sttrn_amount,
		sttrn_cost_value,
		sttrn_cost_rate,
		sttrn_cat_ref,
		sttrn_stock_docno,
		sttrn_location_docno,
		sttrn_source_doctype,
		sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID,
		STTRN_BATCH_DOCNO
	)
	SELECT	b.fycode,
			b.doctype,
			b.docno,
			b.stock_doctype,
			(b.srno * 2) - 1,
			b.docdate,
			s.stkmst_desc,
			NULL,
			NULL,
			@strLCCurrency,
			@intLCRate,
			b.qty * -1,
			s.stkmst_unit_docno,
			b.cost_value / b.qty,
			b.cost_value * -1,
			b.cost_value * -1,
			b.cost_value / b.qty,
			NULL,
			b.stock_docno,
			b.from_loc,
			@strSourceDocType,
			NULL,
			@gUniqueKey,
			b.batch_docno
	FROM	@tblBal b
	INNER JOIN stock_master s WITH (NOLOCK) ON
				s.stkmst_docno = b.stock_docno

	-- Plus at the TO location
	INSERT INTO stock_transaction
	(
		sttrn_fycode,
		sttrn_doctype,
		sttrn_docno,
		sttrn_stock_doctype,
		sttrn_docsrno,
		sttrn_docdate,
		sttrn_stock_desc,
		sttrn_ac_docno,
		sttrn_subledger_docno,
		sttrn_curr_docno,
		sttrn_curr_rate,
		sttrn_qty,
		sttrn_unit_docno,
		sttrn_rate,
		sttrn_amount,
		sttrn_cost_value,
		sttrn_cost_rate,
		sttrn_cat_ref,
		sttrn_stock_docno,
		sttrn_location_docno,
		sttrn_source_doctype,
		sttrn_sman_docno,
		STTRN_HISTORY_TRACKING_BATCH_ID,
		STTRN_BATCH_DOCNO
	)
	SELECT	b.fycode,
			b.doctype,
			b.docno,
			b.stock_doctype,
			(b.srno * 2),
			b.docdate,
			s.stkmst_desc,
			NULL,
			NULL,
			@strLCCurrency,
			@intLCRate,
			b.qty,
			s.stkmst_unit_docno,
			b.cost_value / b.qty,
			b.cost_value,
			b.cost_value,
			b.cost_value / b.qty,
			NULL,
			b.stock_docno,
			b.to_loc,
			@strSourceDocType,
			NULL,
			@gUniqueKey,
			b.batch_docno
	FROM	@tblBal b
	INNER JOIN stock_master s WITH (NOLOCK) ON
				s.stkmst_docno = b.stock_docno

	-------------------------------------------------------------------------------------------
	-- 2. Fixed asset master: re-tag each machine from the FROM person to its line user (To person if no line user)
	-------------------------------------------------------------------------------------------
	UPDATE	f
	SET		FAMST_GRP3 = ISNULL(l.line_emp, d.to_emp)
	FROM	FA_MASTER f
	INNER JOIN @tblLines l ON
				CAST(f.FAMST_DOCNO AS NVARCHAR(100)) = l.machine_code
	INNER JOIN @tblDocs d ON
				d.docno = l.docno
	WHERE	CAST(f.FAMST_GRP3 AS NVARCHAR(100)) = d.from_emp
	  AND	ISNULL(f.FAMST_ACTIVE_STATUS, 0) = 0

	-------------------------------------------------------------------------------------------
	-- 3. Service call log: one call per machine, assigned to the line user's employee code
	-------------------------------------------------------------------------------------------
	DECLARE @tblSclSrc AS TABLE
	(
		srno			INT IDENTITY(1,1),
		fycode			NVARCHAR(6),
		docdate			DATETIME,
		scl_doctype		NVARCHAR(10),
		machine_code	NVARCHAR(100),
		line_emp		NVARCHAR(100),
		doc_ref			NVARCHAR(40),
		c_fycode		NVARCHAR(6),
		c_doctype		NVARCHAR(6),
		c_docno			NVARCHAR(20)
	)

	-- one row per machine line (5 lines = 5 calls); agreement details are added when the machine has a running agreement
	-- machine -> running agreement (FA_MASTER job code = agreement job); latest agreement wins
	INSERT INTO @tblSclSrc
	(
		fycode,
		docdate,
		scl_doctype,
		machine_code,
		line_emp,
		doc_ref,
		c_fycode,
		c_doctype,
		c_docno
	)
	SELECT	d.fycode,
			d.docdate,
			CASE	WHEN c.SRR_DOCTYPE IN ('CA11') THEN 'SCL11'
					WHEN c.SRR_DOCTYPE IN ('CA21') THEN 'SCL21'
					WHEN c.SRR_DOCTYPE IN ('CA31') THEN 'SCL31'
					WHEN c.SRR_DOCTYPE IN ('CA41') THEN 'SCL41'
					ELSE 'SCL21' END,
			l.machine_code,
			ISNULL(l.line_emp, d.to_emp),
			d.doctype + '-' + d.docno,
			c.SRR_FYCODE,
			c.SRR_DOCTYPE,
			c.SRR_DOCNO
	FROM	@tblLines l
	INNER JOIN @tblDocs d ON
				d.docno = l.docno
	LEFT OUTER JOIN FA_MASTER fa ON
				CAST(fa.FAMST_DOCNO AS NVARCHAR(100)) = l.machine_code
	OUTER APPLY (	SELECT TOP 1
							h.SRR_FYCODE,
							h.SRR_DOCTYPE,
							h.SRR_DOCNO
					FROM	SPACE_RENTAL_RATE_HEADER h
					WHERE	CAST(h.SRR_JOB_DOCNO AS NVARCHAR(100)) = CAST(fa.FAMST_GRP4 AS NVARCHAR(100))
					  AND	h.SRR_DOCTYPE IN ('CA11','CA21','CA31','CA41')
					ORDER BY h.SRR_DOCDATE DESC) c
	WHERE	NOT EXISTS (	SELECT	1
							FROM	SERVICE_CALL_LOG s
							WHERE	s.SCL_REF1 = d.doctype + '-' + d.docno
							  AND	s.SCL_REF2 = l.machine_code)

      Insert into  SERVICE_CALL_LOG
      (
            SCL_FYCODE,
            SCL_DOCTYPE,
            SCL_DOCNO,
            SCL_AC_DOCNO,
            SCL_SUBLEDGER_DOCNO,
            SCL_SUBLEDGER_DESC,
            SCL_CUSTOMER_NAME,

            SCL_DOCDATE,
            SCL_DIVN_DOCNO,
            SCL_DEPT_DOCNO,
            SCL_NARRATION,

            SCL_REF1,
            SCL_REF2,

            SCL_CREATED_BY,
            SCL_CREATED_TS,
            SCL_CURR_DOCNO,
            SCL_CURR_RATE,
            SCL_CR_DAYS,

            SCL_SMAN_DOCNO,

            SCL_CLIENT_LOCATION,

            SCL_PREVIOUS_DOCNO,
            SCL_PREVIOUS_DOCTYPE,
            SCL_PREVIOUS_FYCODE,

            SCL_BILL_CONTACT_DOCNO,
            SCL_BILL_CONTACT_NAME,

            SCL_TELEPHONE,
            SCL_FAX,
            SCL_MOBILE,
            SCL_EMAIL,
            SCL_ADDRESS,

            SCL_PRIORITY_DOCNO,
            SCL_SERVICE_TYPE,
            SCL_OTHER_REQ,

            SCL_SGRP1,
            SCL_ASSIGNED_DOCNO
      )

      select
            ISNULL(SRR_FYCODE, t.fycode),
            t.scl_doctype,
            CAST(ISNULL(LASTNO_LASTNO, 0) + ROW_NUMBER() OVER (PARTITION BY t.scl_doctype ORDER BY t.srno) AS NVARCHAR(20)),
            SRR_AC_DOCNO,
            SRR_SUBLEDGER_DOCNO,
            PARTYMST_DESC,
            PARTYMST_DESC,

            ISNULL(SRR_DOCDATE, t.docdate),

            SRR_DIVN_DOCNO,
            SRR_DEPT_DOCNO,
            t.machine_code,

            t.doc_ref,
            t.machine_code,

            ISNULL(SRR_CREATED_BY, @strLoginID),
            ISNULL(SRR_CREATED_TS, GETDATE()),
            ISNULL(SRR_CURR_DOCNO, @strLCCurrency),
            ISNULL(SRR_CURR_RATE, @intLCRate),
            NULL,

            SRR_SMAN_DOCNO,

            NULL,

            SRR_DOCNO,
            SRR_DOCTYPE,
            SRR_FYCODE,

            NULL,
            NULL,

            NULL,

            NULL,
            NULL,
            NULL,
            NULL,

            'NORMAL',
            'OTH',
              0,
             '117',
            t.line_emp
    from  @tblSclSrc t
    LEFT JOIN SPACE_RENTAL_RATE_HEADER ON
    			SRR_FYCODE = t.c_fycode AND
    			SRR_DOCTYPE = t.c_doctype AND
    			SRR_DOCNO = t.c_docno
    LEFT JOIN PARTY_MASTER ON
    			PARTYMST_DOCTYPE = SRR_AC_DOCNO AND
    			PARTYMST_DOCNO = SRR_SUBLEDGER_DOCNO
    LEFT JOIN LASTNO_MASTER ON
    			LASTNO_DOCTYPE = t.scl_doctype

	-- Move the document counter of each service call doc type forward
	UPDATE	LASTNO_MASTER
	SET		LASTNO_LASTNO = aa.LastNo
	FROM	(	SELECT	SCL_DOCTYPE,
						MAX(CAST(SCL_DOCNO AS INT)) AS LastNo
				FROM	SERVICE_CALL_LOG
				WHERE	ISNUMERIC(SCL_DOCNO) = 1
				  AND	SCL_DOCTYPE IN (SELECT DISTINCT scl_doctype FROM @tblSclSrc)
				GROUP BY SCL_DOCTYPE) aa
	WHERE	LASTNO_DOCTYPE = aa.SCL_DOCTYPE
END
