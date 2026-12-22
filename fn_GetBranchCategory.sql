USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
	Branch / category lookup: same rows and columns as vw_Department_Branch_Category, plus the customer code.
	The parameter is kept so the existing call  fn_GetBranchCategory('')  keeps working; it is not used.

	SELECT * FROM fn_GetBranchCategory('')
*/
ALTER FUNCTION [dbo].[fn_GetBranchCategory]
(
	@strBankCode	NVARCHAR(6)
)
RETURNS TABLE
AS
RETURN
(
	SELECT	main.common_docno				AS [Code],
			main.common_desc				AS [Description],
			dept.common_desc				AS [Department / Branch],
			Category.common_desc			AS [Category],
			main.common_customer_docno		AS [Customer Code]
	FROM	common_master main
	INNER JOIN common_master dept ON
			dept.common_doctype = 'SIDEP' AND
			dept.common_docno = main.common_branch_dept_docno
	INNER JOIN common_master Category ON
			Category.common_doctype = 'SIBRA' AND
			Category.common_docno = main.common_category_docno
	WHERE	main.common_doctype = 'BRDS'
)
GO
