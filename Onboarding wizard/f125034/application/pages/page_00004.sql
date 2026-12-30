prompt --application/pages/page_00004
begin
--   Manifest
--     PAGE: 00004
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>125034
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Assets & Review'
,p_alias=>'ASSETS-REVIEW'
,p_step_title=>'Assets & Review'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222021400Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26159452263388024809)
,p_plug_name=>'Assets & Review'
,p_static_id=>'assets-review'
,p_region_template_options=>'#DEFAULT#:t-Wizard--hideStepsXSmall'
,p_plug_template=>2122476658388192306
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(26159444278492024760)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2013576783942995303
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221164049Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26159452390428024809)
,p_plug_name=>'Assets & Review'
,p_static_id=>'assets-review-2'
,p_parent_plug_id=>wwv_flow_imp.id(26159452263388024809)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_new_grid_row=>false
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221164049Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26165071078845837930)
,p_plug_name=>'Asset lines'
,p_static_id=>'new'
,p_parent_plug_id=>wwv_flow_imp.id(26159452390428024809)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT seq_id, c001 AS asset_type, n001 AS qty, d001 AS needed_by',
'  FROM apex_collections WHERE collection_name = ''ONBOARDING_ASSETS'''))
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261221164049Z')
,p_updated_on=>wwv_flow_imp.dz('20261222015103Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072752702837947)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261221171000Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072877097837948)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261221171000Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072220655837942)
,p_name=>'ASSET_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ASSET_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Asset Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261222015008Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072446048837944)
,p_name=>'NEEDED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NEEDED_BY'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Needed By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_format_mask=>'DD-MON-YYYY'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261222015031Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072380371837943)
,p_name=>'QTY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'QTY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Qty'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>50
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261221171000Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(26165072157468837941)
,p_name=>'SEQ_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SEQ_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Seq Id'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261221171232Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(26165072094173837940)
,p_internal_uid=>26165072094173837940
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_toolbar_buttons=>'SEARCH_COLUMN:SEARCH_FIELD:ACTIONS_MENU:RESET'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261222015103Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(26171119895005500587)
,p_interactive_grid_id=>wwv_flow_imp.id(26165072094173837940)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261221171000Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(26171119918008500587)
,p_report_id=>wwv_flow_imp.id(26171119895005500587)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26171120494817500589)
,p_view_id=>wwv_flow_imp.id(26171119918008500587)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(26165072157468837941)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26171121383235500591)
,p_view_id=>wwv_flow_imp.id(26171119918008500587)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(26165072220655837942)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26171122284279500593)
,p_view_id=>wwv_flow_imp.id(26171119918008500587)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(26165072380371837943)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26171123168589500595)
,p_view_id=>wwv_flow_imp.id(26171119918008500587)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(26165072446048837944)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(26171267905007520723)
,p_view_id=>wwv_flow_imp.id(26171119918008500587)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(26165072752702837947)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159453756008024811)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26159452263388024809)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221164049Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159453839707024811)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26159452263388024809)
,p_button_name=>'FINISH'
,p_static_id=>'finish'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Finish'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221164049Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159453945161024811)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(26159452263388024809)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-chevron-left'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221164049Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26159454749111024811)
,p_branch_action=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(26159453945161024811)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26159455450311024812)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(26159453839707024811)
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(26165071611947837936)
,p_validation_name=>'Validation before finish'
,p_static_id=>'new'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_cnt NUMBER;',
'  l_found BOOLEAN := FALSE;',
'BEGIN',
'  FOR r IN (SELECT c001, c002, n001, d001',
'              FROM apex_collections',
'             WHERE collection_name = ''ONBOARDING_STAGING''',
'               AND seq_id = 1) LOOP',
'    l_found := TRUE;',
'    IF r.c001 IS NULL OR r.c002 IS NULL THEN',
'      RETURN ''Personal details are incomplete (step 1).'';',
'    END IF;',
'    IF r.n001 IS NULL OR r.d001 IS NULL THEN',
'      RETURN ''Department and start date are required (step 2).'';',
'    END IF;',
'    IF r.d001 < TRUNC(SYSDATE) THEN',
'      RETURN ''Start date cannot be in the past.'';',
'    END IF;',
'    SELECT COUNT(*) INTO l_cnt FROM onb_employee WHERE email = r.c002;',
'    IF l_cnt > 0 THEN',
'      RETURN ''An employee with this e-mail already exists.'';',
'    END IF;',
'  END LOOP;',
'',
'  IF NOT l_found THEN',
'    RETURN ''Onboarding data has expired. Please start the wizard again.'';',
'  END IF;',
'  RETURN NULL;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261221164505Z')
,p_updated_on=>wwv_flow_imp.dz('20261221173301Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26165072906734837949)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26165071078845837930)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Asset lines - Save Interactive Grid Data'
,p_static_id=>'asset-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'dml_plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'BEGIN',
    '  CASE :APEX$ROW_STATUS',
    '    WHEN ''C'' THEN :SEQ_ID := apex_collection.add_member(''ONBOARDING_ASSETS'',',
    '                     p_c001 => :ASSET_TYPE, p_n001 => :QTY, p_d001 => TO_DATE(:NEEDED_BY, ''DD-MON-YYYY''));',
    '    WHEN ''U'' THEN apex_collection.update_member(''ONBOARDING_ASSETS'', :SEQ_ID,',
    '                     p_c001 => :ASSET_TYPE, p_n001 => :QTY, p_d001 => TO_DATE(:NEEDED_BY, ''DD-MON-YYYY''));',
    '    WHEN ''D'' THEN apex_collection.delete_member(''ONBOARDING_ASSETS'', :SEQ_ID);',
    '  END CASE;',
    'END;')),
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'target_type', 'PLSQL_CODE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26159453839707024811)
,p_internal_uid=>26165072906734837949
,p_created_on=>wwv_flow_imp.dz('20261221171000Z')
,p_updated_on=>wwv_flow_imp.dz('20261222020748Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26165073017362837950)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Final commit process'
,p_static_id=>'final-commit-process'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_row    apex_collections%ROWTYPE;',
'  l_emp_id onb_employee.onb_emp_id%TYPE;',
'BEGIN',
'  SELECT *',
'    INTO l_row',
'    FROM apex_collections',
'   WHERE collection_name = ''ONBOARDING_STAGING''',
'     AND seq_id = 1;',
'',
'  INSERT INTO onb_employee',
'         (full_name, email, job_title, deptno,',
'          base_salary, start_date, created_by)',
'  VALUES (l_row.c001, l_row.c002, l_row.c003, l_row.n001,',
'          l_row.n002, l_row.d001, :APP_USER)',
'  RETURNING onb_emp_id INTO l_emp_id;',
'',
'  INSERT INTO onb_asset_request (onb_emp_id, asset_type, qty, needed_by)',
'  SELECT l_emp_id, c001, n001, d001',
'    FROM apex_collections',
'   WHERE collection_name = ''ONBOARDING_ASSETS'';',
'',
'  apex_collection.delete_collection(''ONBOARDING_STAGING'');',
'  apex_collection.delete_collection(''ONBOARDING_ASSETS'');',
'EXCEPTION',
'  WHEN NO_DATA_FOUND THEN',
'    raise_application_error(-20010,',
'      ''Onboarding data has expired. Please start the wizard again.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26159453839707024811)
,p_internal_uid=>26165073017362837950
,p_created_on=>wwv_flow_imp.dz('20261222014721Z')
,p_updated_on=>wwv_flow_imp.dz('20261222021400Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
