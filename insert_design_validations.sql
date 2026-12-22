USE [FACTSERPMODERNVENDING]
GO

/*
	Enable / disable rules used by usp_PWA_txtPayRecievMode_EditValueChanged (copied from the working database, design 1001).
	  CHEQUE selected : txtChequeNo, txtBankDocNo and dtpChqDate enabled, txtChqNo disabled
	  any other mode  : txtChequeNo and txtBankDocNo disabled, txtChqNo enabled
	The procedure only reads rows whose DSGDET_SOURCE_DOCTYPE equals dm_source_doctype of the document type,
	so the source document type is read from document_master for PV21 (PWA, as in the working database, if it is not found).
	Rows that already exist (same DOCNO + DOCTYPE + DOCSRNO) are skipped, so the script can be run more than once.
*/
DECLARE	@strSource	NVARCHAR(40)

SELECT	@strSource = dm_source_doctype
FROM	document_master
WHERE	dm_docno = N'PV21'

SET	@strSource = ISNULL(NULLIF(@strSource, N''), N'PWA')

INSERT INTO DESIGN_CONTROL_DETAILS_VALIDATIONS
(
	DSGDET_DOCNO,
	DSGDET_DOCTYPE,
	DSGDET_DOCSRNO,
	DSGDET_VALUE,
	DSGDET_IS_STREAM,
	DSGDET_PATH,
	DSGDET_CTRL_NAME,
	DSGDET_CONDITION_CTRL_NAME,
	DFDMST_CONDITION_TYPE,
	DFDMST_CONDITION_VALUE,
	DSGDET_SOURCE_DOCTYPE
)
SELECT	v.DSGDET_DOCNO,
		v.DSGDET_DOCTYPE,
		v.DSGDET_DOCSRNO,
		v.DSGDET_VALUE,
		v.DSGDET_IS_STREAM,
		v.DSGDET_PATH,
		v.DSGDET_CTRL_NAME,
		v.DSGDET_CONDITION_CTRL_NAME,
		v.DFDMST_CONDITION_TYPE,
		v.DFDMST_CONDITION_VALUE,
		v.DSGDET_SOURCE_DOCTYPE
FROM	(VALUES
		(N'1001', N'PV10', 9, N'true', 0, N'Enabled', N'txtChequeNo', N'txtPayRecievMode', N'IN', N'00', NULL),
		(N'1001', N'PV10', 10, N'true', 0, N'Enabled', N'txtChequeNo', N'txtPayRecievMode', N'NOT IN', N'00', NULL),
		(N'1001', N'PV10', 1, N'true', 0, N'Enabled', N'txtChequeNo', N'txtAcCode2', N'IN', N'00', @strSource),
		(N'1001', N'PV10', 2, N'true', 0, N'Enabled', N'txtBankDocNo', N'txtAcCode2', N'IN', N'00', @strSource),
		(N'1001', N'PV10', 3, N'true', 0, N'Enabled', N'dtpChqDate', N'txtAcCode2', N'IN', N'00', @strSource),
		(N'1001', N'PV10', 4, N'false', 0, N'Enabled', N'txtChequeNo', N'txtAcCode2', N'NOT IN', N'00', @strSource),
		(N'1001', N'PV10', 5, N'false', 0, N'Enabled', N'txtBankDocNo', N'txtAcCode2', N'NOT IN', N'00', @strSource),
		(N'1001', N'PV10', 7, N'false', 0, N'Enabled', N'txtChqNo', N'txtAcCode2', N'IN', N'00', @strSource),
		(N'1001', N'PV10', 8, N'true', 0, N'Enabled', N'txtChqNo', N'txtAcCode2', N'NOT IN', N'00', @strSource)
	) AS v (DSGDET_DOCNO, DSGDET_DOCTYPE, DSGDET_DOCSRNO, DSGDET_VALUE, DSGDET_IS_STREAM, DSGDET_PATH, DSGDET_CTRL_NAME, DSGDET_CONDITION_CTRL_NAME, DFDMST_CONDITION_TYPE, DFDMST_CONDITION_VALUE, DSGDET_SOURCE_DOCTYPE)
WHERE	NOT EXISTS (	SELECT	1
						FROM	DESIGN_CONTROL_DETAILS_VALIDATIONS x
						WHERE	x.DSGDET_DOCNO = v.DSGDET_DOCNO
						  AND	x.DSGDET_DOCTYPE = v.DSGDET_DOCTYPE
						  AND	x.DSGDET_DOCSRNO = v.DSGDET_DOCSRNO)
GO

-- Check: the procedure should now return the disable rows for TT
EXEC usp_PWA_txtPayRecievMode_EditValueChanged
	@strFyCode		= N'CFY',
	@strDocType		= N'PV21',
	@strDocNo		= N'PV57399',
	@strValue		= N'TT',
	@strLoginID		= N'Kiran.Facts',
	@strXmlHeader	= N'<FACTS><PARAMETERS><RP_FYCODE>CFY</RP_FYCODE><RP_DOCTYPE>PV21</RP_DOCTYPE><RP_DOCNO>PV57399</RP_DOCNO></PARAMETERS></FACTS>'
GO
