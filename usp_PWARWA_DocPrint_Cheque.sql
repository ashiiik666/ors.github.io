USE [FACTSERPMODERNVENDING]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/*
-----------------------------------------------------------------------------------------------------------------------
Purpose : Cheque details (no, date, status) - sub report of PWARWADocPrint.repx
Usage   : usp_PWARWA_DocPrint_Cheque @strFyCode = 'CFY', @strDocType = 'PV21', @strDocNo = '5613'
          (no parameters = all documents; the report's sub report filters by document on the client side)
-----------------------------------------------------------------------------------------------------------------------
*/

CREATE OR ALTER PROCEDURE [dbo].[usp_PWARWA_DocPrint_Cheque]
(
    @strFyCode   NVARCHAR(6)  = NULL,
    @strDocType  NVARCHAR(6)  = NULL,
    @strDocNo    NVARCHAR(20) = NULL
)
AS
BEGIN
    SET NOCOUNT ON

    SELECT CAST(h.rp_fycode  AS NVARCHAR(6))                    AS rp_fycode,
           CAST(h.rp_doctype AS NVARCHAR(6))                    AS rp_doctype,
           CAST(h.rp_docno   AS NVARCHAR(20))                   AS rp_docno,
           h.rp_cheque_no                                       AS chequeno,
           h.rp_cheque_date                                     AS chequedate,
           CASE WHEN EXISTS (SELECT 1
                             FROM   account_transaction t WITH (NOLOCK)
                             WHERE  t.actrn_fycode  = h.rp_fycode
                               AND  t.actrn_doctype = h.rp_doctype
                               AND  t.actrn_docno   = h.rp_docno
                               AND  t.actrn_reco_date IS NOT NULL)
                THEN 'Cleared' ELSE 'Uncleared' END             AS chequestatus
    FROM   rp_header h WITH (NOLOCK)
    WHERE  NULLIF(h.rp_cheque_no,'') IS NOT NULL
      AND  (@strFyCode  IS NULL OR h.rp_fycode  = @strFyCode)
      AND  (@strDocType IS NULL OR h.rp_doctype = @strDocType)
      AND  (@strDocNo   IS NULL OR CAST(h.rp_docno AS NVARCHAR(20)) = @strDocNo)
END
GO
