declare @intLastno  nvarchar(20) 
select @intLastno = LASTNO_LASTNO from LASTNO_MASTER  where LASTNO_DOCTYPE ='DML'
DELETE FROM DOCUMENT_LAYOUT WHERE DML_DOC_DOCTYPE = 'MHO' AND DML_MODULE_NAME = 'usp_MHO_List_LineItemDetails' AND DML_GRID_NAME = 'gridSearch'
INSERT INTO DOCUMENT_LAYOUT (DML_DOCTYPE, DML_DOCNO, DML_DOCDATE, DML_DOC_DOCTYPE, DML_MODULE_NAME, DML_KEY, DML_DESCRIPTION, DML_IS_DEFAULT, DML_CREATED_BY, DML_CREATED_TS, DML_GRID_NAME, DML_GRIDLINES, DML_ROWHEIGHT, DML_USER_DOCNOS, DML_ROLE_DOCNOS, DML_IS_LIST, DML_FIRST_IN_GROUP, DML_SHOW_MODE, DML_LOCAL_ONLY, DML_ROW_FILTERING, DML_OTHER_OPTIONS, DML_OTHER_OPTIONS1, DML_OTHER_OPTIONS2, DML_UD_LABLE1, DML_UD_LABLE2, DML_UD_LABLE3, DML_UD_LABLE4, DML_UD_LABLE5, DML_DESCRIPTION_AR, DML_HEADER_HEIGHT, DML_ENABLE_ALTERNATE_ROW_COLOR, DML_HEADER_ROW_BGCOLOR, DML_ALTERNATE_ROW_BGCOLOR1, DML_ALTERNATE_ROW_BGCOLOR2, DML_GRID_THEME, DML_APPREANCE_XML, DML_LAST_FOLLOWUP_TEXT, DML_NEXT_FOLLOWUP_TS, DML_LAST_FOLLOWUP_DONE_TS, DML_FOLLOWUP_COUNT, DML_ATTACHMENT_COUNT, DML_ATTACHMENT_TS, DML_GRID_SETTINGS, DML_GLOBAL_CHANGE_APPLIED, DML_TABLE_NAME, DML_TABLE_PREFIX, DML_LAYOUT_JSON, DML_HEADER_ROW_BGCOLOR1, DMLDET_MORE_OPTIONS, DML_COL3, DML_COL4, DMLDET_HEADER_FORMATTING, DML_MORE_OPTIONS)   VALUES ('DML', @intLastno +1, 'Dec 18 2026  4:30PM', 'MHO', 'usp_MHO_List_LineItemDetails', '8E3F6A92-71C5-4D2B-B1A4-2D9C5E7F0B22', 'DEFAULT', 0, 'ashwin.facts', 'Dec 18 2026  4:30PM', 'gridSearch', 0, 22, NULL, NULL, 1, 0, 1, 1, 0, 0, 1, 8327, '', 'False', '', '', '', NULL, 25, NULL, '-986896', '-1', '-657931', '', '<XtraSerializer version="1.0" application="View">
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
  <property name="Columns" iskey="true" value="136">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Name">colPROC_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doc No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">0</property>
      <property name="Visible">true</property>
      <property name="SortMode">Custom</property>
      <property name="Width">95</property>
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
        <property name="BackColor">21, 101, 192</property>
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
          <property name="FieldName">PROC_DOCNO</property>
          <property name="SummaryType">Count</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:##,###}</property>
        </property>
      </property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="Name">colCSM_DOCDATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doc Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DOCDATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">1</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item3" isnull="true" iskey="true">
      <property name="Name">colPROC_EMP_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">From Person</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_EMP_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">2</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item4" isnull="true" iskey="true">
      <property name="Name">colPROC_OPERATOR_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">To Person</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_OPERATOR_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">3</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item5" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DOCSRNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Sr No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DOCSRNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">4</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item6" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ITEM_DESC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Machine</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ITEM_DESC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">5</property>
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
    <property name="Item7" isnull="true" iskey="true">
      <property name="Name">colPROCDET_REASON</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Assigned User Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_REASON</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">6</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item8" isnull="true" iskey="true">
      <property name="Name">colPROCDET_REMARKS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Assigned User Name</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_REMARKS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">7</property>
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
    <property name="Item9" isnull="true" iskey="true">
      <property name="Name">colCSM_POSTED_BY</property>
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
      <property name="FieldName">CSM_POSTED_BY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">8</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
      <property name="Name">colPROC_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
      <property name="Name">colPROC_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item12" isnull="true" iskey="true">
      <property name="Name">colPROC_MACHINE_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Machine</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_MACHINE_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item13" isnull="true" iskey="true">
      <property name="Name">colPROC_TROLLEY_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Trolley Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_TROLLEY_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item14" isnull="true" iskey="true">
      <property name="Name">colPROC_KILN_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Kiln Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_KILN_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item15" isnull="true" iskey="true">
      <property name="Name">colPROC_FIRING_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Firing Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FIRING_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item16" isnull="true" iskey="true">
      <property name="Name">colPROC_GAS_UNIT_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Gas Unit Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_GAS_UNIT_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item17" isnull="true" iskey="true">
      <property name="Name">colPROC_PROGRAM_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Program Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PROGRAM_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item18" isnull="true" iskey="true">
      <property name="Name">colPROC_LOADING_MAN_HOURS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Loading Man Hours</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_LOADING_MAN_HOURS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item19" isnull="true" iskey="true">
      <property name="Name">colPROC_LOADING_EMP_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Loading Emp Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_LOADING_EMP_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item20" isnull="true" iskey="true">
      <property name="Name">colPROC_REMARKS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Process Remarks</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_REMARKS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
    <property name="Item21" isnull="true" iskey="true">
      <property name="Name">colPROC_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item22" isnull="true" iskey="true">
      <property name="Name">colPROC_FIRING_NUMBER</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Firing Number</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FIRING_NUMBER</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item23" isnull="true" iskey="true">
      <property name="Name">colPROC_INSPECTION_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Inspection Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_INSPECTION_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item24" isnull="true" iskey="true">
      <property name="Name">colPROC_INSPECTOR</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Inspector</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_INSPECTOR</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item25" isnull="true" iskey="true">
      <property name="Name">colPROC_OPENING_TIME</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Opening Time</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_OPENING_TIME</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item26" isnull="true" iskey="true">
      <property name="Name">colPROC_OPENING_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Opening Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_OPENING_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item27" isnull="true" iskey="true">
      <property name="Name">colPROC_COOLING_DURATION</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cooling Duration</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_COOLING_DURATION</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item28" isnull="true" iskey="true">
      <property name="Name">colPROC_FIRING_START_TIME</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Firing Start Time</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FIRING_START_TIME</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item29" isnull="true" iskey="true">
      <property name="Name">colPROC_FIRING_END_TIME</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Firing End Time</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FIRING_END_TIME</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item30" isnull="true" iskey="true">
      <property name="Name">colPROC_FIRING_WEIGHT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Firing Weight</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FIRING_WEIGHT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item31" isnull="true" iskey="true">
      <property name="Name">colPROC_GAS_UNIT_PER_KG</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Gas Unit Per Kg</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_GAS_UNIT_PER_KG</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item32" isnull="true" iskey="true">
      <property name="Name">colPROC_MAIN_BATCH_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Main Batch Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_MAIN_BATCH_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item33" isnull="true" iskey="true">
      <property name="Name">colPROC_PRODUCTION_PROCESS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Production Process</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PRODUCTION_PROCESS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item34" isnull="true" iskey="true">
      <property name="Name">colPROC_PRODUCTION_PROCESS_DESC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Production Process Desc</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PRODUCTION_PROCESS_DESC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
    <property name="Item35" isnull="true" iskey="true">
      <property name="Name">colPROC_BATCH_DETAILS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Batch Details</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_BATCH_DETAILS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item36" isnull="true" iskey="true">
      <property name="Name">colPROC_BATCH_DETAILS2</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Batch Details2</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_BATCH_DETAILS2</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item37" isnull="true" iskey="true">
      <property name="Name">colPROC_PDV_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdv Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PDV_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item38" isnull="true" iskey="true">
      <property name="Name">colPROC_PDV_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdv Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PDV_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item39" isnull="true" iskey="true">
      <property name="Name">colPROC_PDV_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdv Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_PDV_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item40" isnull="true" iskey="true">
      <property name="Name">colPROC_STOCK_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Stock Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_STOCK_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item41" isnull="true" iskey="true">
      <property name="Name">colPROC_STOCK_DESC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Stock Desc</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_STOCK_DESC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
    <property name="Item42" isnull="true" iskey="true">
      <property name="Name">colPROC_STOCK_UNIT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Stock Unit</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_STOCK_UNIT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item43" isnull="true" iskey="true">
      <property name="Name">colPROC_RATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Rate</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_RATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item44" isnull="true" iskey="true">
      <property name="Name">colPROC_AMOUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Amount</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_AMOUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item45" isnull="true" iskey="true">
      <property name="Name">colPROC_YIELD_PERC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Yield Perc</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_YIELD_PERC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item46" isnull="true" iskey="true">
      <property name="Name">colPROC_FROM_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">From Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_FROM_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item47" isnull="true" iskey="true">
      <property name="Name">colPROC_TO_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">To Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_TO_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item48" isnull="true" iskey="true">
      <property name="Name">colPROC_TOTAL_EXPENSE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Total Expense</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_TOTAL_EXPENSE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item49" isnull="true" iskey="true">
      <property name="Name">colPROC_TOTAL_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Total Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_TOTAL_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item50" isnull="true" iskey="true">
      <property name="Name">colPROC_COST_PER_UNIT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Cost Per Unit</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_COST_PER_UNIT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="BackColor">221, 235, 247</property>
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
        <property name="BackColor">21, 101, 192</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 10pt, style=Bold</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item51" isnull="true" iskey="true">
      <property name="Name">colPROC_LEDGER_DETAILS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ledger Details</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_LEDGER_DETAILS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item52" isnull="true" iskey="true">
      <property name="Name">colPROC_STOCK_UNIT_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Stock Unit Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_STOCK_UNIT_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item53" isnull="true" iskey="true">
      <property name="Name">colPROC_KMT_BATCH</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Kmt Batch</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_KMT_BATCH</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item54" isnull="true" iskey="true">
      <property name="Name">colPROC_EXPIRY_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Expiry Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROC_EXPIRY_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item55" isnull="true" iskey="true">
      <property name="Name">colCSM_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item56" isnull="true" iskey="true">
      <property name="Name">colCSM_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item57" isnull="true" iskey="true">
      <property name="Name">colCSM_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item58" isnull="true" iskey="true">
      <property name="Name">colCSM_CREATED_BY</property>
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
      <property name="FieldName">CSM_CREATED_BY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item59" isnull="true" iskey="true">
      <property name="Name">colCSM_CREATED_TS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Created On</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_CREATED_TS</property>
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
    <property name="Item60" isnull="true" iskey="true">
      <property name="Name">colCSM_REMARKS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Header Remarks</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_REMARKS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
    <property name="Item61" isnull="true" iskey="true">
      <property name="Name">colCSM_POSTED_TS</property>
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
      <property name="FieldName">CSM_POSTED_TS</property>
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
    <property name="Item62" isnull="true" iskey="true">
      <property name="Name">colCSM_MODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Mode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_MODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item63" isnull="true" iskey="true">
      <property name="Name">colCSM_DOCUMENT_STATUS_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Document Status Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DOCUMENT_STATUS_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item64" isnull="true" iskey="true">
      <property name="Name">colCSM_REF1</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ref1</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_REF1</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item65" isnull="true" iskey="true">
      <property name="Name">colCSM_REF2</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ref2</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_REF2</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item66" isnull="true" iskey="true">
      <property name="Name">colCSM_REF1_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ref1 Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_REF1_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item67" isnull="true" iskey="true">
      <property name="Name">colCSM_REF2_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ref2 Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_REF2_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item68" isnull="true" iskey="true">
      <property name="Name">colCSM_PREV_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Prev Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_PREV_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item69" isnull="true" iskey="true">
      <property name="Name">colCSM_PREV_DOC_TYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Prev Doc Type</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_PREV_DOC_TYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item70" isnull="true" iskey="true">
      <property name="Name">colCSM_PREV_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Prev Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_PREV_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item71" isnull="true" iskey="true">
      <property name="Name">colCSM_DIVN_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Division</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DIVN_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item72" isnull="true" iskey="true">
      <property name="Name">colCSM_DEPT_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Dept Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_DEPT_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item73" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LETTER_TEXT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Letter Text</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LETTER_TEXT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item74" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL1</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label1</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL1</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item75" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL2</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label2</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL2</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item76" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL3</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label3</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL3</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item77" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL4</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label4</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL4</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item78" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL5</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label5</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL5</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item79" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL6</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label6</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL6</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item80" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL7</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label7</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL7</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item81" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL8</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label8</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL8</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item82" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL9</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label9</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL9</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item83" isnull="true" iskey="true">
      <property name="Name">colCSM_UD_LABEL10</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Ud Label10</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_UD_LABEL10</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item84" isnull="true" iskey="true">
      <property name="Name">colCSM_ATTACHMENT_COUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Attachment Count</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_ATTACHMENT_COUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item85" isnull="true" iskey="true">
      <property name="Name">colCSM_ATTACHMENT_TS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Attachment Ts</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CSM_ATTACHMENT_TS</property>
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
    <property name="Item86" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item87" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item88" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item89" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ITEM_CODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Item Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ITEM_CODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item90" isnull="true" iskey="true">
      <property name="Name">colPROCDET_GOOD_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Good Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_GOOD_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item91" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DAMAGE_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Damage Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DAMAGE_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item92" isnull="true" iskey="true">
      <property name="Name">colPROCDET_UNIT_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Unit Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_UNIT_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item93" isnull="true" iskey="true">
      <property name="Name">colPROCDET_REWORK_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Rework Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_REWORK_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item94" isnull="true" iskey="true">
      <property name="Name">colPROCDET_REWORK_CASTERS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Rework Casters</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_REWORK_CASTERS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item95" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DAMAGE_CASTERS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Damage Casters</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DAMAGE_CASTERS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item96" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PREVIOUS_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Previous Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PREVIOUS_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item97" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PREVIOUS_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Previous Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PREVIOUS_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item98" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PREVIOUS_DOCSRNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Previous Docsrno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PREVIOUS_DOCSRNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item99" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PREVIOUS_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Previous Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PREVIOUS_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item100" isnull="true" iskey="true">
      <property name="Name">colPROCDET_TROLLEY_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Trolley Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_TROLLEY_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item101" isnull="true" iskey="true">
      <property name="Name">colPROCDET_AFTER_DOC_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">After Doc Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_AFTER_DOC_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item102" isnull="true" iskey="true">
      <property name="Name">colPROCDET_LEAK_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Leak Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_LEAK_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item103" isnull="true" iskey="true">
      <property name="Name">colPROCDET_LINE_NUMBER</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Line Number</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_LINE_NUMBER</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item104" isnull="true" iskey="true">
      <property name="Name">colPROCDET_BATCH_DETAILS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Batch Details</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_BATCH_DETAILS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item105" isnull="true" iskey="true">
      <property name="Name">colPROCDET_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item106" isnull="true" iskey="true">
      <property name="Name">colPROCDET_MACHINE_NO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Machine No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_MACHINE_NO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item107" isnull="true" iskey="true">
      <property name="Name">colPROCDET_EMPLOYEE_TARGET</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Employee Target</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_EMPLOYEE_TARGET</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item108" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PLAN_DAYS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Plan Days</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PLAN_DAYS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item109" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PLANNING_CASTERS</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Planning Casters</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PLANNING_CASTERS</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item110" isnull="true" iskey="true">
      <property name="Name">colPROCDET_OUTPUT_NORM</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Output Norm</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_OUTPUT_NORM</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item111" isnull="true" iskey="true">
      <property name="Name">colPROCDET_MOULD_COUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Mould Count</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_MOULD_COUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item112" isnull="true" iskey="true">
      <property name="Name">colPROCDET_DOCDATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Docdate</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_DOCDATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item113" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_STOCK_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Stock Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_STOCK_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item114" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_STOCK_DESC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Stock Desc</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_STOCK_DESC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
    <property name="Item115" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_UNIT_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Unit Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_UNIT_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item116" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item117" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_SYSTEM_BATCH</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg System Batch</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_SYSTEM_BATCH</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item118" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_MAIN_PDO_BATCH</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Main Pdo Batch</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_MAIN_PDO_BATCH</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item119" isnull="true" iskey="true">
      <property name="Name">colPROCDET_FG_EXPIRY_BATCH</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Fg Expiry Batch</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_FG_EXPIRY_BATCH</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item120" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PDO_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdo Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PDO_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item121" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PDO_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdo Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PDO_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item122" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PDO_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdo Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PDO_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item123" isnull="true" iskey="true">
      <property name="Name">colPROCDET_PDO_DOCSRNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Pdo Docsrno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_PDO_DOCSRNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item124" isnull="true" iskey="true">
      <property name="Name">colPROCDET_CURRENT_PDO_FYCODE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Current Pdo Fycode</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_CURRENT_PDO_FYCODE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item125" isnull="true" iskey="true">
      <property name="Name">colPROCDET_CURRENT_PDO_DOCTYPE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Current Pdo Doctype</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_CURRENT_PDO_DOCTYPE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item126" isnull="true" iskey="true">
      <property name="Name">colPROCDET_CURRENT_PDO_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Current Pdo Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_CURRENT_PDO_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item127" isnull="true" iskey="true">
      <property name="Name">colPROCDET_CURRENT_PDO_DOCSRNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Current Pdo Docsrno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_CURRENT_PDO_DOCSRNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item128" isnull="true" iskey="true">
      <property name="Name">colPROCDET_RATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Rate</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_RATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item129" isnull="true" iskey="true">
      <property name="Name">colPROCDET_AMOUNT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Amount</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_AMOUNT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item130" isnull="true" iskey="true">
      <property name="Name">colPROCDET_YIELD_PERC</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Yield Perc</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_YIELD_PERC</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item131" isnull="true" iskey="true">
      <property name="Name">colPROCDET_LOC_DOCNO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Loc Docno</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_LOC_DOCNO</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">95</property>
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
    <property name="Item132" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ETP_FROM_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Etp From Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ETP_FROM_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item133" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ETP_TO_DATE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Etp To Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ETP_TO_DATE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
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
    <property name="Item134" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ETP_TOTAL_EXPENSE</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Etp Total Expense</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ETP_TOTAL_EXPENSE</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item135" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ETP_TOTAL_QTY</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Etp Total Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ETP_TOTAL_QTY</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item136" isnull="true" iskey="true">
      <property name="Name">colPROCDET_ETP_COST_PER_UNIT</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Etp Cost Per Unit</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PROCDET_ETP_COST_PER_UNIT</property>
      <property name="ColumnEditName" />
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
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
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="GroupFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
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
  <property name="GroupSummary" iskey="true" value="1">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colPROC_DOCNO</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">PROC_DOCNO</property>
      <property name="SummaryType">Count</property>
      <property name="DisplayFormat">{0:##,###}</property>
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
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '1', 'CSM_ATTACHMENT_COUNT', 'Attachment Count', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -84, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '2', 'CSM_ATTACHMENT_TS', 'Attachment Ts', '125', 999, 'dd/MM/yyyy HH:mm', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -85, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '3', 'CSM_CREATED_BY', 'Created By', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -58, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '4', 'CSM_CREATED_TS', 'Created On', '125', 999, 'dd/MM/yyyy HH:mm', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -59, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '5', 'CSM_DEPT_DOCNO', 'Dept Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -72, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '6', 'CSM_DIVN_DOCNO', 'Division', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -71, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '7', 'CSM_DOCDATE', 'Doc Date', '80', 1, 'dd/MM/yyyy', 'Near', 1, '-16777216', '-1904678', 9, 0, 'Tahoma', -2, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '8', 'CSM_DOCNO', 'Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -57, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '9', 'CSM_DOCTYPE', 'Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -56, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '10', 'CSM_DOCUMENT_STATUS_DOCNO', 'Document Status Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -63, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '11', 'CSM_FYCODE', 'Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -55, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '12', 'CSM_MODE', 'Mode', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -62, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '13', 'CSM_POSTED_BY', 'Posted By', '95', 8, '{string}', 'Near', 1, '-16777216', '-1904678', 9, 0, 'Tahoma', -9, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '14', 'CSM_POSTED_TS', 'Posted On', '125', 999, 'dd/MM/yyyy HH:mm', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -61, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '15', 'CSM_PREV_DOCNO', 'Prev Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -68, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '16', 'CSM_PREV_DOC_TYPE', 'Prev Doc Type', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -69, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '17', 'CSM_PREV_FYCODE', 'Prev Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -70, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '18', 'CSM_REF1', 'Ref1', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -64, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '19', 'CSM_REF1_DATE', 'Ref1 Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -66, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '20', 'CSM_REF2', 'Ref2', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -65, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '21', 'CSM_REF2_DATE', 'Ref2 Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -67, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '22', 'CSM_REMARKS', 'Header Remarks', '200', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -60, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '23', 'CSM_UD_LABEL1', 'Ud Label1', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -74, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '24', 'CSM_UD_LABEL10', 'Ud Label10', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -83, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '25', 'CSM_UD_LABEL2', 'Ud Label2', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -75, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '26', 'CSM_UD_LABEL3', 'Ud Label3', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -76, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '27', 'CSM_UD_LABEL4', 'Ud Label4', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -77, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '28', 'CSM_UD_LABEL5', 'Ud Label5', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -78, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '29', 'CSM_UD_LABEL6', 'Ud Label6', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -79, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '30', 'CSM_UD_LABEL7', 'Ud Label7', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -80, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '31', 'CSM_UD_LABEL8', 'Ud Label8', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -81, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '32', 'CSM_UD_LABEL9', 'Ud Label9', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -82, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '33', 'CSM_UD_LETTER_TEXT', 'Ud Letter Text', '95', 999, '{string}', 'Near', 0, '-16777216', '-1904678', 9, 0, 'Tahoma', -73, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-1904678', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '34', 'PROCDET_AFTER_DOC_QTY', 'After Doc Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -101, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '35', 'PROCDET_AMOUNT', 'Amount', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -129, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '36', 'PROCDET_BATCH_DETAILS', 'Batch Details', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -104, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '37', 'PROCDET_CURRENT_PDO_DOCNO', 'Current Pdo Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -126, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '38', 'PROCDET_CURRENT_PDO_DOCSRNO', 'Current Pdo Docsrno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -127, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '39', 'PROCDET_CURRENT_PDO_DOCTYPE', 'Current Pdo Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -125, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '40', 'PROCDET_CURRENT_PDO_FYCODE', 'Current Pdo Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -124, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '41', 'PROCDET_DAMAGE_CASTERS', 'Damage Casters', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -95, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '42', 'PROCDET_DAMAGE_QTY', 'Damage Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -91, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '43', 'PROCDET_DOCDATE', 'Docdate', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -112, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '44', 'PROCDET_DOCNO', 'Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -88, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '45', 'PROCDET_DOCSRNO', 'Sr No', '95', 4, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -5, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '46', 'PROCDET_DOCTYPE', 'Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -87, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '47', 'PROCDET_EMPLOYEE_TARGET', 'Employee Target', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -107, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '48', 'PROCDET_ETP_COST_PER_UNIT', 'Etp Cost Per Unit', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -136, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '49', 'PROCDET_ETP_FROM_DATE', 'Etp From Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -132, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '50', 'PROCDET_ETP_TOTAL_EXPENSE', 'Etp Total Expense', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -134, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '51', 'PROCDET_ETP_TOTAL_QTY', 'Etp Total Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -135, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '52', 'PROCDET_ETP_TO_DATE', 'Etp To Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -133, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '53', 'PROCDET_FG_EXPIRY_BATCH', 'Fg Expiry Batch', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -119, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '54', 'PROCDET_FG_MAIN_PDO_BATCH', 'Fg Main Pdo Batch', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -118, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '55', 'PROCDET_FG_QTY', 'Fg Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -116, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '56', 'PROCDET_FG_STOCK_DESC', 'Fg Stock Desc', '200', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -114, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '57', 'PROCDET_FG_STOCK_DOCNO', 'Fg Stock Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -113, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '58', 'PROCDET_FG_SYSTEM_BATCH', 'Fg System Batch', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -117, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '59', 'PROCDET_FG_UNIT_DOCNO', 'Fg Unit Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -115, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '60', 'PROCDET_FYCODE', 'Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -86, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '61', 'PROCDET_GOOD_QTY', 'Good Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -90, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '62', 'PROCDET_ITEM_CODE', 'Item Code', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -89, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '63', 'PROCDET_ITEM_DESC', 'Machine', '200', 5, '{string}', 'Near', 1, '-16777216', '-5161', 9, 1, 'Tahoma', -6, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '64', 'PROCDET_LEAK_QTY', 'Leak Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -102, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '65', 'PROCDET_LINE_NUMBER', 'Line Number', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -103, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '66', 'PROCDET_LOC_DOCNO', 'Loc Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -131, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '67', 'PROCDET_MACHINE_NO', 'Machine No', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -106, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '68', 'PROCDET_MOULD_COUNT', 'Mould Count', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -111, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '69', 'PROCDET_OUTPUT_NORM', 'Output Norm', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -110, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '70', 'PROCDET_PDO_DOCNO', 'Pdo Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -122, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '71', 'PROCDET_PDO_DOCSRNO', 'Pdo Docsrno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -123, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '72', 'PROCDET_PDO_DOCTYPE', 'Pdo Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -121, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '73', 'PROCDET_PDO_FYCODE', 'Pdo Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -120, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '74', 'PROCDET_PLANNING_CASTERS', 'Planning Casters', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -109, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '75', 'PROCDET_PLAN_DAYS', 'Plan Days', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -108, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '76', 'PROCDET_PREVIOUS_DOCNO', 'Previous Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -97, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '77', 'PROCDET_PREVIOUS_DOCSRNO', 'Previous Docsrno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -98, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '78', 'PROCDET_PREVIOUS_DOCTYPE', 'Previous Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -96, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '79', 'PROCDET_PREVIOUS_FYCODE', 'Previous Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -99, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '80', 'PROCDET_QTY', 'Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -105, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '81', 'PROCDET_RATE', 'Rate', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -128, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '82', 'PROCDET_REASON', 'Assigned User Code', '95', 6, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -7, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '83', 'PROCDET_REMARKS', 'Assigned User Name', '200', 7, '{string}', 'Near', 1, '-16777216', '-5161', 9, 0, 'Tahoma', -8, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '84', 'PROCDET_REWORK_CASTERS', 'Rework Casters', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -94, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '85', 'PROCDET_REWORK_QTY', 'Rework Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -93, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '86', 'PROCDET_TROLLEY_DOCNO', 'Trolley Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -100, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '87', 'PROCDET_UNIT_DOCNO', 'Unit Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -92, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '88', 'PROCDET_YIELD_PERC', 'Yield Perc', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-5161', 9, 0, 'Tahoma', -130, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-5161', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '89', 'PROC_AMOUNT', 'Amount', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -44, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '90', 'PROC_BATCH_DETAILS', 'Batch Details', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -35, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '91', 'PROC_BATCH_DETAILS2', 'Batch Details2', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -36, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '92', 'PROC_COOLING_DURATION', 'Cooling Duration', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -27, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '93', 'PROC_COST_PER_UNIT', 'Cost Per Unit', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -50, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '94', 'PROC_DOCNO', 'Doc No', '95', 0, '{string}', 'Near', 1, '-16777216', '-2233353', 9, 1, 'Tahoma', -1, 1, NULL, NULL, 2, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '95', 'PROC_DOCTYPE', 'Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -11, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '96', 'PROC_EMP_DOCNO', 'From Person', '95', 2, '{string}', 'Near', 1, '-16777216', '-2233353', 9, 1, 'Tahoma', -3, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '97', 'PROC_EXPIRY_DATE', 'Expiry Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -54, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '98', 'PROC_FIRING_DOCNO', 'Firing Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -15, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '99', 'PROC_FIRING_END_TIME', 'Firing End Time', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -29, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '100', 'PROC_FIRING_NUMBER', 'Firing Number', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -22, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '101', 'PROC_FIRING_START_TIME', 'Firing Start Time', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -28, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '102', 'PROC_FIRING_WEIGHT', 'Firing Weight', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -30, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '103', 'PROC_FROM_DATE', 'From Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -46, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '104', 'PROC_FYCODE', 'Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -10, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '105', 'PROC_GAS_UNIT_DOCNO', 'Gas Unit Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -16, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '106', 'PROC_GAS_UNIT_PER_KG', 'Gas Unit Per Kg', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -31, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '107', 'PROC_INSPECTION_DATE', 'Inspection Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -23, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '108', 'PROC_INSPECTOR', 'Inspector', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -24, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '109', 'PROC_KILN_DOCNO', 'Kiln Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -14, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '110', 'PROC_KMT_BATCH', 'Kmt Batch', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -53, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '111', 'PROC_LEDGER_DETAILS', 'Ledger Details', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -51, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '112', 'PROC_LOADING_EMP_DOCNO', 'Loading Emp Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -19, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '113', 'PROC_LOADING_MAN_HOURS', 'Loading Man Hours', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -18, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '114', 'PROC_MACHINE_DOCNO', 'Machine', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -12, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '115', 'PROC_MAIN_BATCH_DOCNO', 'Main Batch Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -32, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '116', 'PROC_OPENING_DATE', 'Opening Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -26, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '117', 'PROC_OPENING_TIME', 'Opening Time', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -25, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '118', 'PROC_OPERATOR_DOCNO', 'To Person', '95', 3, '{string}', 'Near', 1, '-16777216', '-2233353', 9, 1, 'Tahoma', -4, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '119', 'PROC_PDV_DOCNO', 'Pdv Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -39, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '120', 'PROC_PDV_DOCTYPE', 'Pdv Doctype', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -38, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '121', 'PROC_PDV_FYCODE', 'Pdv Fycode', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -37, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '122', 'PROC_PRODUCTION_PROCESS', 'Production Process', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -33, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '123', 'PROC_PRODUCTION_PROCESS_DESC', 'Production Process Desc', '200', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -34, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '124', 'PROC_PROGRAM_DOCNO', 'Program Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -17, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '125', 'PROC_QTY', 'Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -21, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '126', 'PROC_RATE', 'Rate', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -43, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '127', 'PROC_REMARKS', 'Process Remarks', '200', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -20, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '128', 'PROC_STOCK_DESC', 'Stock Desc', '200', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -41, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '129', 'PROC_STOCK_DOCNO', 'Stock Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -40, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '130', 'PROC_STOCK_UNIT', 'Stock Unit', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -42, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '131', 'PROC_STOCK_UNIT_DOCNO', 'Stock Unit Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -52, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '132', 'PROC_TOTAL_EXPENSE', 'Total Expense', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -48, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '133', 'PROC_TOTAL_QTY', 'Total Qty', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -49, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '134', 'PROC_TO_DATE', 'To Date', '80', 999, 'dd/MM/yyyy', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -47, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'DateEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '135', 'PROC_TROLLEY_DOCNO', 'Trolley Docno', '95', 999, '{string}', 'Near', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -13, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '136', 'PROC_YIELD_PERC', 'Yield Perc', '85', 999, '#,##0.000', 'Far', 0, '-16777216', '-2233353', 9, 0, 'Tahoma', -45, 1, NULL, NULL, 0, 1, '-1', 'Tahoma', 10, 'Center', 1, '-16777216', '-2233353', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
 UPDATE LASTNO_MASTER 
     SET  LASTNO_LASTNO = LastNo  
     FROM ( SELECT MAX(CAST(DML_DOCNO AS INT)) AS LastNo 
      FROM DOCUMENT_LAYOUT  
      where ISNUMERIC(DML_DOCNO) = 1 )aa 
    where LASTNO_DOCNO ='DML'
