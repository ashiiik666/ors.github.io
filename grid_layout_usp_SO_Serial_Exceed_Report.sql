declare @intLastno  nvarchar(20) 
select @intLastno = LASTNO_LASTNO from LASTNO_MASTER  where LASTNO_DOCTYPE ='DML'
DELETE FROM DOCUMENT_LAYOUT WHERE DML_DOC_DOCTYPE = 'SO21' AND DML_MODULE_NAME = 'usp_SO_Serial_Exceed_Report' AND DML_GRID_NAME = 'gridSearch'
INSERT INTO DOCUMENT_LAYOUT (DML_DOCTYPE, DML_DOCNO, DML_DOCDATE, DML_DOC_DOCTYPE, DML_MODULE_NAME, DML_KEY, DML_DESCRIPTION, DML_IS_DEFAULT, DML_CREATED_BY, DML_CREATED_TS, DML_GRID_NAME, DML_GRIDLINES, DML_ROWHEIGHT, DML_USER_DOCNOS, DML_ROLE_DOCNOS, DML_IS_LIST, DML_FIRST_IN_GROUP, DML_SHOW_MODE, DML_LOCAL_ONLY, DML_ROW_FILTERING, DML_OTHER_OPTIONS, DML_OTHER_OPTIONS1, DML_OTHER_OPTIONS2, DML_UD_LABLE1, DML_UD_LABLE2, DML_UD_LABLE3, DML_UD_LABLE4, DML_UD_LABLE5, DML_DESCRIPTION_AR, DML_HEADER_HEIGHT, DML_ENABLE_ALTERNATE_ROW_COLOR, DML_HEADER_ROW_BGCOLOR, DML_ALTERNATE_ROW_BGCOLOR1, DML_ALTERNATE_ROW_BGCOLOR2, DML_GRID_THEME, DML_APPREANCE_XML, DML_LAST_FOLLOWUP_TEXT, DML_NEXT_FOLLOWUP_TS, DML_LAST_FOLLOWUP_DONE_TS, DML_FOLLOWUP_COUNT, DML_ATTACHMENT_COUNT, DML_ATTACHMENT_TS, DML_GRID_SETTINGS, DML_GLOBAL_CHANGE_APPLIED, DML_TABLE_NAME, DML_TABLE_PREFIX, DML_LAYOUT_JSON, DML_HEADER_ROW_BGCOLOR1, DMLDET_MORE_OPTIONS, DML_COL3, DML_COL4, DMLDET_HEADER_FORMATTING, DML_MORE_OPTIONS)   VALUES ('DML', @intLastno +1, 'Dec 17 2026  3:51PM', 'SO21', 'usp_SO_Serial_Exceed_Report', 'A91DDAFC-4C2F-4CAF-867A-32177C0702A7', 'DEFAULT', 0, 'ashwin.facts', 'Dec 17 2026  3:52PM', 'gridSearch', 0, 22, NULL, NULL, 1, 0, 1, 1, 0, 0, 1, 8327, '', 'False', '', '', '', NULL, 25, NULL, '-986896', '-1', '-657931', '', '<XtraSerializer version="1.0" application="View">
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
      <property name="BackColor">WhiteSmoke</property>
    </property>
    <property name="EvenRow" iskey="true" value="EvenRow">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseBackColor">true</property>
      </property>
      <property name="BackColor">White</property>
    </property>
    <property name="HeaderPanel" iskey="true" value="HeaderPanel">
      <property name="Options" isnull="true" iskey="true">
        <property name="UseBackColor">true</property>
      </property>
      <property name="BackColor">240, 240, 240</property>
    </property>
  </property>
  <property name="OptionsBehavior" isnull="true" iskey="true">
    <property name="EditingMode">EditFormInplace</property>
    <property name="AllowDeleteRows">False</property>
    <property name="AllowAddRows">False</property>
  </property>
  <property name="OptionsView" isnull="true" iskey="true">
    <property name="ColumnAutoWidth">false</property>
    <property name="ShowAutoFilterRow">true</property>
    <property name="ShowGroupedColumns">true</property>
    <property name="ShowFooter">true</property>
    <property name="ShowHorizontalLines">True</property>
    <property name="ShowVerticalLines">True</property>
    <property name="ShowIndicator">false</property>
    <property name="EnableAppearanceOddRow">true</property>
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
  <property name="Columns" iskey="true" value="33">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Name">colSELECTION</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">true</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">false</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption"> </property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SELECTION</property>
      <property name="ColumnEditName">repositoryItemCheckEdit1</property>
      <property name="VisibleIndex">0</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">50</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">##,###</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">SELECTION</property>
          <property name="SummaryType">Count</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:##,###}</property>
        </property>
      </property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="Name">colFyCode</property>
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
      <property name="FieldName">FyCode</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">1</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">50</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item3" isnull="true" iskey="true">
      <property name="Name">colDocType</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Doc Type</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">DocType</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">2</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">70</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item4" isnull="true" iskey="true">
      <property name="Name">colDocNo</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">DocNo</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">3</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item5" isnull="true" iskey="true">
      <property name="Name">colDocDate</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">DocDate</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">4</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">85</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">DateTime</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item6" isnull="true" iskey="true">
      <property name="Name">colCustomerCode</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Party Code</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">CustomerCode</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">5</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">90</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item7" isnull="true" iskey="true">
      <property name="Name">colCustomerName</property>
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
      <property name="FieldName">CustomerName</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">6</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">220</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item8" isnull="true" iskey="true">
      <property name="Name">colPoNo</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">PO No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">PoNo</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">7</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">110</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item9" isnull="true" iskey="true">
      <property name="Name">colBranch</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Branch</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">Branch</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">8</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">70</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item10" isnull="true" iskey="true">
      <property name="Name">colSrNo</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Sr</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SrNo</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">9</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">40</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">##,###</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item11" isnull="true" iskey="true">
      <property name="Name">colItemCode</property>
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
      <property name="FieldName">ItemCode</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">10</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">90</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item12" isnull="true" iskey="true">
      <property name="Name">colItemDescription</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Item Description</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">ItemDescription</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">11</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">240</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item13" isnull="true" iskey="true">
      <property name="Name">colUnit</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Unit</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">Unit</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">12</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">50</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item14" isnull="true" iskey="true">
      <property name="Name">colSerialNo</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Serial No</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SerialNo</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">13</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">130</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item15" isnull="true" iskey="true">
      <property name="Name">colAssetDescription</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Asset Description</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">AssetDescription</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">14</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">220</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item16" isnull="true" iskey="true">
      <property name="Name">colSoQty</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoQty</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">15</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">70</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">SoQty</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item17" isnull="true" iskey="true">
      <property name="Name">colSoRate</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Rate</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoRate</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">16</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item18" isnull="true" iskey="true">
      <property name="Name">colSoLineValue</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Line Value</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoLineValue</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">17</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">SoLineValue</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item19" isnull="true" iskey="true">
      <property name="Name">colInvoicedQty</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Invoiced Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">InvoicedQty</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">18</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">InvoicedQty</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item20" isnull="true" iskey="true">
      <property name="Name">colInvoicedValue</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Invoiced Value</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">InvoicedValue</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">19</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">InvoicedValue</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item21" isnull="true" iskey="true">
      <property name="Name">colBalanceQty</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Balance Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">BalanceQty</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">20</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">BalanceQty</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item22" isnull="true" iskey="true">
      <property name="Name">colBalanceValue</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Balance Value</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">BalanceValue</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">21</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">BalanceValue</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item23" isnull="true" iskey="true">
      <property name="Name">colExcessQty</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Excess Qty</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">ExcessQty</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">22</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">80</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">ExcessQty</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item24" isnull="true" iskey="true">
      <property name="Name">colExcessValue</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Excess Value</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">ExcessValue</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">23</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
      <property name="Summary" iskey="true" value="1">
        <property name="Item1" isnull="true" iskey="true">
          <property name="Tag" isnull="true" />
          <property name="FieldName">ExcessValue</property>
          <property name="SummaryType">Sum</property>
          <property name="Mode">AllRows</property>
          <property name="DisplayFormat">{0:#,##0.000}</property>
        </property>
      </property>
    </property>
    <property name="Item25" isnull="true" iskey="true">
      <property name="Name">colLineStatus</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Line Status</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">LineStatus</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">24</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">110</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item26" isnull="true" iskey="true">
      <property name="Name">colSoTotalValue</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Total Value</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoTotalValue</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">25</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">110</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item27" isnull="true" iskey="true">
      <property name="Name">colSoTotalInvoiced</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Total Invoiced</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoTotalInvoiced</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">26</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">110</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item28" isnull="true" iskey="true">
      <property name="Name">colSoBalance</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Balance</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoBalance</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">27</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">#,##0.000</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item29" isnull="true" iskey="true">
      <property name="Name">colSoStatus</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">SO Status</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SoStatus</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">28</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item30" isnull="true" iskey="true">
      <property name="Name">colInvoiceCount</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Invoice Count</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">InvoiceCount</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">29</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">70</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">##,###</property>
        <property name="FormatType">Numeric</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item31" isnull="true" iskey="true">
      <property name="Name">colInvoiceNos</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Invoice Nos</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">InvoiceNos</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">30</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">160</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item32" isnull="true" iskey="true">
      <property name="Name">colFirstInvoiceDate</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">First Invoice Date</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">FirstInvoiceDate</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">31</property>
      <property name="Visible">true</property>
      <property name="SortMode">Value</property>
      <property name="Width">100</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Near</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">dd/MM/yyyy</property>
        <property name="FormatType">DateTime</property>
      </property>
      <property name="MinWidth">20</property>
      <property name="MaxWidth">0</property>
      <property name="UnboundDataTypeName" />
    </property>
    <property name="Item33" isnull="true" iskey="true">
      <property name="Name">colSERIAL_NO</property>
      <property name="OptionsColumn" isnull="true" iskey="true">
        <property name="AllowEdit">false</property>
        <property name="AllowGroup">True</property>
        <property name="AllowSort">True</property>
        <property name="ReadOnly">true</property>
      </property>
      <property name="OptionsFilter" isnull="true" iskey="true">
        <property name="AutoFilterCondition">Contains</property>
      </property>
      <property name="Caption">Serial No.</property>
      <property name="ImageAlignment">Near</property>
      <property name="ImageIndex">-1</property>
      <property name="FieldName">SERIAL_NO</property>
      <property name="ColumnEditName"></property>
      <property name="VisibleIndex">-1</property>
      <property name="Visible">false</property>
      <property name="SortMode">Value</property>
      <property name="Width">0</property>
      <property name="AppearanceCell" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Far</property>
        </property>
        <property name="Font">Tahoma, 8pt</property>
      </property>
      <property name="AppearanceHeader" isnull="true" iskey="true">
        <property name="Options" isnull="true" iskey="true">
          <property name="UseForeColor">true</property>
          <property name="UseTextOptions">true</property>
          <property name="UseFont">true</property>
        </property>
        <property name="ForeColor">0, 0, 0</property>
        <property name="TextOptions" isnull="true" iskey="true">
          <property name="HAlignment">Center</property>
        </property>
        <property name="Font">Tahoma, 9pt</property>
      </property>
      <property name="DisplayFormat" isnull="true" iskey="true">
        <property name="FormatString">##,###</property>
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
  <property name="GroupSummary" iskey="true" value="9">
    <property name="Item1" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colSELECTION</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">SELECTION</property>
      <property name="SummaryType">Count</property>
      <property name="DisplayFormat">{0:##,###}</property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colSoQty</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">SoQty</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item3" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colSoLineValue</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">SoLineValue</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item4" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colInvoicedQty</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">InvoicedQty</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item5" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colInvoicedValue</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">InvoicedValue</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item6" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colBalanceQty</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">BalanceQty</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item7" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colBalanceValue</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">BalanceValue</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item8" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colExcessQty</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">ExcessQty</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
    <property name="Item9" isnull="true" iskey="true">
      <property name="Mode">AllRows</property>
      <property name="ShowInGroupColumnFooterName">colExcessValue</property>
      <property name="Tag" isnull="true" />
      <property name="FieldName">ExcessValue</property>
      <property name="SummaryType">Sum</property>
      <property name="DisplayFormat">{0:#,##0.000}</property>
    </property>
  </property>
  <property name="ActiveFilterString" />
  <property name="FormatRules" iskey="true" value="2">
    <property name="Item1" isnull="true" iskey="true">
      <property name="ApplyToRow">true</property>
      <property name="Name">Format0</property>
      <property name="Enabled">true</property>
      <property name="RuleType">#FormatConditionRuleExpression</property>
      <property name="Rule" isnull="true" iskey="true">
        <property name="Expression">[LineStatus] = ''EXCEEDED'' Or [SoStatus] = ''EXCEEDED''</property>
        <property name="Appearance" isnull="true" iskey="true">
          <property name="Options" isnull="true" iskey="true">
            <property name="HighPriority">true</property>
            <property name="UseForeColor">true</property>
            <property name="UseFont">true</property>
          </property>
          <property name="ForeColor">Red</property>
          <property name="Font">Tahoma, 9pt</property>
        </property>
      </property>
    </property>
    <property name="Item2" isnull="true" iskey="true">
      <property name="ApplyToRow">true</property>
      <property name="Name">Format1</property>
      <property name="Enabled">true</property>
      <property name="RuleType">#FormatConditionRuleExpression</property>
      <property name="Rule" isnull="true" iskey="true">
        <property name="Expression">[LineStatus] = ''NOT INVOICED''</property>
        <property name="Appearance" isnull="true" iskey="true">
          <property name="Options" isnull="true" iskey="true">
            <property name="HighPriority">true</property>
            <property name="UseForeColor">true</property>
            <property name="UseFont">true</property>
          </property>
          <property name="ForeColor">Gray</property>
          <property name="Font">Tahoma, 9pt</property>
        </property>
      </property>
    </property>
  </property>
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
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '1', 'SELECTION', '', '50', 0, '##,###', 'Far', 1, '-16777216', '-986896', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 2, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-986896', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'CheckEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '2', 'FyCode', 'FY', '50', 1, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '3', 'DocType', 'Doc Type', '70', 2, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '4', 'DocNo', 'SO No', '80', 3, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '5', 'DocDate', 'SO Date', '85', 4, 'dd/MM/yyyy', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '6', 'CustomerCode', 'Party Code', '90', 5, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '7', 'CustomerName', 'Party Name', '220', 6, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '8', 'PoNo', 'PO No', '110', 7, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '9', 'Branch', 'Branch', '70', 8, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '10', 'SrNo', 'Sr', '40', 9, '##,###', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '11', 'ItemCode', 'Item Code', '90', 10, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '12', 'ItemDescription', 'Item Description', '240', 11, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '13', 'Unit', 'Unit', '50', 12, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '14', 'SerialNo', 'Serial No', '130', 13, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '15', 'AssetDescription', 'Asset Description', '220', 14, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '16', 'SoQty', 'SO Qty', '70', 15, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '17', 'SoRate', 'SO Rate', '80', 16, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '18', 'SoLineValue', 'SO Line Value', '100', 17, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '19', 'InvoicedQty', 'Invoiced Qty', '80', 18, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '20', 'InvoicedValue', 'Invoiced Value', '100', 19, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '21', 'BalanceQty', 'Balance Qty', '80', 20, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '22', 'BalanceValue', 'Balance Value', '100', 21, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '23', 'ExcessQty', 'Excess Qty', '80', 22, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '24', 'ExcessValue', 'Excess Value', '100', 23, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 1, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '25', 'LineStatus', 'Line Status', '110', 24, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '26', 'SoTotalValue', 'SO Total Value', '110', 25, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '27', 'SoTotalInvoiced', 'SO Total Invoiced', '110', 26, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '28', 'SoBalance', 'SO Balance', '100', 27, '#,##0.000', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '29', 'SoStatus', 'SO Status', '100', 28, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '30', 'InvoiceCount', 'Invoice Count', '70', 29, '##,###', 'Far', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '31', 'InvoiceNos', 'Invoice Nos', '160', 30, '{string}', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '32', 'FirstInvoiceDate', 'First Invoice Date', '100', 31, 'dd/MM/yyyy', 'Near', 1, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
INSERT INTO DOCUMENT_LAYOUT_DETAILS (DMLDET_DOCNO, DMLDET_DOCTYPE, DMLDET_DOCSRNO, DMLDET_COLUMN_NAME, DMLDET_COLUMN_CAPTION, DMLDET_COLUMN_WIDTH, DMLDET_COLUMN_POSITION, DMLDET_COLUMN_FORMAT, DMLDET_COLUMN_ALIGNMENT, DMLDET_COLUMN_VISIBLE, DMLDET_COLUMN_COLOR, DMLDET_COLUMN_BGCOLOR, DMLDET_COLUMN_SIZE, DMLDET_COLUMN_BOLD, DMLDET_COLUMN_FONT, DMLDET_COLUMN_SORT, DMLDET_COLUMN_MOVEABLE, DMLDET_COLUMN_FILTERING, DMLDET_COLUMN_SUMMARISE, DMLDET_COLUMN_SUMMARY_TYPE, DMLDET_COLUMN_GROUPING, DMLDET_COLUMN_HEADER_COLOR, DMLDET_COLUMN_HEADER_FONT, DMLDET_COLUMN_HEADER_SIZE, DMLDET_COLUMN_HEADER_ALIGNMENT, DMLDET_COLUMN_HEADER_BOLD, DMLDET_COLUMN_ROW_COLOR, DMLDET_COLUMN_ROW_BGCOLOR, DMLDET_COLUMN_ROW_FILTEROPERATOR, DMLDET_COLUMN_ROW_FILTERVALUE, DMLDET_COLUMN_CAPTION_AR, DMLDET_CONDITIONALFILTER_OPERATOR, DMLDET_CONDITIONALFILTER_VALUE, DMLDET_SCHEMA_XML, DMLDET_APPEARENCE_XML, DMLDET_STACK_HEADER_TEXT, DMLDET_MORE_OPTIONS, DMLDET_COLUMN_CONTROL_TYPE, DMLDET_OE_NAME, DMLDET_DDL_FLAG, DMLDET_COLLECTION_OE, DMLDET_DEFAULT_VALUE, DMLDET_ID, DMLDET_PARENT_ID, DMLDET_ROW, DMLDET_COLUMN, DMLDET_ROW_SPAN, DMLDET_COLUMN_SPAN, DMLDET_HEADER_FORMATTING, DMLDET_CELL_FORMATTING, DMLDET_COLUMN_WIDTH_WEB)   VALUES (@intLastno +1, 'DML', '33', 'SERIAL_NO', 'Serial No.', '0', 32, '##,###', 'Far', 0, '-16777216', '-1', 8, 0, 'Tahoma', -1, 1, NULL, NULL, 0, 1, '-16777216', 'Tahoma', 9, 'Center', 0, '-16777216', '-1', NULL, NULL, NULL, '', '', NULL, NULL, '', NULL, 'TextEdit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL)
 UPDATE LASTNO_MASTER 
     SET  LASTNO_LASTNO = LastNo  
     FROM ( SELECT MAX(CAST(DML_DOCNO AS INT)) AS LastNo 
      FROM DOCUMENT_LAYOUT  
      where ISNUMERIC(DML_DOCNO) = 1 )aa 
    where LASTNO_DOCNO ='DML'
