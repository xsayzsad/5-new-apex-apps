prompt --application/pages/page_00003
begin
--   Manifest
--     PAGE: 00003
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
 p_id=>3
,p_name=>'Job & Pay'
,p_alias=>'JOB-PAY'
,p_step_title=>'Job & Pay'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222024845Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26159448327302024805)
,p_plug_name=>'Job & Pay'
,p_static_id=>'job-pay'
,p_region_template_options=>'#DEFAULT#:t-Wizard--hideStepsXSmall'
,p_plug_template=>2122476658388192306
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(26159444278492024760)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2013576783942995303
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26159448451533024805)
,p_plug_name=>'Job & Pay'
,p_static_id=>'job-pay-2'
,p_parent_plug_id=>wwv_flow_imp.id(26159448327302024805)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159449836818024807)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26159448327302024805)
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
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159450131931024807)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(26159448327302024805)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'t-Button--iconRight'
,p_button_template_id=>2086257187394300437
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26159450045137024807)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(26159448327302024805)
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
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26159450824656024808)
,p_branch_action=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(26159450045137024807)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26159451506109024809)
,p_branch_action=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(26159450131931024807)
,p_branch_sequence=>20
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367530393609436)
,p_name=>'P3_BASE_SALARY'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(26159448451533024805)
,p_prompt=>'Base Salary'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221155323Z')
,p_updated_on=>wwv_flow_imp.dz('20261222013352Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367255717609433)
,p_name=>'P3_DEPTNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26159448451533024805)
,p_prompt=>'Deptno'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DEPT'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221155243Z')
,p_updated_on=>wwv_flow_imp.dz('20261222024845Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367334722609434)
,p_name=>'P3_JOB_TITLE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26159448451533024805)
,p_prompt=>'Job Title'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221155243Z')
,p_updated_on=>wwv_flow_imp.dz('20261222013352Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367411236609435)
,p_name=>'P3_START_DATE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26159448451533024805)
,p_prompt=>'Start Date'
,p_format_mask=>'DD-MON-YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221155243Z')
,p_updated_on=>wwv_flow_imp.dz('20261222013951Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25993368034034609441)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Stage step 2'
,p_static_id=>'stage-step-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  apex_collection.update_member_attribute(''ONBOARDING_STAGING'', 1, 3, :P3_JOB_TITLE);            -- C003',
'  apex_collection.update_member_attribute(p_collection_name => ''ONBOARDING_STAGING'', p_seq => 1,',
'        p_attr_number => 1, p_number_value => TO_NUMBER(:P3_DEPTNO));                           -- N001',
'  apex_collection.update_member_attribute(p_collection_name => ''ONBOARDING_STAGING'', p_seq => 1,',
'        p_attr_number => 2, p_number_value => TO_NUMBER(:P3_BASE_SALARY));                      -- N002',
'  apex_collection.update_member_attribute(p_collection_name => ''ONBOARDING_STAGING'', p_seq => 1,',
'        p_attr_number => 1, p_date_value => TO_DATE(:P3_START_DATE, ''DD-MON-YYYY''));         -- D001',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26159450131931024807)
,p_internal_uid=>25993368034034609441
,p_created_on=>wwv_flow_imp.dz('20261221161205Z')
,p_updated_on=>wwv_flow_imp.dz('20261222020658Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
