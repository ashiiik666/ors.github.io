USE [FACTSERPMODERNVENDING]
GO

/*
	Design header rows (DSG_*) for the payment form (PV10).
	Rows that already exist (same DSG_DOCTYPE + DSG_DOCNO) are skipped, so the script can be run more than once.
	Table name assumed: DESIGN_HEADER - change it in the two places below if yours is different.
	Run this BEFORE insert_design_details.sql when the target database is empty.
*/
INSERT INTO DESIGN_HEADER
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
SELECT	v.DSG_DOCTYPE,
		v.DSG_DOCNO,
		v.DSG_FORM_NAME,
		v.DSG_FORM_TEXT,
		v.DSG_ISLOCAL,
		v.DSG_USER_CATEGORY,
		v.DSG_USER,
		v.DSG_ROLE,
		v.DSG_CULTURE_INDIPENDENT,
		v.DSG_CULTURE,
		v.DSG_CREATED_BY,
		v.DSG_CREATED_TS,
		v.DSG_FORM_DOCTYPE
FROM	(VALUES
		(N'DSG', 2661, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Admin', '2019-03-02 17:17:40', N'PV10'),
		(N'DSG', 2662, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Admin', '2019-03-02 17:29:05', N'PV10'),
		(N'DSG', 2663, N'frmPaymentsWithAllocationDet2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Admin', '2019-03-02 17:34:00', N'PV10'),
		(N'DSG', 5815, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'chippy', '2022-08-10 14:37:39', N'PV10'),
		(N'DSG', 5824, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'chippy', '2022-08-10 17:36:22', N'PV10'),
		(N'DSG', 5825, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'chippy', '2022-08-10 17:36:57', N'PV10'),
		(N'DSG', 5832, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'chippy', '2022-08-10 18:06:46', N'PV10'),
		(N'DSG', 5953, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Benoy.facts', '2022-09-06 10:48:22', N'PV10'),
		(N'DSG', 61381, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-10 18:11:09', N'PV10'),
		(N'DSG', 61382, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 11:45:11', N'PV10'),
		(N'DSG', 61383, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 11:56:20', N'PV10'),
		(N'DSG', 61384, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 12:07:11', N'PV10'),
		(N'DSG', 61385, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 12:22:27', N'PV10'),
		(N'DSG', 61386, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 17:55:12', N'PV10'),
		(N'DSG', 61387, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 18:48:58', N'PV10'),
		(N'DSG', 61388, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 18:49:34', N'PV10'),
		(N'DSG', 61389, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:15:38', N'PV10'),
		(N'DSG', 61390, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:15:38', N'PV10'),
		(N'DSG', 61391, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:20:49', N'PV10'),
		(N'DSG', 61392, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:21:26', N'PV10'),
		(N'DSG', 61393, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:31:21', N'PV10'),
		(N'DSG', 61408, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-20 10:39:12', N'PV10'),
		(N'DSG', 61534, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'siby.Facts', '2023-03-13 10:25:09', N'PV10'),
		(N'DSG', 61849, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'AJEESH', '2023-04-04 14:11:53', N'PV10'),
		(N'DSG', 61850, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'AJEESH', '2023-04-04 14:12:24', N'PV10'),
		(N'DSG', 61851, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'AJEESH', '2023-04-04 14:12:49', N'PV10'),
		(N'DSG', 61852, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'AJEESH', '2023-04-04 14:13:05', N'PV10'),
		(N'DSG', 6213, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'ratheesh.facts', '2023-02-08 15:05:36', N'PV10'),
		(N'DSG', 6214, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'ratheesh.facts', '2023-02-08 15:06:28', N'PV10'),
		(N'DSG', 70098, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 13:59:57', N'PV10'),
		(N'DSG', 70099, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 13:59:57', N'PV10'),
		(N'DSG', 70100, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:05:41', N'PV10'),
		(N'DSG', 70101, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:07:15', N'PV10'),
		(N'DSG', 70102, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'AJEESH', '2023-04-27 14:33:56', N'PV10'),
		(N'DSG', 70103, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:49:22', N'PV10'),
		(N'DSG', 70104, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:53:28', N'PV10'),
		(N'DSG', 70105, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:56:30', N'PV10'),
		(N'DSG', 70106, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 15:12:22', N'PV10'),
		(N'DSG', 92083, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2024-02-21 16:33:30', N'PV10'),
		(N'DSG', 92084, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2024-02-21 16:57:09', N'PV10'),
		(N'DSG', 92085, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2024-02-21 17:00:46', N'PV10'),
		(N'DSG', 92129, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2024-11-15 12:41:25', N'PV10'),
		(N'DSG', 92251, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Hashik.Facts', '2025-05-23 09:53:54', N'PV10'),
		(N'DSG', 92252, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Hashik.Facts', '2025-05-23 10:01:54', N'PV10'),
		(N'DSG', 92253, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Hashik.Facts', '2025-05-23 10:02:36', N'PV10'),
		(N'DSG', 92254, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Hashik.Facts', '2025-05-23 10:04:45', N'PV10'),
		(N'DSG', 92255, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Hashik.Facts', '2025-05-23 10:07:58', N'PV10'),
		(N'DSG', 92298, N'frmPaymentsWithAllocationDet2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2026-01-30 16:19:13', N'PV10'),
		(N'DSGNEW', 70008, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-10 18:11:09', N'PV10'),
		(N'DSGNEW', 70009, N'frmPaymentsWithAllocation2', NULL, 1, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-02-11 19:15:38', N'PV10'),
		(N'DSGNEW', 70087, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 13:59:57', N'PV10'),
		(N'DSGNEW', 70088, N'frmPaymentsWithAllocation2', NULL, 0, 0, NULL, NULL, 1, N'en-US', N'Kiran.Facts', '2023-04-27 14:49:22', N'PV10')
	) AS v (DSG_DOCTYPE, DSG_DOCNO, DSG_FORM_NAME, DSG_FORM_TEXT, DSG_ISLOCAL, DSG_USER_CATEGORY, DSG_USER, DSG_ROLE, DSG_CULTURE_INDIPENDENT, DSG_CULTURE, DSG_CREATED_BY, DSG_CREATED_TS, DSG_FORM_DOCTYPE)
WHERE	NOT EXISTS (	SELECT	1
						FROM	DESIGN_HEADER x
						WHERE	x.DSG_DOCTYPE = v.DSG_DOCTYPE
						  AND	x.DSG_DOCNO = v.DSG_DOCNO)
GO
