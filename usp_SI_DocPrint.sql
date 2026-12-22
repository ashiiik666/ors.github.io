USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Sales invoice print.
	Added: sal_branchclinic_docno (the selected branch / clinic code) with its department / branch, category and description,
	       and branchclinic_text = "<department / branch> - <category> - <description>" (blank parts are skipped).
*/
ALTER PROCEDURE [dbo].[usp_SI_DocPrint]
(
	@strFyCode			NVARCHAR( 6),
	@strDocType			NVARCHAR( 6),
	@strXmlDocDetails	NVARCHAR( MAX),
	@strLoginID			NVARCHAR(20)
)

AS
BEGIN
	DECLARE	@idoc					INT,
			@strDocNo				NVARCHAR(20),
			@intDigitalSignature	Varchar(1)

	EXEC sp_xml_preparedocument @idoc OUTPUT , @strXmlDocDetails

	DECLARE	@ReportFooter	VARCHAR(500),
			@ReportHeader	VARCHAR(500)

	SELECT	@ReportFooter = lrtext_text
	FROM	lettertext_master
	WHERE	lrtext_docno = 'RPTFTR' AND
			lrtext_doc_doctype = 'SAL'

	SELECT	@ReportHeader = lrtext_text
	FROM	lettertext_master
	WHERE	lrtext_docno = 'SALRPTHDR' AND
			lrtext_doc_doctype = 'SAL'

	SELECT	@intDigitalSignature = company_Desc
	FROM	company_parameter
	WHERE	company_code = 'DIGITALSIGNATURE'


	DECLARE @tmp_PossibleDocuments TABLE
	(
		tmp_fycode		NVARCHAR( 6),
		tmp_doctype		NVARCHAR( 6),
		tmp_docno		NVARCHAR( 20),
		tmp_caption		NVARCHAR(100),
		PRIMARY KEY (tmp_fycode,tmp_doctype,tmp_docno)
	)

	INSERT INTO @tmp_PossibleDocuments
	SELECT	@strFyCode,
			doctype,
			docno,
			caption
	FROM	dbo.fn_ParseXMLDocDetails(@strXmlDocDetails)


	-- NEW: latest 2 pictures for the machine serial (SALDET_COST_DOCNO) of each invoice
	DECLARE @tmp_SerialPictures TABLE
	(
		pic_fycode		NVARCHAR( 6),
		pic_doctype		NVARCHAR( 6),
		pic_docno		NVARCHAR(20),
		pic_rowno		INT,
		pic_count		INT,
		pic_serial		NVARCHAR(100),
		pic_caption		NVARCHAR(500),
		pic_image		VARBINARY(MAX)
	)

	INSERT INTO @tmp_SerialPictures
	SELECT	x.inv_fycode,
			x.inv_doctype,
			x.inv_docno,
			x.rowno,
			x.piccount,
			x.serial,
			ISNULL(NULLIF(x.att_file, ''), 'Picture')
				+ ' - ' + x.cch_doctype + ' ' + CAST(x.cch_docno AS NVARCHAR(20))
				+ ISNULL(', ' + CONVERT(NVARCHAR(10), x.created_ts, 103)
						+ ' ' + CONVERT(NVARCHAR(5), x.created_ts, 108), ''),
			CAST(N'' AS XML).value('xs:base64Binary(sql:column("x.b64"))', 'VARBINARY(MAX)')
	FROM
	(
		SELECT	s.saldet_fycode					AS inv_fycode,
				s.saldet_doctype				AS inv_doctype,
				s.saldet_docno					AS inv_docno,
				s.saldet_cost_docno				AS serial,
				cash.CASH_DOCTYPE				AS cch_doctype,
				cash.CASH_DOCNO					AS cch_docno,
				ded.DED_FILE_NAME				AS att_file,
				ded.DED_CREATED_TS				AS created_ts,
				CASE WHEN CHARINDEX('base64,', LEFT(blob.b64_raw, 100)) > 0
						THEN SUBSTRING(blob.b64_raw, CHARINDEX('base64,', blob.b64_raw) + 7, 2147483647)
						ELSE blob.b64_raw END	AS b64,
				ROW_NUMBER() OVER (PARTITION BY s.saldet_fycode, s.saldet_doctype, s.saldet_docno
									ORDER BY ded.DED_CREATED_TS DESC, cash.CASH_DOCDATE DESC, ded.DED_DOCSRNO DESC)
												AS rowno,
				COUNT(*) OVER (PARTITION BY s.saldet_fycode, s.saldet_doctype, s.saldet_docno)
												AS piccount
		FROM (
				SELECT DISTINCT saldet_fycode, saldet_doctype, saldet_docno, saldet_cost_docno
				FROM sales_details
				INNER JOIN @tmp_PossibleDocuments ON
						tmp_fycode = saldet_fycode		AND
						tmp_doctype = saldet_doctype	AND
						tmp_docno = saldet_docno
				WHERE ISNULL(saldet_cost_docno, '') <> ''
			) s
		INNER JOIN CASH_COLLECTION_HEADER cash ON
				cash.CASH_COST_DOCNO = s.saldet_cost_docno
		INNER JOIN DOC_ENGINE_DATA ded ON
				ded.DED_FYCODE = cash.CASH_FYCODE AND
				ded.DED_DOCTYPE = cash.CASH_DOCTYPE AND
				CAST(ded.DED_DOCNO AS NVARCHAR(20)) = CAST(cash.CASH_DOCNO AS NVARCHAR(20))
		CROSS APPLY
		(
			SELECT	LOWER(ISNULL(NULLIF(LTRIM(RTRIM(ded.DED_EXTENSION)), ''),
								REVERSE(LEFT(REVERSE(ISNULL(ded.DED_FILE_NAME, '')),
											CHARINDEX('.', REVERSE(ISNULL(ded.DED_FILE_NAME, '')) + '.') - 1)))) AS ext_raw,
					REPLACE(REPLACE(REPLACE(CAST(ded.DED_BLOB_DATA AS VARCHAR(MAX)),
											CHAR(13), ''), CHAR(10), ''), ' ', '')								AS b64_raw
		) blob
		WHERE REPLACE(blob.ext_raw, '.', '') IN ('png', 'jpg', 'jpeg', 'bmp', 'gif', 'tif', 'tiff')
		AND		ISNULL(blob.b64_raw, '') <> ''
	) x
	WHERE x.rowno <= 2

	SELECT	sal_fycode,
			sal_doctype,
			sal_docno,
			sal_docdate,
			saldet_docsrno,
			saldet_stock_docno,
			divn_docno,
			saldet_qty,
			saldet_rate,
			saldet_gross_amount,
			0-saldet_discount_amount	AS saldet_discount_amount,
			saldet_amount,
			saldet_cat_ref,
			sal_gross_amount,
			0-sal_discount_amount		AS sal_discount_amount,
			sal_other_amount,
			sal_sman_docno,
			sal_curr_docno,
			sal_curr_rate,
			sal_ud_label1,
			sal_ud_label2,
			sal_ud_label3,
			sal_ud_label4,
			sal_ud_label5,
			sal_ref2,
			sal_ref1,
			sal_ref,
			sal_cr_days,
			sal_narration,
			acmst.acmst_docno,
			acmst_desc_ar,
			acmst.acmst_address,
			acmst.acmst_heading,
			acmst.acmst_tel1,
			acmst.acmst_fax,
			sal_ac_docno,
			sal_subledger_docno,
			sal_bid_due_date,
			sal_refdate,
			sal_refno,
			sal_delivery_date,
			sal_ship_address,
			sal_ship_tel1,
			sal_ship_tel2,
			sal_ship_fax,
			sal_bill_address,
			sal_bill_tel1,
			sal_bill_tel2,
			sal_bill_fax,
			saldet_extended_desc,
			sm.sman_desc,
			sal_ud_letter_text,
			saldet_before_docno,
			saldet_before_doctype,
			saldet_group_headeing1,
			saldet_group_headeing2,
			saldet_option,
			saldet_customer_refno,
			saldet_customer_refdesc,
			saldet_remarks,
			curr_decimal,
			stkmst_ar_desc,
			stkmst_desc										AS stockdesc,
			saldet_unit_docno,
			sal_net_amount									AS sal_net_amount,
			lm.loc_desc										AS saldet_location_docno,
			isnull(sal_bill_contact_name,sal_contact_name)	AS sal_contact_name,
			LTRIM( sal_paymode_desc)						AS sal_paytrm_desc,
			LTRIM( sal_inco_terms_desc)						AS shipmentterms,
			shpmm_desc										AS shipmentmode,
			LTRIM( sal_deltrm_desc)							AS deliveryterms,
			LTRIM( sal_cr_days)  + ' Days'					AS validitydays,
			aa.adamtdet_desc								AS adamtmst_desc1,
			aa.adamtdet_narration							AS adamtdet_narration1,
			aa.adamtdet_amount								AS adamtdet_amount1,
			ISNULL(aa.adamtdet_fcamount,0)					AS adamtdet_fcamount1,
			bb.adamtdet_desc								AS adamtmst_desc2,
			bb.adamtdet_narration							AS adamtdet_narration2,
			bb.adamtdet_amount								AS adamtdet_amount2,
			ISNULL( bb.adamtdet_fcamount,0)					AS adamtdet_fcamount2,
			cc.adamtdet_desc								AS adamtmst_desc3,
			cc.adamtdet_narration							AS adamtdet_narration3,
			cc.adamtdet_amount								AS adamtdet_amount3,
			ISNULL( cc.adamtdet_fcamount,0)					AS adamtdet_fcamount3,
			dd.adamtdet_desc								AS adamtmst_desc4,
			dd.adamtdet_narration							AS adamtdet_narration4,
			dd.adamtdet_amount								AS adamtdet_amount4,
			ISNULL(dd.adamtdet_fcamount,0)					AS adamtdet_fcamount4,
			ISNULL( @intDigitalSignature, '0')				AS digitalsignature,
			unit_master.unit_decimal						AS unit_decimal,
			dm_ref1_number_caption							AS ref1caption,
			dm_ref1_date_caption							AS ref1datecaption,
			dm_ref2_number_caption							AS ref2caption,
			dm_ref2_date_caption							AS ref2datecaption,
			sal_vat_amount									AS addtionaltxtfield1,
			SPACE(300)										AS addtionaltxtfield2,
			SPACE(300)										AS addtionaltxtfield3,
			SPACE(300)										AS addtionaltxtfield4,
			SPACE(300)										AS addtionaltxtfield5,
			0.000											AS addtionalnumfield1,
			0.000											AS addtionalnumfield2,
			0.000											AS addtionalnumfield3,
			0.000											AS addtionalnumfield4,
			0.000											AS addtionalnumfield5,
			GETDATE()										AS addtionaldtfield1,
			GETDATE()										AS addtionaldtfield2,
			GETDATE()										AS addtionaldtfield3,
			GETDATE()										AS addtionaldtfield4,
			GETDATE()										AS addtionaldtfield5,
			ISNULL(kk.ptd_desc,'')							AS multipayterms,
			ISNULL(mm.trmdtl_desc,'')						AS multitermscondition,
			ISNULL(ll.sddet_desc,'')						AS exportqueries,
			lrtext_text_rtf									AS bankdetails,
			DATEADD(dd,sal_cr_days,sal_docdate)				AS sal_due_date,
			saldet_vat_percentage							AS saldet_tax_percentage,
			saldet_vat_amount								AS saldet_tax_amount,
			SPACE(300)										AS sal_tax_caption,
			SPACE(300)										AS sal_tax_narration,
			0.000											AS sal_tax_amount,
			0.000											AS sal_tax_fcamount,
			acmst_desc_ar									AS partyarabicdesc,
			SPACE(300)										AS salesmanarabicdesc,
			receivedamount									AS pos_receivedamount,
			sal_line_item_discount							AS pos_line_item_discamount,
			sal_return_amount								AS pos_balanceamt,
			createdby.[user_name]							AS createdbyusername,
			createdby.user_designation						AS createdbydesignation,
			createdby.user_short_name						AS createdbyshortname,
			postedby.[user_name]							AS postedbyusername,
			postedby.user_designation						AS postedbydesignation,
			postedby.user_short_name						AS postedbyshortname,
			CASE WHEN dm_source_doctype <> '' THEN CAST('Customer Details' AS NVARCHAR(100))
				END											AS leftpanelcaption,
			CASE WHEN dm_source_doctype <> '' THEN CAST('Document Details' AS NVARCHAR(100))
				END											AS rightpanelcaption,
			SALDET_STOCK_DOCNO								AS MultipleGroup,
			'REFERENCE_COL'									AS MultipleGroupColumn,
			1,
			SAL_VAT_AMOUNT,

			PAYTRM_DESC,
			SAL_SHIP_TO_ADDRESS,

			-- Invoiced To (same data as usp_PartyBillingAddressPanelSubReport)
			ISNULL(pm.partymst_salutation + ' ', '') + LTRIM(pm.partymst_desc) AS invto_name,
			pm.partymst_business_street						AS invto_street,
			UPPER(
					ISNULL(NULLIF(pm.partymst_business_city, '') + ' ', '')  +
					ISNULL(NULLIF(pm.partymst_business_state, '') + ', ', '') +
					ISNULL(NULLIF(pm.partymst_business_zipcode, '') + ', ', '') +
					ISNULL(pm.partymst_business_country + ' ', '')
				)											AS invto_city_line,
			pm.partymst_tel1								AS invto_tel1,
			pm.partymst_tel2								AS invto_tel2,
			pm.partymst_fax									AS invto_fax,
			pm.partymst_mobile								AS invto_mobile,
			pm.partymst_email_id1							AS invto_email,
			pm.partymst_vat_trn								AS invto_trn,

			-- NEW: latest 2 pictures for the machine serial number
			ISNULL(pic1.pic_count, 0)						AS pic_count,
			pic1.pic_image									AS pic1_image,
			pic1.pic_caption								AS pic1_caption,
			pic1.pic_serial									AS pic1_serial,
			pic2.pic_image									AS pic2_image,
			pic2.pic_caption								AS pic2_caption,
			pic2.pic_serial									AS pic2_serial,
			CASE WHEN pic1.pic_serial IS NULL THEN NULL
				WHEN pic2.pic_serial IS NULL OR pic2.pic_serial = pic1.pic_serial
						THEN 'Machine Pictures - Serial No. ' + pic1.pic_serial
				ELSE 'Machine Pictures - Serial No. ' + pic1.pic_serial + ', ' + pic2.pic_serial
			END												AS pic_title,

			-- NEW: selected branch / clinic with its department / branch, category and description
			sales_header.sal_branchclinic_docno				AS sal_branchclinic_docno,
			brd.common_desc									AS branchclinic_dept,
			brk.common_desc									AS branchclinic_category,
			brc.common_desc									AS branchclinic_desc,
			STUFF(	ISNULL(' - ' + NULLIF(brd.common_desc, ''), '') +
					ISNULL(' - ' + NULLIF(brk.common_desc, ''), '') +
					ISNULL(' - ' + NULLIF(brc.common_desc, ''), ''), 1, 3, '')
															AS branchclinic_text


	FROM sales_details
	INNER JOIN @tmp_PossibleDocuments ON
			tmp_fycode = saldet_fycode		AND
			tmp_doctype = saldet_doctype	AND
			tmp_docno = saldet_docno
	INNER JOIN document_master ON
			dm_docno = saldet_doctype
	INNER JOIN sales_header ON
			saldet_fycode = sal_fycode	AND
			saldet_doctype = sal_doctype	AND
			saldet_docno = sal_docno
	INNER JOIN currency_master ON
			curr_docno = sal_curr_docno
	INNER JOIN vw_accountmaster_report acmst ON
			acmst_docno = sal_ac_docno and
			acmst_subledger_docno = isnull( sal_subledger_docno,sal_ac_docno)
	LEFT JOIN party_master pm ON
			pm.partymst_doctype = sal_ac_docno AND
			pm.partymst_docno = ISNULL(sal_subledger_docno, sal_ac_docno)
	INNER JOIN stock_master ON
			stkmst_docno = saldet_stock_docno
	LEFT JOIN PAYMENTTERM_MASTER ON
			SAL_PAYTRM_DOCNO = PAYTRM_DOCNO
	LEFT OUTER JOIN sttype_master ON
			sttype_docno = stkmst_sttype
	LEFT OUTER JOIN stk_grp1 ON
			stkmst_grp1 = stk_grp1_docno
	LEFT JOIN stk_grp2 ON
			stkmst_grp2 = stk_grp2_docno
	LEFT JOIN stk_grp3 ON
			stkmst_grp3 = stk_grp3_docno
	LEFT JOIN stk_grp4 ON
			stkmst_grp4 = stk_grp4_docno
	LEFT JOIN stk_grp5 ON
			stkmst_grp5 = stk_grp5_docno
	LEFT OUTER JOIN unit_master ON
			unit_docno = saldet_unit_docno
	LEFT OUTER JOIN salesman_master sm ON
			sm.sman_docno = sal_sman_docno
	LEFT OUTER JOIN location_master lm ON
			lm.loc_docno = sal_location_docno
	LEFT OUTER JOIN shipment_mode_master ON
			sal_shpmode_docno = shpmm_docno
	LEFT OUTER JOIN addlamt_details aa ON
			aa.adamtdet_fycode = saldet_fycode		AND
			aa.adamtdet_doctype = saldet_doctype	AND
			aa.adamtdet_docno = saldet_docno		AND
			aa.adamtdet_docsrno = 1
	LEFT OUTER JOIN addlamt_details bb ON
			bb.adamtdet_fycode = saldet_fycode		AND
			bb.adamtdet_doctype = saldet_doctype	AND
			bb.adamtdet_docno = saldet_docno		AND
			bb.adamtdet_docsrno = 2
	LEFT OUTER JOIN addlamt_details cc ON
			cc.adamtdet_fycode = saldet_fycode		AND
			cc.adamtdet_doctype = saldet_doctype	AND
			cc.adamtdet_docno = saldet_docno		AND
			cc.adamtdet_docsrno = 3
	LEFT OUTER JOIN addlamt_details dd ON
			dd.adamtdet_fycode = saldet_fycode		AND
			dd.adamtdet_doctype = saldet_doctype	AND
			dd.adamtdet_docno = saldet_docno		AND
			dd.adamtdet_docsrno = 4
	INNER JOIN user_master createdby ON
			createdby.user_loginid = sal_created_by
	LEFT JOIN user_master postedby ON
			postedby.user_loginid = sal_posted_by
	LEFT OUTER JOIN division_master ON
			divn_docno = sal_divn_docno
	LEFT OUTER JOIN lettertext_master ON
			sal_curr_docno = lrtext_docno
	CROSS APPLY (SELECT ptd_desc
				FROM
				( SELECT ltrim(ptd_desc) + ' '  + CHAR(10) ptd_desc
				FROM paymentterm_details
				WHERE	ptd_doctype = sal_doctype AND
						ptd_docno = sal_docno
				UNION ALL
				SELECT ltrim(sptd_desc) + ' '  + CHAR(10)
				FROM sales_paymentterm_details
				WHERE	sptd_doctype = sal_doctype AND
						sptd_docno = sal_docno
				) paymentterm_details
				FOR XML PATH('')) KK(ptd_desc)
	CROSS APPLY (SELECT LTRIM( trmdtl_desc) + ' '  + CHAR(10)
				FROM terms_condition_details
				WHERE	trmdtl_doctype = sal_doctype AND
						trmdtl_docno = sal_docno
				FOR XML PATH('')) mm(trmdtl_desc)
	CROSS APPLY (SELECT LTRIM( sddet_desc) + ' '  + CHAR(10)
				FROM shipping_documents_details
				WHERE	sddet_doctype = sal_doctype AND
						sddet_docno = sal_docno AND
						sddet_required = 1
				FOR XML PATH('')) ll(sddet_desc)
	OUTER APPLY (
					SELECT SUM(rd_amount) AS receivedamount
					FROM receipt_details
					WHERE	rd_fycode = sal_fycode AND
							rd_doctype = sal_doctype AND
							rd_docno = sal_docno AND
							ISNULL(rd_amount,0) > 0
				) pos_receivedamount
	LEFT JOIN @tmp_SerialPictures pic1 ON          -- NEW: pictures
			pic1.pic_fycode = sal_fycode	AND
			pic1.pic_doctype = sal_doctype	AND
			pic1.pic_docno = sal_docno		AND
			pic1.pic_rowno = 1
	LEFT JOIN @tmp_SerialPictures pic2 ON
			pic2.pic_fycode = sal_fycode	AND
			pic2.pic_doctype = sal_doctype	AND
			pic2.pic_docno = sal_docno		AND
			pic2.pic_rowno = 2
	LEFT JOIN common_master brc ON
			brc.common_doctype = 'BRDS' AND
			brc.common_docno = sales_header.sal_branchclinic_docno
	LEFT JOIN common_master brd ON
			brd.common_doctype = 'SIDEP' AND
			brd.common_docno = brc.common_branch_dept_docno
	LEFT JOIN common_master brk ON
			brk.common_doctype = 'SIBRA' AND
			brk.common_docno = brc.common_category_docno
	ORDER BY saldet_fycode,saldet_doctype,saldet_docno,saldet_docsrno ASC


END
GO
