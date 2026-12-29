prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>39615
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Ticket summarisation'
,p_alias=>'TICKET-SUMMARISATION'
,p_step_title=>'Ticket summarisation'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261224044512Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224050517Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26839761285980598588)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26032531073510551137)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261224044513Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044513Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26839762189442598843)
,p_plug_name=>'Ticket summarisation'
,p_static_id=>'ticket-summarisation'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SUPPORT_TICKET'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26839768031160598855)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26839769319672598857)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P2_TICKET_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26839768590621598856)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P2_TICKET_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26839768922549598857)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P2_TICKET_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26247202998629706820)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_button_name=>'Summarise'
,p_static_id=>'summarise'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Summarise'
,p_button_position=>'CREATE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261224044705Z')
,p_updated_on=>wwv_flow_imp.dz('20261224045019Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(26247203001245706821)
,p_button_id=>wwv_flow_imp.id(26247202998629706820)
,p_action_sequence=>10
,p_action=>'NATIVE_GENERATE_TEXT_AI'
,p_static_id=>'native-generate-text-ai'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'input_value_item', 'P2_DESCRIPTION',
  'input_value_type', 'ITEM',
  'suppress_change_event', 'N',
  'use_response_item', 'P2_AI_SUMMARY',
  'use_response_type', 'ITEM')).to_clob
,p_stop_execution_on_error=>true
,p_wait_for_result=>true
,p_created_on=>wwv_flow_imp.dz('20261224044705Z')
,p_updated_on=>wwv_flow_imp.dz('20261224045019Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26839769709620598857)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839764891853598849)
,p_name=>'P2_AI_SUMMARY'
,p_data_type=>'CLOB'
,p_source_data_type=>'CLOB'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Ai Summary'
,p_source=>'AI_SUMMARY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839762869862598846)
,p_name=>'P2_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Created By'
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839765277505598849)
,p_name=>'P2_CREATED_ON'
,p_source_data_type=>'DATE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Created On'
,p_source=>'CREATED_ON'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839763680598598847)
,p_name=>'P2_DESCRIPTION'
,p_data_type=>'CLOB'
,p_source_data_type=>'CLOB'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Description'
,p_source=>'DESCRIPTION'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839764456130598848)
,p_name=>'P2_PRIORITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Priority'
,p_source=>'PRIORITY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839764036958598848)
,p_name=>'P2_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Open;OPEN,In progress;IN_PROGRESS,Resolved;RESOLVED,Closed;CLOSED'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224050208Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839763270331598847)
,p_name=>'P2_SUBJECT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_prompt=>'Subject'
,p_source=>'SUBJECT'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26839762429510598844)
,p_name=>'P2_TICKET_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_item_source_plug_id=>wwv_flow_imp.id(26839762189442598843)
,p_source=>'TICKET_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26839770188867598858)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(26839762189442598843)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Ticket summarisation'
,p_static_id=>'initialize-form-ticket-summarisation'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>26839770188867598858
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26247203184005706822)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SupportAI'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P2_AI_SUMMARY := apex_ai.generate(',
'                    p_agent_static_id => ''support_assistant'',',
'                    p_prompt          => ''Summarise this ticket in 3 bullets: '' || :P2_DESCRIPTION);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26247202998629706820)
,p_internal_uid=>26247203184005706822
,p_created_on=>wwv_flow_imp.dz('20261224045019Z')
,p_updated_on=>wwv_flow_imp.dz('20261224050517Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26839770589799598859)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26839762189442598843)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Ticket summarisation'
,p_static_id=>'process-form-ticket-summarisation'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26839770589799598859
,p_created_on=>wwv_flow_imp.dz('20261224044515Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044515Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
