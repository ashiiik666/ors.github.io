declare @intLastno  nvarchar(20) 
select @intLastno = LASTNO_LASTNO from LASTNO_MASTER  where LASTNO_DOCTYPE ='DML'
DELETE FROM DOCUMENT_LAYOUT WHERE DML_DOC_DOCTYPE = 'CQBM' AND DML_MODULE_NAME = 'usp_CQBM_List_UsedCheques' AND DML_GRID_NAME = 'gridSearch'
INSERT INTO DOCUMENT_LAYOUT (DML_DOCTYPE, DML_DOCNO, DML_DOCDATE, DML_DOC_DOCTYPE, DML_MODULE_NAME, DML_KEY, DML_DESCRIPTION, DML_IS_DEFAULT, DML_CREATED_BY, DML_CREATED_TS, DML_GRID_NAME, DML_GRIDLINES, DML_ROWHEIGHT, DML_USER_DOCNOS, DML_ROLE_DOCNOS, DML_IS_LIST, DML_FIRST_IN_GROUP, DML_SHOW_MODE, DML_LOCAL_ONLY, DML_ROW_FILTERING, DML_OTHER_OPTIONS, DML_OTHER_OPTIONS1, DML_OTHER_OPTIONS2, DML_UD_LABLE1, DML_UD_LABLE2, DML_UD_LABLE3, DML_UD_LABLE4, DML_UD_LABLE5, DML_DESCRIPTION_AR, DML_HEADER_HEIGHT, DML_ENABLE_ALTERNATE_ROW_COLOR, DML_HEADER_ROW_BGCOLOR, DML_ALTERNATE_ROW_BGCOLOR1, DML_ALTERNATE_ROW_BGCOLOR2, DML_GRID_THEME, DML_APPREANCE_XML, DML_LAST_FOLLOWUP_TEXT, DML_NEXT_FOLLOWUP_TS, DML_LAST_FOLLOWUP_DONE_TS, DML_FOLLOWUP_COUNT, DML_ATTACHMENT_COUNT, DML_ATTACHMENT_TS, DML_GRID_SETTINGS, DML_GLOBAL_CHANGE_APPLIED, DML_TABLE_NAME, DML_TABLE_PREFIX, DML_LAYOUT_JSON, DML_HEADER_ROW_BGCOLOR1, DMLDET_MORE_OPTIONS, DML_COL3, DML_COL4, DMLDET_HEADER_FORMATTING, DML_MORE_OPTIONS)   VALUES ('DML', @intLastno +1, 'Dec 22 2026 12:00PM', 'CQBM', 'usp_CQBM_List_UsedCheques', 'ED8BA0BC-5488-4220-85B1-D47D727E1DAE', 'DEFAULT', 0, 'ashwin.facts', 'Dec 22 2026 12:00PM', 'gridSearch', 0, 22, NULL, NULL, 1, 0, 1, 1, 0, 0, 1, 8327, '', 'False', '', '', '', NULL, 25, NULL, '-986896', '-1', '-657931', '', '<XtraSerializer version="1.0" application="View">
  <property name="#LayoutVersion" />
  <property name="#LayoutScaleFactor">@1,Width=1@1,Height=1</property>
  <property name="ConditionalRowLockingEnabled">false</property>
  <property name="ConditionalRowLockingColumnName" />
  <property name="GroupFormat">{0}: [#image]{1} {2}</property>
  <property name="Appearance" isnull="true" iskey="true">
    <property name="OddRow" iskey="true" value="OddRow">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseBackColor">true</property>
      </property>
      <property name="BackColor">245, 245, 245</property>
    </property>
    <property name="EvenRow" iskey="true" value="EvenRow">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseBackColor">true</property>
      </property>
      <property name="BackColor">255, 255, 255</property>
    </property>
    <property name="GroupRow" iskey="true" value="GroupRow">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseTextOptions">true</property>
      </property>
      <property name="TextOptions" isnull="true" iskey="true">
        <property name="HAlignment">Near</property>
      </property>
    </property>
    <property name="Row" iskey="true" value="Row">
      <property name="BackColor2">WhiteSmoke</property>
    </property>
    <property name="HeaderPanel" iskey="true" value="HeaderPanel">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseBackColor">true</property>
      </property>
      <property name="BackColor">240, 240, 240</property>
    </property>
  </property>
  <property name="OptionsBehavior" isnull="true" iskey="true">
    <property name="AllowDeleteRows">False</property>
    <property name="AllowAddRows">False</property>
  </property>
  <property name="OptionsView" isnull="true" iskey="true">
    <property name="ColumnAutoWidth">false</property>
    <property name="ShowAutoFilterRow">true</property>
    <property name="ShowGroupedColumns">true</property>
    <property name="ShowHorizontalLines">True</property>
    <property name="ShowVerticalLines">True</property>
    <property name="ShowIndicator">false</property>
    <property name="EnableAppearanceOddRow">true</property>
    <property name="EnableAppearanceEvenRow">true</property>
  </property>
  <property name="OptionsFilter" isnull="true" iskey="true">
    <property name="AllowAutoFilterConditionChange">True</property>
    <property name="AllowMRUFilterList">false</property>
    <property name="AllowFilterEditor">false</property>
  </property>
  <property name="OptionsFind" isnull="true" iskey="true">
    <property name="FindPanelLocation">Panel</property>
  </property>
  <property name="OptionsEditForm" isnull="true" iskey="true">
    <property name="ShowUpdateCancelPanel">False</property>
  </property>
  <property name="OptionsPrint" isnull="true" iskey="true">
    <property name="ExpandAllGroups">false</property>
  </property>
  <property name="FixedLineWidth">2</property>
  <property name="IndicatorWidth">-1</property>
  <property name="ColumnPanelRowHeight">25</property>
  <property name="RowSeparatorHeight">0</property>
  <property name="FooterPanelHeight">-1</property>
  <property name="HorzScrollVisibility">Auto</property>
  <property name="VertScrollVisibility">Auto</property>
  <property name="RowHeight">22</property>
  <property name="GroupRowHeight">-1</property>
  <property name="ChildGridLevelName" />
  <property name="VertScrollTipFieldName" />
  <property name="PreviewFieldName" />
  <property name="GroupPanelText" />
  <property name="NewItemRowText" />
  <property name="LevelIndent">-1</property>
  <property name="PreviewIndent">-1</property>
  <property name="PreviewLineCount">-1</property>
  <property name="ScrollStyle">LiveVertScroll, LiveHorzScroll</property>
  <property name="FocusRectStyle">None</property>
  <property name="HorzScrollStep">3</property>
  <property name="ActiveFilterEnabled">true</property>
  <property name="ViewCaptionHeight">-1</property>
  <property name="Columns" iskey="true" value="21">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Name">colRP_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Voucher Type</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">0</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">RP_DOCTYPE</property>
          <property name="SummaryType">Count</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:##,###}</property>
        </property>
      </property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="Name">colRP_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Voucher No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">1</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt, style=Bold</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item3" isnull="true" iskey="true">
      <property name="Name">colRP_DOCDATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Voucher Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_DOCDATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">2</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">85</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item4" isnull="true" iskey="true">
      <property name="Name">colRP_CHEQUE_NO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cheque No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_CHEQUE_NO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">3</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt, style=Bold</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item5" isnull="true" iskey="true">
      <property name="Name">colRP_CHEQUE_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cheque Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_CHEQUE_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">4</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">85</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item6" isnull="true" iskey="true">
      <property name="Name">colRP_DEPOSIT_BANK</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Issue Bank Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_DEPOSIT_BANK</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">5</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item7" isnull="true" iskey="true">
      <property name="Name">colBANK_NAME</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Bank Name</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">BANK_NAME</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">6</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">200</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">221, 235, 247</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item8" isnull="true" iskey="true">
      <property name="Name">colCHEQUE_BOOK_NO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cheque Book No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CHEQUE_BOOK_NO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">7</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">226, 239, 218</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">46, 125, 50</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item9" isnull="true" iskey="true">
      <property name="Name">colBOOK_STATUS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cheque Source</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">BOOK_STATUS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">8</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">226, 239, 218</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">46, 125, 50</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item10" isnull="true" iskey="true">
      <property name="Name">colPARTY_NAME</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Party Name</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PARTY_NAME</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">9</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">200</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">221, 235, 247</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item11" isnull="true" iskey="true">
      <property name="Name">colRP_CHEQUE_TO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Favouring Name</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_CHEQUE_TO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">10</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">200</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item12" isnull="true" iskey="true">
      <property name="Name">colRP_AMOUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Amount (LCY)</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_AMOUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">11</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">90</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.00</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.00</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">RP_AMOUNT</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.00}</property>
        </property>
      </property>
    </property>
    <property name="Item13" isnull="true" iskey="true">
      <property name="Name">colRP_POSTED_BY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Posted By</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_POSTED_BY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">12</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item14" isnull="true" iskey="true">
      <property name="Name">colRP_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">FY</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item15" isnull="true" iskey="true">
      <property name="Name">colRP_AC_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Party GL Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_AC_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item16" isnull="true" iskey="true">
      <property name="Name">colRP_SUBLEDGER_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Party SL Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_SUBLEDGER_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item17" isnull="true" iskey="true">
      <property name="Name">colRP_CURR_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Currency</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_CURR_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item18" isnull="true" iskey="true">
      <property name="Name">colRP_FCAMOUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Amount (FCY)</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_FCAMOUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">90</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.00</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.00</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item19" isnull="true" iskey="true">
      <property name="Name">colRP_MODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Payment Mode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_MODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item20" isnull="true" iskey="true">
      <property name="Name">colRP_CREATED_BY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Created By</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_CREATED_BY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item21" isnull="true" iskey="true">
      <property name="Name">colRP_POSTED_TS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Posted On</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">RP_POSTED_TS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">125</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="BackColor">255, 235, 215</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseBackColor">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">255, 255, 255</property>
        <property name="BackColor">230, 126, 34</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy HH:mm</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy HH:mm</property>
        <property name="FormatType">Custom</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
  </property>
  <property name="ViewCaption" />
  <property name="BorderStyle">Default</property>
  <property name="SynchronizeClones">true</property>
  <property name="DetailTabHeaderLocation">Top</property>
  <property name="Name">factsGridView1</property>
  <property name="DetailHeight">350</property>
  <property name="Tag" type="System.String">FactsGridView</property>
  <property name="GroupSummary" iskey="true" value="2">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colRP_DOCTYPE</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">RP_DOCTYPE</property>
      <property name="SummaryType">Count</property>
      <property name="DisplayFormat">{0:##,###}</property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colRP_AMOUNT</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">RP_AMOUNT</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.00}</property>
    </property>
  </property>
  <property name="ActiveFilterString" />
  <property name="FormatRules" iskey="true" value="0" />
  <property name="FormatConditions" iskey="true" value="0" />
  <property name="GroupSummarySortInfoState" />
  <property name="FindFilterText" />
  <property name="FindPanelVisible">false</property>
</XtraSerializer>
', NULL, NULL, NULL, NULL, NULL, NULL, '<NewDataSet>
  <xs:schema id="NewDataSet" xmlns="" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:msdata="urn:schemas-microsoft-com:xml-msdata">
    <xs:element name="NewDataSet" msdata:IsDataSet="true" msdata:MainDataTable="TABLE1" msdata:UseCurrentLocale="true">
      <xs:complexType>
        <xs:choice minOccurs="0" maxOccurs="unbounded">
          <xs:element name="TABLE1">
            <xs:complexType>
              <xs:sequence>
                <xs:element name="PAPERKIND" type="xs:string" minOccurs="0" />
                <xs:element name="LANSCAPE" type="xs:int" minOccurs="0" />
                <xs:element name="TOPMARGIN" type="xs:float" minOccurs="0" />
                <xs:element name="BOTTOMMARGIN" type="xs:float" minOccurs="0" />
                <xs:element name="RIGHTMARGIN" type="xs:float" minOccurs="0" />
                <xs:element name="LEFTMARGIN" type="xs:float" minOccurs="0" />
                <xs:element name="MERGECOLUMN" type="xs:string" minOccurs="0" />
              </xs:sequence>
            </xs:complexType>
          </xs:element>
        </xs:choice>
      </xs:complexType>
    </xs:element>
  </xs:schema>
  <TABLE1>
    <PAPERKIND>1</PAPERKIND>
    <LANSCAPE>1</LANSCAPE>
    <TOPMARGIN>1.5</TOPMARGIN>
    <BOTTOMMARGIN>0.5</BOTTOMMARGIN>
    <RIGHTMARGIN>0.5</RIGHTMARGIN>
    <LEFTMARGIN>1</LEFTMARGIN>
    <MERGECOLUMN />
  </TABLE1>
</NewDataSet>', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '1', 'BANK_NAME', 'Bank Name', '200', 6, '{string}', 'Near', 1, '-16777216', '-2233353', 9, 0, 'Tahoma', -7, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '2', 'BOOK_STATUS', 'Cheque Source', '100', 8, '{string}', 'Near', 1, '-16777216', '-1904678', 9, 0, 'Tahoma', -9, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '3', 'CHEQUE_BOOK_NO', 'Cheque Book No', '100', 7, '{string}', 'Near', 1, '-16777216', '-1904678', 9, 0, 'Tahoma', -8, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '4', 'PARTY_NAME', 'Party Name', '200', 9, '{string}', 'Near', 1, '-16777216', '-2233353', 9, 0, 'Tahoma', -10, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '5', 'RP_AC_DOCNO', 'Party GL Code', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -15, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '6', 'RP_AMOUNT', 'Amount (LCY)', '90', 11, '#,##0.00', 'Far', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -12, 1, NULL, NULL, 64, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '7', 'RP_CHEQUE_DATE', 'Cheque Date', '85', 4, 'dd/MM/yyyy', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -5, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '8', 'RP_CHEQUE_NO', 'Cheque No', '100', 3, '{string}', 'Near', 1, '-16777216', '-5161', 9, 1, 'Tahoma', -4, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '9', 'RP_CHEQUE_TO', 'Favouring Name', '200', 10, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -11, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '10', 'RP_CREATED_BY', 'Created By', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -20, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '11', 'RP_CURR_DOCNO', 'Currency', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -17, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '12', 'RP_DEPOSIT_BANK', 'Issue Bank Code', '100', 5, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -6, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '13', 'RP_DOCDATE', 'Voucher Date', '85', 2, 'dd/MM/yyyy', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -3, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '14', 'RP_DOCNO', 'Voucher No', '100', 1, '{string}', 'Near', 1, '-16777216', '-5161', 9, 1, 'Tahoma', -2, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '15', 'RP_DOCTYPE', 'Voucher Type', '100', 0, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -1, 1, NULL, NULL, 2, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '16', 'RP_FCAMOUNT', 'Amount (FCY)', '90', 999, '#,##0.00', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -18, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '17', 'RP_FYCODE', 'FY', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -14, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '18', 'RP_MODE', 'Payment Mode', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -19, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '19', 'RP_POSTED_BY', 'Posted By', '100', 12, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -13, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '20', 'RP_POSTED_TS', 'Posted On', '125', 999, 'dd/MM/yyyy HH:mm', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -21, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '21', 'RP_SUBLEDGER_DOCNO', 'Party SL Code', '100', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -16, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
 UPDATE LASTNO_MASTER 
     SET  LASTNO_LASTNO = LastNo  
     FROM ( SELECT MAX(CAST(DML_DOCNO AS INT)) AS LastNo 
      FROM DOCUMENT_LAYOUT  
      where ISNUMERIC(DML_DOCNO) = 1 )aa 
    where LASTNO_DOCNO ='DML'
