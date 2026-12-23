USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Contract print for the space / machine rental agreement (SPACE_RENTAL_RATE_HEADER and SPACE_RENTAL_RATE_DETAILS).
	One row per detail line, with the header values repeated on every row.
	A header without detail lines still returns one row (the line columns are blank).
	Used by the report files  SRRContractSnacksPrint.repx  and  SRRContractFOLPrint.repx.

	usp_SRR_ContractPrint
	@strFyCode			= 'CFY',
	@strDocType			= 'CA21',
	@strXmlDocDetails	= '<FACTS><PARAMETERS><COLUMN1>CA21</COLUMN1><COLUMN2>1001</COLUMN2><COLUMN3>Default</COLUMN3></PARAMETERS></FACTS>',
	@strLoginID			= 'FACTS'
*/
CREATE OR ALTER PROCEDURE [dbo].[usp_SRR_ContractPrint]
(
	@strFyCode			NVARCHAR(6),
	@strDocType			NVARCHAR(6),
	@strXmlDocDetails	NVARCHAR(MAX),
	@strLoginID			NVARCHAR(20)
)
AS
BEGIN
	DECLARE @tmp_PossibleDocuments TABLE
	(
		tmp_fycode		NVARCHAR(6),
		tmp_doctype		NVARCHAR(6),
		tmp_docno		NVARCHAR(20),
		tmp_caption		NVARCHAR(100),
		PRIMARY KEY (tmp_fycode, tmp_doctype, tmp_docno)
	)

	INSERT INTO @tmp_PossibleDocuments
	SELECT	@strFyCode,
			doctype,
			docno,
			caption
	FROM	dbo.fn_ParseXMLDocDetails(@strXmlDocDetails)

	SELECT	srr_fycode,
			srr_doctype,
			srr_docno,
			srr_docdate,

			-- contract reference, e.g. MVM/1001/2026 (change this one expression to use another format)
			'MVM/' + CAST(srr_docno AS NVARCHAR(20)) + '/' + CAST(YEAR(srr_docdate) AS NVARCHAR(4))
																			AS contract_ref,

			ISNULL(NULLIF(LTRIM(RTRIM(pm.partymst_desc)), ''), srr_desc)	AS customer_name,

			-- location = ship address, joined without blank parts
			STUFF(	ISNULL(', ' + NULLIF(LTRIM(RTRIM(srr_ship_address)), ''), '') +
					ISNULL(', ' + NULLIF(LTRIM(RTRIM(srr_ship_street)), ''), '') +
					ISNULL(', ' + NULLIF(LTRIM(RTRIM(srr_ship_city)), ''), '') +
					ISNULL(', ' + NULLIF(LTRIM(RTRIM(srr_ship_state)), ''), '') +
					ISNULL(', ' + NULLIF(LTRIM(RTRIM(srr_ship_country)), ''), ''), 1, 2, '')
																			AS location_details,

			NULLIF(LTRIM(RTRIM(srr_contact_name)), '')						AS contact_name,
			ISNULL(NULLIF(LTRIM(RTRIM(pm.partymst_mobile)), ''), NULLIF(LTRIM(RTRIM(pm.partymst_tel1)), ''))
																			AS contact_phone,

			srr_agreement_type_docno										AS agreement_type,
			srr_agreement_start_date										AS agreement_start_date,
			srr_agreement_end_date											AS agreement_end_date,

			-- payment terms text: payment term master first, then the billing type
			CASE
				WHEN NULLIF(LTRIM(RTRIM(ISNULL(paytrm_desc, ''))), '') IS NOT NULL THEN LTRIM(RTRIM(paytrm_desc))
				WHEN srr_billingtype_docno = '30INVOICE' THEN '30 days from date of invoice.'
				WHEN srr_billingtype_docno = 'COD' THEN 'Cash on delivery.'
				ELSE NULLIF(LTRIM(RTRIM(srr_paytrm_desc)), '')
			END																AS payment_terms_text,

			-- commission % on sales (10 when it is not entered on the agreement)
			CASE WHEN ISNULL(srr_snack_revenue_per, 0) > 0 THEN srr_snack_revenue_per ELSE 10 END
																			AS commission_percent,

			ISNULL(mc.machine_count, 0)										AS machine_count,
			mc.machine_desc													AS machine_desc,

			srrdet_docsrno,
			srrdet_stock_doctype,
			srrdet_stock_docno,
			srrdet_stock_desc,
			srrdet_unit_docno,
			srrdet_qty,
			srrdet_rate,
			srrdet_amount,

			-- 1 for the raw material lines (everything that is not a machine), shown in the price list
			CASE WHEN srrdet_docsrno IS NOT NULL AND ISNULL(srrdet_stock_doctype, '') <> 'MM' THEN 1 ELSE 0 END
																			AS is_material_line
	FROM	space_rental_rate_header
	INNER JOIN @tmp_PossibleDocuments ON
				tmp_fycode = srr_fycode AND
				tmp_doctype = srr_doctype AND
				tmp_docno = srr_docno
	LEFT JOIN space_rental_rate_details ON
				srrdet_fycode = srr_fycode AND
				srrdet_doctype = srr_doctype AND
				srrdet_docno = srr_docno
	LEFT JOIN party_master pm ON
				pm.partymst_doctype = srr_ac_docno AND
				pm.partymst_docno = ISNULL(srr_subledger_docno, srr_ac_docno)
	LEFT JOIN paymentterm_master ON
				paytrm_docno = srr_paytrm_docno
	OUTER APPLY
				(
					SELECT	CAST(SUM(d.srrdet_qty) AS INT)	AS machine_count,
							STUFF(	(	SELECT	', ' + LTRIM(RTRIM(x.srrdet_stock_desc))
										FROM	space_rental_rate_details x
										WHERE	x.srrdet_fycode = srr_fycode AND
												x.srrdet_doctype = srr_doctype AND
												x.srrdet_docno = srr_docno AND
												x.srrdet_stock_doctype = 'MM'
										ORDER BY x.srrdet_docsrno
										FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, '')
															AS machine_desc
					FROM	space_rental_rate_details d
					WHERE	d.srrdet_fycode = srr_fycode AND
							d.srrdet_doctype = srr_doctype AND
							d.srrdet_docno = srr_docno AND
							d.srrdet_stock_doctype = 'MM'
				) mc
	ORDER BY srr_fycode, srr_doctype, srr_docno, srrdet_docsrno
END
GO
