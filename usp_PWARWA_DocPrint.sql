USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Payment / receipt voucher print.
	Added: rp_ref_no (the "Ref. No#" typed under Payment / Remittance Details). rp_refno is the separate "BPV Ref#" field.

	usp_PWARWA_DocPrint
	@strFyCode		= 'CFY',
	@strDocType		= 'PV21',
	@strXmlDocDetails	= '<FACTS><PARAMETERS><COLUMN1>PV21</COLUMN1><COLUMN2>5613</COLUMN2><COLUMN3>Default</COLUMN3></PARAMETERS></FACTS>',
	@strLoginID		= 'FACTS'
*/
ALTER PROCEDURE [dbo].[usp_PWARWA_DocPrint]
(
	@strFyCode			NVARCHAR(6),
	@strDocType			NVARCHAR(6),
	@strXmlDocDetails	NVARCHAR(MAX),
	@strLoginID			NVARCHAR(20)
)
AS

	DECLARE @tmp_possibledocuments TABLE
	(
		tmp_fycode			NVARCHAR( 6),
		tmp_doctype			NVARCHAR( 6),
		tmp_docno			NVARCHAR( 20),
		tmp_docparameter	NVARCHAR(100),
		PRIMARY KEY (tmp_fycode,tmp_doctype,tmp_docno)
	)

	INSERT INTO @tmp_possibledocuments
	SELECT	@strFyCode,
			doctype,
			docno,
			caption
	FROM	dbo.fn_parsexmldocdetails(@strXmlDocDetails)


	SELECT	rp_fycode,
			rp_doctype,
			rp_docno,
			rp_docdate,
			rp_cheque_no,
			rp_cheque_date,
			rp_cheque_bank,
			rp_narration,
			rp_ac_docno,
			rp_subledger_docno,
			rp_curr_docno,
			rp_curr_docno2,
			rp_fcamount,
			rp_amount,
			rp_adv_fcamount,
			rp_adv_amount,
			rp_deposit_bank,
			rp_divn_docno,
			rp_dept_docno,
			rp_refno,
			rp_ref_no,
			rp_job_docno,
			rp_cost_docno,
			rp_refdate,
			rp_mode,
			rp_paid_to,
			rp_cheque_to,
			rp_ac_docno2,
			rp_subledger_docno2,
			rp_total_amount,
			rp_total_fcamount,
			rp_fcamount2,
			rp_amount2,
			rp_bank_charge_fcamount,
			rp_bank_charge_amount,
			rpdet_docsrno,
			depositbank.acmst_desc												AS depositbank,
			chequebank.ib_desc													AS chequebank,
			rpdet_amount * rpdet_drcr_sign										AS rpdet_amount,
			(ISNULL( rpdet_fcamount,0) * rpdet_drcr_sign) + ISNULL( allocatedfcamount,0) AS advancefcamount,
			allocatedfcamount													AS allocatedfcamount,
			rpdet_fcamount														AS rpdet_fcamount,
			rpdet_valdate,
			rpdet_narration,
			rpdet_curr_docno,
			rpdet_curr_rate,
			rpdet_ac_docno,
			rpdet_subledger_docno,
			rpdet_cheque_no,
			rpdet_cheque_date,
			rpdet_cheque_bank,
			rpdet_deposit_bank,
			rpdet_drcr_sign,
			rpdet_divn_docno,
			rpdet_dept_docno,
			rpdet_job_docno,
			rpdet_cost_docno,
			rpdet_ac_docno_header,
			rpdet_subledger_docno_header,
			rpdet_sman_docno,
			rpdet_adv_fcamount,
			rpdet_adv_amount,
			rpdet_analysis_code_docno,
			curr_decimal,
			curr_unit,
			leftparty.acmst_address,
			leftparty.acmst_tel1,
			leftparty.acmst_fax,
			acmdet.acmst_desc													AS rpdet_acmst_desc,
			createdby.[user_name]												AS createdbyusername,
			createdby.user_designation											AS createdbydesignation,
			createdby.user_short_name											AS createdbyshortname,
			postedby.[user_name]												AS postedbyusername,
			postedby.user_designation											AS postedbydesignation,
			postedby.user_short_name											AS postedbyshortname,
			CASE WHEN ISNULL( allocatedfcamount,0) <> 0 THEN 'SHOW'
				ELSE 'SHOW'
			END																	AS allocationreport,
			dm_source_doctype,
			CASE WHEN dm_source_doctype = 'RWA' THEN CAST('Received with thanks from' AS NVARCHAR(100))
				WHEN dm_source_doctype = 'PWA' THEN CAST('Paid To' AS NVARCHAR(100))
			END																	AS leftpanelcaption,
			CASE WHEN dm_source_doctype = 'RWA' THEN CAST('Remittance details' AS NVARCHAR(100))
				WHEN dm_source_doctype = 'PWA' THEN CAST('Payment details' AS NVARCHAR(100))
			END																	AS rightpanelcaption
	FROM	rp_details
	INNER JOIN @tmp_possibledocuments ON
				tmp_fycode = rpdet_fycode AND
				tmp_doctype = rpdet_doctype AND
				tmp_docno = rpdet_docno
	INNER JOIN rp_header ON
				rp_fycode = rpdet_fycode AND
				rp_doctype = rpdet_doctype AND
				rp_docno = rpdet_docno AND
				rpdet_auto_entry NOT IN (1,10,20,100) AND
				rpdet_docsrno NOT IN (0) AND
				rpdet_amount <> 0
	INNER JOIN document_master ON
				dm_docno = rp_doctype
	LEFT OUTER JOIN
				(
					SELECT	rpadet_fycode,
							rpadet_doctype,
							rpadet_docno,
							actrn_curr_docno,
							actrn_ac_docno,
							ISNULL( actrn_subledger_docno, actrn_ac_docno)	AS actrn_subledger_docno,
							SUM( rpadet_fcamount * SIGN(actrn_amount))		AS allocatedfcamount,
							SUM( rpadet_discount_fcamount)					AS discountfcamount
					FROM	rpa_details
					INNER JOIN account_transaction ON
								actrn_fycode = rpadet_before_fycode AND
								actrn_doctype = rpadet_before_doctype AND
								actrn_docno = rpadet_before_docno AND
								actrn_docsrno = rpadet_before_docsrno
					GROUP BY rpadet_fycode,
							rpadet_doctype,
							rpadet_docno,
							actrn_curr_docno,
							actrn_ac_docno,
							ISNULL( actrn_subledger_docno, actrn_ac_docno)
				) bb ON
				rpadet_fycode = rpdet_fycode AND
				rpadet_doctype = rpdet_doctype AND
				rpadet_docno = rpdet_docno AND
				actrn_curr_docno = rpdet_curr_docno AND
				actrn_ac_docno = rpdet_ac_docno AND
				actrn_subledger_docno = ISNULL( rpdet_subLedger_docno, rpdet_ac_docno)
	INNER JOIN currency_master ON
				curr_docno = rp_curr_docno
	INNER JOIN user_master createdby ON
				createdby.user_loginid = rp_created_by
	LEFT OUTER JOIN user_master postedby ON
				postedby.user_loginid = rp_posted_by
	INNER JOIN vw_accountmaster_report leftparty ON
				leftparty.acmst_docno = rp_ac_docno AND
				leftparty.acmst_subledger_docno = ISNULL( rp_subledger_docno, rp_ac_docno)
	INNER JOIN vw_accountmaster_report rightparty ON
				rightparty.acmst_docno = rp_ac_docno2 AND
				rightparty.acmst_subledger_docno = ISNULL( rp_subledger_docno2, rp_ac_docno2)
	LEFT OUTER JOIN vw_accountmaster_report acmdet ON
				acmdet.acmst_docno = rpdet_ac_docno AND
				acmdet.acmst_subledger_docno = ISNULL( rpdet_subledger_docno, rpdet_ac_docno)
	LEFT OUTER JOIN account_master DepositBank ON
				depositbank.acmst_docno = rp_deposit_bank
	LEFT OUTER JOIN issue_bank chequebank ON
				chequebank.ib_docno = rp_cheque_bank
	ORDER BY rpdet_fycode, rpdet_docno, rpdet_docsrno
GO
