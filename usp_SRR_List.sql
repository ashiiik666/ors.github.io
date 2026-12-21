USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/*
	EXEC	usp_SRR_List
			@strFyCode			=	N'CFY',
			@strDocType			=	N'CA21',
			@strLoginId			=	N'ashwin.facts',
			@nMaxRows			=	100000,
			@strModuleName		=	N'usp_SRR_List',
			@strLayoutKey		=	N'',
			@strReserved		=	N'All',
			@nReserved			=	0,
			@strFilterCondition	=	N'2 = 2 and 1=1',
			@strFmDate			=	N'2001-01-01',
			@strToDate			=	N'2026-12-22'
*/

ALTER   PROCEDURE [dbo].[usp_SRR_List]
(
	@strFyCode				NVARCHAR(6),
	@strDocType				NVARCHAR(6),
	@strLoginId				NVARCHAR(20),
	@nMaxRows				INT,
	@strModuleName			NVARCHAR(200),
	@strLayoutKey			NVARCHAR(50),
	@strReserved			NVARCHAR(100),
	@nReserved				NUMERIC(12,3),
	@strFilterCondition		NVARCHAR(500) = NULL,
	@strFmDate				NVARCHAR(30)  = NULL,
	@strToDate				NVARCHAR(30)  = NULL
)
AS
BEGIN

	DECLARE	@strSQLString		NVARCHAR(MAX),
			@strRowCount		NVARCHAR(20),
			@strStaffID			NVARCHAR(20)

	SELECT @strStaffID = USER_DEFAULT_SMAN_DOCNO
	FROM USER_MASTER
	WHERE USER_LOGINID = @strLoginId

	SET		@strRowCount		=	LTRIM(@nMaxRows)
	SET		@strFilterCondition =	NULLIF(ISNULL(@strFilterCondition,''),'')
	SET		@strFilterCondition =	ISNULL(@strFilterCondition,' 1 = 1')
	SET		@strFilterCondition =	' AND '+ @strFilterCondition


	SET		@strSQLString = '
			SELECT	TOP('+@strRowCount+')
					0 as SELECTION,
					srr_docno,
					srr_doctype,
					srr_fycode,
					srr_docdate,
					srr_ac_docno,
					srr_subledger_docno,
					srr_ac_docno + isnull(''-'' + srr_subledger_docno, '''')	AS	PartyCode,
					acmst_desc													AS	PartyName,
					srr_contact_name,
					doc_status_desc,
					srr_dept_docno,
					srr_divn_docno,
					srr_paytrm_docno,
					srr_agreement_start_date,
					srr_agreement_end_date,
					srr_agreement_type_docno,
					srr_ref1_no,
					srr_ref1_date,
					srr_ref2_no,
					srr_ref2_date,
					srr_settlement_docno,
					srr_duration_docno,
					srr_billingtype_docno,
					srr_sman_docno,
					sman_desc				AS	salesman,
					srr_scheme_docno,
					srr_inshop_location,
					srr_product_display,
					srr_display_offer,
					srr_paytrm_desc,
					srr_remarks,
					srr_created_by,
					srr_created_ts,
					srr_posted_by,
					srr_posted_ts,
					srr_document_status_date,
					srr_document_status_remarks,
					srr_last_followup_text,
					srr_next_followup_ts,
					srr_last_followup_done_ts,
					srr_followup_count,
					srr_attachment_count,
					srr_attachment_ts,
					srr_cease_date,
					srr_curr_docno,
					srr_curr_rate,
					srr_storage_item,
					srr_desc,
					srio_delivery_date	,
					datediff(dd,getdate(),srr_agreement_end_date) as DaysToExpire,
					attachmentcount,
					MACHINECOUNT,
					SRR_COFFE_REVENUE_PER  as coffeeper,
					SRR_SNACK_REVENUE_PER as snackper,
					SRR_UD_LABEL3,
					case when sldoctype is null then  ''NO TRANSACTION'' ELSE ''TRANSACTION'' END AS MOVEMENT,
					SRR_JOB_DOCNO,
					ACMST_GRP4,
					CC.revenue- isnull(Ret,0)   AS REVENUE,
					(CC.revenue- isnull(Ret,0)) /CASE WHEN (DATEDIFF(MM,CASE WHEN JOBSTARTDATE >''2022-01-01'' THEN  JOBSTARTDATE ELSE ''2022-01-01'' END,
					               CASE WHEN ENDDATE < GETDATE() THEN ENDDATE ELSE GETDATE() END)) =0
								   THEN 1 ELSE (DATEDIFF(MM,CASE WHEN JOBSTARTDATE >''2022-01-01'' THEN  JOBSTARTDATE ELSE ''2022-01-01'' END,
					               CASE WHEN ENDDATE < GETDATE() THEN ENDDATE ELSE GETDATE() END)) END AS MONTHLYAVG,
                   (CC.revenue- isnull(Ret,0))/(CASE WHEN (DATEDIFF(MM,CASE WHEN JOBSTARTDATE >''2022-01-01'' THEN  JOBSTARTDATE ELSE ''2022-01-01'' END,
					               CASE WHEN ENDDATE < GETDATE() THEN ENDDATE ELSE GETDATE() END)) =0
								   THEN 1 ELSE (DATEDIFF(MM,CASE WHEN JOBSTARTDATE >''2022-01-01'' THEN  JOBSTARTDATE ELSE ''2022-01-01'' END,
					               CASE WHEN ENDDATE < GETDATE() THEN ENDDATE ELSE GETDATE() END)) END)/ CASE WHEN ISNULL(MACHINECOUNT,0)= 0 THEN 1
								   ELSE MACHINECOUNT  END AS MONTHLYMACAVG  ,
				CASE WHEN ALTlastinvoiceddt> CC.lastinvoiceddt THEN ALTlastinvoiceddt ELSE CC.lastinvoiceddt END lastinvoiceddt ,MINMONTHLYCONSUM,JOBSTARTDATE,
				ROW_NUMBER() OVER(PARTITION BY srr_job_docno ORDER BY SRR_DOCDATE DESC) LIFOSRNO,
				srr_document_ack_receivedby,ACC_GRP5_DESC,ROW_NUMBER() OVER(PARTITION BY srr_job_docno ORDER BY SRR_DOCDATE ASC) FIFOSRNO,actrnamount,actrnamount/6. as [6mnt],STRATYPE_DESC
			FROM	space_rental_rate_header
			LEFT JOIN dbo.salesman_master ON
					sman_docno						=	srr_sman_docno
			LEFT JOIN vw_accountmaster_report customer	ON
					customer.acmst_docno			=	srr_ac_docno AND
					customer.acmst_subledger_docno	=	ISNULL(srr_subledger_docno, srr_ac_docno)
			LEFT JOIN document_status_master ON
					doc_status_docno				=	srr_document_status_docno
			LEFT JOIN ACC_GRP5  ON
					ACC_GRP5_DOCNO  = customer.ACMST_GRP5
			LEFT JOIN ( SELECT  COUNT(*) as attachmentcount,
								DED_FYCODE,
								DED_DOCTYPE,
								DED_DOCNO
			           FROM DOC_ENGINE_DATA
					   GROUP BY DED_FYCODE,DED_DOCTYPE,DED_DOCNO
                       ) aa  on  DED_FYCODE  = srr_fycode  and
								 DED_DOCTYPE = srr_doctype and
								 DED_DOCNO   = srr_docno'
	SET @strSQLString = @strSQLString+'
			LEFT JOIN  ( SELECT COUNT(*) AS MACHINECOUNT,
				           FAMST_GRP4
                   FROM FA_MASTER
				   WHERE FAMST_GRP4 IS NOT NULL          and
				         ISNULL(NULLIF(FAMST_DET_NO1 ,''''),'''')<>''''
				   GROUP BY FAMST_GRP4
                ) bb ON srr_job_docno = FAMST_GRP4
			LEFT JOIN  ( SELECT	sal_job_docno as jobdocno,
					        max(sal_doctype) as sldoctype
					   from   sales_header
					   inner join document_master  on
						   dm_docno  = sal_doctype
					  group by sal_job_docno
                     ) a on jobdocno = srr_job_docno
			OUTER APPLY ( select  sum(ABS(sal_gross_amount)) as revenue,
				           max(sal_docdate) as lastinvoiceddt
				   from sales_header
				   where sal_job_docno = srr_job_docno and
				         sal_doctype  = replace(srr_doctype,''CA'',''SI'') AND
						 ISNULL(SAL_DOCUMENT_STATUS_DOCNO,''A'') <> ''VOID''
                   GROUP BY SAL_JOB_DOCNO
                 ) CC
			OUTER APPLY ( select  sum(ABS(sal_gross_amount)) as ALTERrevenue,
				           max(sal_docdate) as ALTlastinvoiceddt
				   from sales_header
				   where sal_job_docno = SRR_ALTER_JOB_DOCNO and
				         sal_doctype like  ''SI%'' AND
						 ISNULL(SAL_DOCUMENT_STATUS_DOCNO,''A'') <> ''VOID''
                   GROUP BY SAL_JOB_DOCNO
                 ) ALTINV
			OUTER APPLY ( select  sum(sal_gross_amount) as Ret
				   from sales_header
				   where sal_job_docno = srr_job_docno and
				         sal_doctype  = replace(srr_doctype,''CA'',''SR'') AND
						 ISNULL(SAL_DOCUMENT_STATUS_DOCNO,''A'') <> ''VOID'' and
						 sal_posted_by is not null
                   GROUP BY SAL_JOB_DOCNO
                 ) DD
			OUTER APPLY ( select abs(sum(actrn_amount)) as actrnamount,
					         actrn_job_docno
                      from   account_transaction
					  where actrn_job_docno = srr_job_docno and
					       actrn_ac_docno  like  ''50%''    and
						   actrn_docdate  >=  dateadd(mm,-6,getdate()) and
						   actrn_docdate  <=getdate()
					  group by actrn_job_docno
                 ) act
			LEFT JOIN (  SELECT  MIN(JOBMST_CREATED_TS) AS JOBSTARTDATE,
				           MAX(SRR_AGREEMENT_END_DATE)   AS ENDDATE,
				          SRR_JOB_DOCNO AS JOB_DOCNO
				  FROM space_rental_rate_header
				  inner join job_master  on
				     jobmst_docno = SRR_JOB_DOCNO
				  WHERE srr_doctype = ''' + @strDocType + '''
				  GROUP BY SRR_JOB_DOCNO
				) B ON SRR_JOB_DOCNO = JOB_DOCNO
			LEFT JOIN (  SELECT  srrdet_fycode,srrdet_doctype,srrdet_docno,
				           sum(SRRDET_QTY*SRRDET_RATE)  AS MINMONTHLYCONSUM
				  FROM space_rental_rate_details
				  WHERE SRRDET_STOCK_DOCTYPE = ''MM''
				  group by srrdet_fycode,srrdet_doctype,srrdet_docno
				) MM ON srrdet_fycode  = SRR_FYCODE AND
				        srrdet_doctype = srr_doctype and
						srrdet_docno   = srr_docno  and
						srr_agreement_type_docno  = ''MCS''
			LEFT JOIN STORAGE_AGREEMENT_TYPE_MASTER ON
			        STRATYPE_DOCNO = SRR_AGREEMENT_TYPE_DOCNO
			WHERE	srr_fycode  = '''+ @strFyCode +'''	   AND
					srr_doctype = ''' + @strDocType + '''  AND
					##SALESMANFILTER##
			ORDER BY srr_docdate DESC'

	IF @strStaffID IS NOT NULL
		SET @strSQLString = REPLACE(@strSQLString,'##SALESMANFILTER##',' srr_sman_docno = ''' + @strStaffID +'''  ')
	ELSE
		SET @strSQLString = REPLACE(@strSQLString,'##SALESMANFILTER##',' 1=1  ')

	EXEC(@strSQLString)

	EXEC [usp_GRID_LoadGridSettings] @strLoginId,@strDocType,@strLayoutKey,@strModuleName,''

END
