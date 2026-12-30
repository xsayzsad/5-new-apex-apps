prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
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
 p_id=>2
,p_name=>'Personal Details'
,p_alias=>'PERSONAL-DETAILS'
,p_step_title=>'Personal Details'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222013103Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26159445151687024765)
,p_plug_name=>'Personal Details'
,p_static_id=>'personal-details'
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
 p_id=>wwv_flow_imp.id(26159445210688024765)
,p_plug_name=>'Personal Details'
,p_static_id=>'personal-details-2'
,p_parent_plug_id=>wwv_flow_imp.id(26159445151687024765)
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
 p_id=>wwv_flow_imp.id(26159446692441024804)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26159445151687024765)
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
 p_id=>wwv_flow_imp.id(26159446973369024804)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(26159445151687024765)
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
,p_updated_on=>wwv_flow_imp.dz('20261221165240Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26159447646873024805)
,p_branch_action=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(26159446973369024804)
,p_branch_sequence=>20
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367132819609432)
,p_name=>'P2_EMAIL'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26159445210688024765)
,p_prompt=>'Email'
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
,p_created_on=>wwv_flow_imp.dz('20261221154903Z')
,p_updated_on=>wwv_flow_imp.dz('20261221160321Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25993367082672609431)
,p_name=>'P2_FULL_NAME'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26159445210688024765)
,p_prompt=>'Full Name'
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
,p_created_on=>wwv_flow_imp.dz('20261221154903Z')
,p_updated_on=>wwv_flow_imp.dz('20261221160321Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25993367984256609440)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Stage step 1'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  apex_collection.update_member_attribute(''ONBOARDING_STAGING'', 1, 1, :P2_FULL_NAME); -- C001',
'  apex_collection.update_member_attribute(''ONBOARDING_STAGING'', 1, 2, LOWER(:P2_EMAIL)); -- C002',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26159446973369024804)
,p_internal_uid=>25993367984256609440
,p_created_on=>wwv_flow_imp.dz('20261221160943Z')
,p_updated_on=>wwv_flow_imp.dz('20261222013103Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25993367777840609438)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Initialise the collections'
,p_static_id=>'new_1'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF NOT apex_collection.collection_exists(''ONBOARDING_STAGING'') THEN',
'    apex_collection.create_collection(''ONBOARDING_STAGING'');',
'    apex_collection.add_member(p_collection_name => ''ONBOARDING_STAGING''); -- one header row, seq 1',
'  END IF;',
'  IF NOT apex_collection.collection_exists(''ONBOARDING_ASSETS'') THEN',
'    apex_collection.create_collection(''ONBOARDING_ASSETS'');',
'  END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_button_id=>wwv_flow_imp.id(26159446973369024804)
,p_process_when=>'NEXT,PREVIOUS'
,p_process_when_type=>'REQUEST_NOT_IN_CONDITION'
,p_internal_uid=>25993367777840609438
,p_created_on=>wwv_flow_imp.dz('20261221160016Z')
,p_updated_on=>wwv_flow_imp.dz('20261221160057Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
