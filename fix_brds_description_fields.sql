USE [FACTSERPMODERNVENDING]
GO

/*
	frmCommonMaster / BRDS : the two description boxes (factsTextBox15 next to txtdepartment, factsTextBox16 next to txtBranch)
	have no field name, so the form builds  "COMMON_DESC as"  with nothing after it (Msg 102).
	This adds one new design version that gives each box a field name (display only, nothing is written to the table).
	Safe to run once; it does nothing if a field name already exists on these two boxes.
*/
BEGIN TRAN;

DECLARE	@intNewNo	INT

IF EXISTS (	SELECT	1
			FROM	DESIGN_CONTROL_DETAILS d
			INNER JOIN DESIGN_CONTROL_HEADER h ON
						h.DSG_DOCTYPE = d.DSGDET_DOCTYPE AND
						h.DSG_DOCNO = d.DSGDET_DOCNO
			WHERE	h.DSG_FORM_NAME = N'frmCommonMaster'
			  AND	h.DSG_FORM_DOCTYPE = N'BRDS'
			  AND	RTRIM(d.DSGDET_CTRL_NAME) IN (N'factsTextBox15', N'factsTextBox16')
			  AND	RTRIM(d.DSGDET_PATH) = N'factsFieldName')
BEGIN
	PRINT 'Field names already exist on the two description boxes - nothing changed.'
	ROLLBACK;
	RETURN
END

SELECT	@intNewNo = MAX(TRY_CAST(DSG_DOCNO AS INT)) + 1
FROM	DESIGN_CONTROL_HEADER
WHERE	DSG_DOCTYPE = N'DSG'

-- new design header: same settings as the latest BRDS design
INSERT INTO DESIGN_CONTROL_HEADER
(
	DSG_DOCTYPE,
	DSG_DOCNO,
	DSG_FORM_NAME,
	DSG_FORM_TEXT,
	DSG_ISLOCAL,
	DSG_USER_CATEGORY,
	DSG_USER,
	DSG_ROLE,
	DSG_CULTURE_INDIPENDENT,
	DSG_CULTURE,
	DSG_CREATED_BY,
	DSG_CREATED_TS,
	DSG_FORM_DOCTYPE
)
SELECT	TOP 1
		h.DSG_DOCTYPE,
		@intNewNo,
		h.DSG_FORM_NAME,
		h.DSG_FORM_TEXT,
		1,
		h.DSG_USER_CATEGORY,
		h.DSG_USER,
		h.DSG_ROLE,
		h.DSG_CULTURE_INDIPENDENT,
		h.DSG_CULTURE,
		h.DSG_CREATED_BY,
		GETDATE(),
		h.DSG_FORM_DOCTYPE
FROM	DESIGN_CONTROL_HEADER h
WHERE	h.DSG_DOCTYPE = N'DSG'
  AND	h.DSG_FORM_NAME = N'frmCommonMaster'
  AND	h.DSG_FORM_DOCTYPE = N'BRDS'
ORDER BY TRY_CAST(h.DSG_DOCNO AS INT) DESC

INSERT INTO DESIGN_CONTROL_DETAILS
(
	DSGDET_DOCNO,
	DSGDET_DOCTYPE,
	DSGDET_DOCSRNO,
	DSGDET_VALUE,
	DSGDET_IS_STREAM,
	DSGDET_PATH,
	DSGDET_CTRL_NAME
)
SELECT	@intNewNo, N'DSG', v.srno, v.val, 0, v.path, v.ctrl
FROM	(VALUES
			(1, N'COMMON_BRANCH_DEPT_DESC', N'factsFieldName', N'factsTextBox15'),
			(2, N'false',                   N'factsWrite',     N'factsTextBox15'),
			(3, N'COMMON_CATEGORY_DESC',    N'factsFieldName', N'factsTextBox16'),
			(4, N'false',                   N'factsWrite',     N'factsTextBox16')
		) AS v (srno, val, path, ctrl)

-- keep the document counter in step with the new design number
UPDATE	LASTNO_MASTER
SET		LASTNO_LASTNO = @intNewNo
WHERE	LASTNO_DOCTYPE = N'DSG'
  AND	TRY_CAST(LASTNO_LASTNO AS INT) < @intNewNo

-- check: one new header, four detail rows
SELECT	@intNewNo AS new_design_no,
		(SELECT COUNT(*) FROM DESIGN_CONTROL_HEADER WHERE DSG_DOCTYPE = N'DSG' AND DSG_DOCNO = @intNewNo) AS headers,
		(SELECT COUNT(*) FROM DESIGN_CONTROL_DETAILS WHERE DSGDET_DOCTYPE = N'DSG' AND DSGDET_DOCNO = @intNewNo) AS detail_rows

COMMIT;   -- headers = 1 and detail_rows = 4. If not, run ROLLBACK; instead
GO
