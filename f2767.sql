prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>2767
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
end;
/
 
prompt APPLICATION 2767 - Field operations PWA
--
-- Application Export:
--   Application:     2767
--   Name:            Field operations PWA
--   Date and Time:   07:19 Thursday December 24, 2026
--   Exported By:     JSAYURUSADEEPA@GMAIL.COM
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                      8
--       Items:                   21
--       Processes:               10
--       Regions:                 13
--       Buttons:                 10
--       Dynamic Actions:          2
--     Shared Components:
--       Logic:
--         Build Options:          3
--       Navigation:
--         Lists:                  3
--         Breadcrumbs:            1
--           Entries:              4
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   2
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--       Install scripts:          1
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_PL')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Field operations PWA')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'SCENARIO-5')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'7078C100F70FCE4133BCD9957C1F966B4D5BD82550383EAF1286C577BDBB8A09'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(26246222844469040400)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Scenario 5'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Field operations PWA'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224071505Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461397025637
,p_version_scn=>'15874545286128'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'Y'
,p_pwa_manifest_display=>'standalone'
,p_pwa_manifest_orientation=>'any'
,p_pwa_is_push_enabled=>'Y'
,p_pwa_push_credential_id=>26246247333951040483
,p_ai_remote_server_id=>26044245329306941911
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(26246223773040040402)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(26246224544213040410)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --workspace/credentials/app_2767_push_notifications_credentials
begin
wwv_imp_workspace.create_credential(
 p_id=>26246247333951040483
,p_name=>'App 2767 Push Notifications Credentials'
,p_static_id=>'app-2767-push-notifications-credentials'
,p_authentication_type=>'KEY_PAIR'
,p_prompt_on_install=>false
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --workspace/credentials/openai
begin
wwv_imp_workspace.create_credential(
 p_id=>26044083225179911981
,p_name=>'OpenAI'
,p_static_id=>'openai'
,p_authentication_type=>'HTTP_HEADER'
,p_prompt_on_install=>true
,p_created_on=>wwv_flow_imp.dz('20261221081046Z')
,p_updated_on=>wwv_flow_imp.dz('20261221152645Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --workspace/remote_servers/openai
begin
wwv_imp_workspace.create_remote_server(
 p_id=>26044245329306941911
,p_name=>'OpenAI'
,p_static_id=>'kb_ai_service'
,p_base_url=>nvl(wwv_flow_application_install.get_remote_server_base_url('kb_ai_service'),'https://api.openai.com/v1')
,p_https_host=>nvl(wwv_flow_application_install.get_remote_server_https_host('kb_ai_service'),'')
,p_server_type=>'GENERATIVE_AI'
,p_credential_id=>26044083225179911981
,p_ai_provider_type=>'OPENAI'
,p_ai_provider_api=>'RESPONSES'
,p_ai_is_builder_service=>false
,p_ai_is_default_for_new_apps=>true
,p_ai_model_name=>nvl(wwv_flow_application_install.get_remote_server_ai_model('kb_ai_service'),'gpt-5.6-luna')
,p_ai_oci_compartment_id=>nvl(wwv_flow_application_install.get_remote_server_ai_oci_comp('kb_ai_service'),'')
,p_ai_oci_serving_mode=>nvl(wwv_flow_application_install.get_remote_server_ai_oci_srvmd('kb_ai_service'),'')
,p_ai_oci_endpoint_id=>nvl(wwv_flow_application_install.get_remote_server_ai_oci_endpt('kb_ai_service'),'')
,p_ai_oci_project_id=>nvl(wwv_flow_application_install.get_remote_server_ai_oci_proj('kb_ai_service'),'')
,p_ai_http_headers=>nvl(wwv_flow_application_install.get_remote_server_ai_headers('kb_ai_service'),'')
,p_ai_attributes=>nvl(wwv_flow_application_install.get_remote_server_ai_attrs('kb_ai_service'),'')
,p_ai_max_tokens=>nvl(wwv_flow_application_install.get_remote_server_ai_maxtokens('kb_ai_service'),'')
,p_prompt_on_install=>false
,p_created_on=>wwv_flow_imp.dz('20261221081545Z')
,p_updated_on=>wwv_flow_imp.dz('20261221081545Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246218414923040395)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246218767264040395)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246219085859040396)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246219305395040396)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246219603832040396)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246219984233040397)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246220259552040397)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246220505300040397)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246220815478040398)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246221157376040398)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246221448690040399)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246221726991040399)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246222024195040399)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26246222381560040400)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26246224544213040410)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:kMQflt7TLAbHCyOOCTSC3pfUqGMuHRsAzcSvG1xDpl0'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246238230470040462)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Install App'
,p_static_id=>'action-a-pwa-install'
,p_list_item_link_target=>'#action$a-pwa-install'
,p_list_item_icon=>'fa-cloud-download'
,p_list_text_02=>'a-pwaInstall'
,p_list_item_current_type=>'NEVER'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246238556470040462)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246239133414040463)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26246238556470040462)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246247078019040482)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'Settings'
,p_static_id=>'settings'
,p_list_item_link_target=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-gear'
,p_parent_list_item_id=>wwv_flow_imp.id(26246238556470040462)
,p_required_patch=>wwv_flow_imp.id(26246240444236040465)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246239606956040464)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26246238556470040462)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26246223773040040402)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:waE-mu3UKCelpXUnu9w_XjD8TSUfO_ELpYSjCts9vtc'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110128Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26662272596598216165)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Assign Job page'
,p_static_id=>'assign-job-page'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261223110128Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110128Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246235481209040456)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26247117430837698909)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Log Visit'
,p_static_id=>'log-visit'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'3'
,p_created_on=>wwv_flow_imp.dz('20261222030155Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030155Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246444022791066233)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'My Jobs'
,p_static_id=>'my-jobs'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-cards'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261222030055Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030055Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/user_settings
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26246244035261040474)
,p_name=>'User Settings'
,p_static_id=>'user-settings'
,p_required_patch=>wwv_flow_imp.id(26246240444236040465)
,p_version_scn=>'SH256:OQGnb1n7GAjW62UabHIgG9OuJxcFn8bMLZXt-Fu7xMI'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26246244579094040476)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_list_item_link_target=>'f?p=&APP_ID.:20010:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-bell-o'
,p_list_text_01=>'Configure whether you want to receive push notifications on this device.'
,p_list_text_02=>'<span class="a-pwaPush--state"></span>'
,p_required_patch=>wwv_flow_imp.id(26246240176090040465)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D6B70145776FEEE3CF418A137D24808F1106F28632124814180B001BBD6063B8E01691D1B1BE1F5B295A436554E6D55F2239B5452951FD9';
wwv_flow_imp.g_varchar2_table(2) := 'D46EA5D6B15D08DBEC664166B3C1A6D61BE317362040C2061B0CE625F402F440E8FD9E99DE7B7A34BB5812524F77CFA37BEE54DF99E9DBE79C7BCE773EDDBE7D6FF7C802F112086840401048037842151004122CD08480209026F884B22090E080260404';
wwv_flow_imp.g_varchar2_table(3) := '8134C12794058104073421A09A409A5A15CAA6414010C834A90C4D208240A1C1DD34AD0A02992695A10944102834B89BA6554120D3A43234810802850677D3B41A7C022980EEF896F2F8AAAD6F669CD9FED69CD3DBCB1FAC2AD9BBAABAF4CD8D55A57B36';
wwv_flow_imp.g_varchar2_table(4) := '4742A9A65879CC143B61405810260AA00BBA484809244162674ADF5C78BA74CF8EAA923DAF566DDF7BA6AAA47C28CA812E583DB73DCC7D8D319C03A41392E439C2C5DF8B8422C7CA63A6D80903C28230216C648CB697FF923023EC084384F01554027DB9';
wwv_flow_imp.g_varchar2_table(5) := '756F5A7549F996D325E5FF56555AFE6175C9DE768FE4B9C424F616C0768349CB01D87911DBF808D8658C187E4498117684A18C65E99E7FADE23D74E5D63D29E3AB06A6D61218B363ADD25F8ADB825512F01306FC03246CE05289BC884D1B028984A524B1';
wwv_flow_imp.g_varchar2_table(6) := '7F84C47E62B55838C61287589B51A5DA0127D0991FBC6EAF2A297FA9BA64EFB712930E71C756F122B6C020B09A31E97075E9DE4BBC972F23EC03D3CC9FAD069440955BDFCEF274DA4FF2E6DEE0653E2F620B06021216F02E688FA7CB5649C38640361930';
wwv_flow_imp.g_varchar2_table(7) := '029DDABA77B1CDEA3A2D9FB3031981B03D1102F92EABE76455E91B4B2612D2722C20043A535A5E64B14A95DCB12C5E74DA84197508B03990AC27AA4AF7AE53A73FB196EE04A29EC723E103DEAC18207310C264E3036DE9FD40F444BA12E8CCE6D71D169B';
wwv_flow_imp.g_varchar2_table(8) := '749083E6E0456CE185800392AD8272A4A75BBA12C813677F151216EBE9A0B0A52702D21239473A9AD48D405525E52FF019E31D3AFA264C05040189CFFA53AEF431AE0B812AB7BE13CBC0FE531F9784952020F033BD4E65BA10C86AEDDEC1679A938310B8';
wwv_flow_imp.g_varchar2_table(9) := '68421F0452DC71B6E7F530A599409C388C31FC18E1FB129E8D83004FFCDF52EEC639E45715B7E397FC18E1EAD2F247F9C079C19803A222AC1190804572EE347AA99940F030D1FB684C42C8D475C89D26027DFAC29B3160D818320044C3DA10E0B9A30B20';
wwv_flow_imp.g_varchar2_table(10) := '2D46341168CA806B256F5C930DAE2FB6D02160B15B3B5768695E53F225C94204D2D2BED00D31025A73A88D404C12040A3101B4362F69CCA16A02D12520032BD21A4038EB47826F3C879A3A01D504AADEFA9693039CCA8BD88C8D80F3F4F36FABCEA36A02';
wwv_flow_imp.g_varchar2_table(11) := 'C1C654376A6CBCCDE73D1B9632D446A59E401E49DCB2A116F570D3D3904BF504B20802851B0F54FBA32197EA09044FAC6A878562782120796C6A1D524F200DDD9E5A67855E801060B0ABB5AC9E40568BE881EE87BAD1EA357406EA09E451CF5AA3E16B7A';
wwv_flow_imp.g_varchar2_table(12) := '7F357406EA09C498CBF4C08A002745403D8126356D1C81218F0BED035D68EABB8B9B3DADA8EB6EC2F5CE9BB8DC5E2F17FA4E7574AC99CB90EC30D7314E8481F3346209D4E71A404B5F3B6A3A6FA1A6E3269AF9F78E816E740FF5A17F7810B6D82824674E';
wwv_flow_imp.g_varchar2_table(13) := '4552462A6C8E28B98E8EB5731992BDCE756E74DD926DF4B9060397A130B71C7104EA18ECC1B58E46D47735E32EEF7586DCC3489B958907361460D5738F62FDEEA7B0E995ED58F3C3CDC8FFFEC32878F611AC7979B35CB7FE474FC932249B36330383AE61';
wwv_flow_imp.g_varchar2_table(14) := 'D9467D57936CB393DB0EF37CEBEE5EC410887A0FEA6D9A7ADBE0F2B89139270B794FACC2C37FF334963DB31699B93998E24C823D2EFABE20DB1DD1B20CC92EDBBA4ED6CDFDDE2A64E464C9366F73DBD406B5755F23263B6031593C63C2F148121A7A5AE4';
wwv_flow_imp.g_varchar2_table(15) := 'B10DF53694ECD5CF3F8607FEA208531766C316AD7A0A44D64D5F9C8DA54F17816CA6CDCC04B54163A546DE26B53DC6A1092B8C77D0D404A2C1716DD76DF40EF523858F671EFAFE2639D971E989BA678A6C2EDBBA162BB73F82643E6EEAE16DD675DF86D9';
wwv_flow_imp.g_varchar2_table(16) := '07DBA62550EF703F6AF900997A84456B7391FFECC3889F96AC3B71461B4CC89E8A82BF7A040B562D95C74837B80F7D7CC03E5ACE2CFBA62450DB40271ABA5BC06C56E43F5D8CEC427AEA880531670C33572D42FE536B651FEABBBD03F6203A10B4A64C47';
wwv_flow_imp.g_varchar2_table(17) := 'A0D6FE0EB4F67520768A030F3DB7092939CEA08139BAA194B99978E8D98D8875C4CA97FB77FA3B478B187EDF5404A2AB9F369E2447421C563EBF098E94F89027C83135C1EB4B7C1CEE7072938F21774A47074C43A001F7106EF5DE81D56E43FE33C5A04B';
wwv_flow_imp.g_varchar2_table(18) := '6E1D71D264CA1E1783BCBF5C0B0B3FA5928F83DC574D06C348D91404724B1E34F2318FC42FD9F3B6142126654A1841EC75857AA2658FAF06F9D8C07D259FBD4774790F99115310C83739B8B02817C9B39D210373B28653E765F2ABB307E449C766BEA636';
wwv_flow_imp.g_varchar2_table(19) := '99BC118E1B9E4074EAA27105CDF3CC5849575BE10D3B5D9D25A5A7A06BB017663895199E40BEBFE4451B96873773FEE41DC3A247F2E43D5ACC95BF18F8CDD004A2C9425A399FB66026E29C498649437C562A32E666A37778007D065FC937348168CE8759';
wwv_flow_imp.g_varchar2_table(20) := '2C98BF3ED730E4F1393ABF38178C313E3F74D75765C84FC31288C60F03AE21642F9E8DA8293186033F26C981E98B668362A0E516C30530E2B06109D4C3D7BA2886F4B959F4A1B8D49FFA1627F6FC1E477F7908573E3A07F7B05BB1EE6841F7B00B578E7C';
wwv_flow_imp.g_varchar2_table(21) := '29DB229B0DA7AF8C169970DFE77BF770DF8472813CA8D5B6610944575EE0CB5B8933D31563D07AA911DF1EFF0ABD1D3D18EA1F44EDB9CB20422936304AB0AEF2126ABFBE2ADB229B978E9DC59D2BB74649DD7F376916F79DC7E0FB63B8BF64F81E312481';
wwv_flow_imp.g_varchar2_table(22) := '68128EBAFE8C9CE97CE6D9AA18DDEE96F631B29DCDEAC720E3E976378F6D634CA32315D6281B9C33A7C9B7CB524C23D586FA302481E4DE87C3EC9C379DBF2BDF6CD15163846D3C89632A15568C6FCFAE50DB2BE69C97257FE91932E669CC9004A2C94342';
wwv_flow_imp.g_varchar2_table(23) := '3DDECF4B77E7E26C44C5DC43227EFA98B16C1E99525566E4CE019D4631F28A764483EE501CD955F41197962CCBF96292770CF4664802B9461EA9A12727FCC13A3AC181A2979E90EF855EBAB110C52F3F09BA01CC1F1BF7CAD2F86BDD0FB6E0810D85DCE6';
wwv_flow_imp.g_varchar2_table(24) := '6A14953D8EE878FF1ED88D9AE2BD07DBE5513F98BFD7A7607F372881BC60AB5971B745DB41F742673CA8CFE53F1126337736B7C9C763DCB6BF09F44D41B8246F4CFEEA875ADEB004A2D3054D22861A40ADED530CB628BBBCC0AAD55650F5471A332681F8';
wwv_flow_imp.g_varchar2_table(25) := '5F6B4C9C632404E37FD0DD936E710A0B6E22258F14DC0603D91A9360D4680CD903D92D36F4F7F4FA95D2BED62E74DFBA1B94426DF9E35C7F771F28267F74C245D69004B259AC181E1C86C7AD6CE0D959DF8AE36FFF01277FF361500AB5D5D57047518E69';
wwv_flow_imp.g_varchar2_table(26) := '39C435E402C5A44821CC848C4920E69D7D1EEE1D5204A7D56E93E568ED69F9B66204B238E7782706E99122B9D149DE867BBD3FCC20083409507A1EF6813DDCE7057F32DB31C971B288D56645CE9379012DB07AFF26E91E68B9D149DE7C31D898F78F6212';
wwv_flow_imp.g_varchar2_table(27) := 'F1B03BEC8D36ECDC9AD8A118AB7736B9BB49D9BA938DCF3EC7A726A2E95A233CFD81FB5D2C17EF115BAEDF44627A0AAC766584F0C51063F3C63471E4E177D47F0285410C53A2BC97F0AD3537157B336DE10C482E0F5ACFD62AD6F157B0E58B5A486E0F32';
wwv_flow_imp.g_varchar2_table(28) := '17642B566DA118F892CA147BAC629D7012342481ACCC02FA8B6DAEBD058F4BD9403A7DBE37A95F1E388A93FF7E2820E5DC3B9FC9B99D3AB2402AEF4CF04603E8D6BA26386C31B0F09826100DDB43862410A119CF7B219A0BEAA86DA1DD494B6C6A3CD267';
wwv_flow_imp.g_varchar2_table(29) := '67A2A7AD0B8DE76B02527ADBBBE19C335DF113B11D379AE5E7C48CDAFB10E88625900FF4966BCA4F638B36E68356CFAD562B962C5982BCBC3C5DCAE2258B61B15A61E1E39E85234F5C40C1ABF9AAD7775F2C0A54C24EC412761E2974289A0FA4E934D6F0';
wwv_flow_imp.g_varchar2_table(30) := '4D0D06BB94DD4B43ABF1CB36AF819BCF1F5DBF711D2EB7F60135D9A8B951030FB799F7F86A4427C42A8A60B0BB1F37BFAD954FC55156FFEE2152D44090840C4B20C2272D36493E05DCA8BC48BB8A4ADAFC6958B42E17037D03B872ED2AFA070714E98D27';
wwv_flow_imp.g_varchar2_table(31) := '44BA64836C2D2ECE03FD1AC77872E3D5D51CBB20FB4E318C77DC28758626501CBF7289B547A3FEC275F4B7752BC63CBB600116162DC5406F3F2E5FBE8C3BED6D8A757D82AD77DB645DB2B170CD83989E3FCF7768D2CFBE3B5D68B85803873D0614C3A40A';
wwv_flow_imp.g_varchar2_table(32) := '612C104402050605A72345367CF5F879F953E9DB8C958BE41F9F628CA1FE461D2E5EBE8496B656F9370EEF67831EBF2119926DA8AD83C5C250F84C3166AC58783F9571EBAF7EFEB55CEF7478EF4694770CFA667802D1A4E294A858345D6D40EBA506BFD2';
wwv_flow_imp.g_varchar2_table(33) := '9092E3C49A9DDFC3ACA5F330C84F698D750DB8F0D5795CB8F80DAED7F02BB5860634F042DFA98E8E910CC9CECA5D80A29D8F236996D3AF365B2ED6A399CFFDC4F3ABC8683E8EF34B390C850D4F20C234C3912A2F469E7DBF124A1731498F4A547C2CE66F';
wwv_flow_imp.g_varchar2_table(34) := 'CAC3DA5D4F60F1BA65489D9E8EA18141747674A0A5B515ADBCD077AA9B9AEDE4325ED9F91B72E1BB9B90EC28299D75AD38F7FE49D9D78CB854252A612F63097B0F1538486B63D3E3D365C92F0E7D8EC176FF6EF520C5E84407A617CCC7F292F5D8F8CA36';
wwv_flow_imp.g_varchar2_table(35) := '14FFF049AC7EEE5114ED780CC5BB9F94EBF2B6177399792059D2F1A7F4DFEDC617EF1E03630CE4AB9599027A98230A9EC9187E3AC88A4B936FF338F3BF47E15BA4E487FCDE1898DCBBD00F3638D212111517C36B98DF767C0A2EBEE8FBC56F8FC235348C';
wwv_flow_imp.g_varchar2_table(36) := '69715341BEFA8E19FDD362F400EEF59FC615A9B189F293A7A7F61D015DEDDC7B3C14DFC98793BFE2BEF0B9AAA9B149201F43E147A0DA34158108249A57A144F5F7F4A1F2D74770F7DA6DAA0E49A1C79C4FFCEA03D01D87E4D3544EEE903812C0468D4020';
wwv_flow_imp.g_varchar2_table(37) := 'BFC3A744654D499357C6CFF031519D3CD118CCBB8E25D41EFF065FBE770CF048F298877CF23B100328989240843B9D2A662564C8573C972BCFA3FAD71FFB7D854676FC2D1DFC4AAB6ADF47B872EA82DCF6EC844C1879AD6BB2F84D4B200A9CE6597212A7';
wwv_flow_imp.g_varchar2_table(38) := '21252601EDCD6D3855F131CE1EFC1CBD2D9D7458D7D2DBD281B3EF7C86AA839FA0A3F5AEDC664E6216A20CBCCEA5042053138800A0FB6CD2F98C6F4EC23479E9A0B5EE364EECFB7F7CFDBBE368FEA601AEC16112535548976C90AD13FB3E406B7D13E2F8';
wwv_flow_imp.g_varchar2_table(39) := 'F204B5456D5AF825BB2AC30652323D817CB9A09E6046BC133436A279A3263E1BFCD51F2AF1C97FFD0EE778AF74FBDC0DF43477C07793BB4FEFDE4F9A1A2019923D7BF03359976C902DB249B6B3791BD4D6BD7A66FE1E3104F22591C6467393A663061F1F';
wwv_flow_imp.g_varchar2_table(40) := 'D1A98D92DDC27BA5F31F55A1925F317DFADF8770E43F2A70ECB5C338F39B4F50FD3F1FE3D8EB87E5BA4F5F3D24CB902CDD4948BA64836C914DB2ED6B27523E238E40BEC43A6CD1A0D34C0E1F23CD49CA82939FE69263E2E5791A5AE177F50FA1FDF61D74';
wwv_flow_imp.g_varchar2_table(41) := '34B5C1D53704AA2382900CC9920EE9920DB2E5B31B699FA62690D264D253A1C97CA0EDE42BFB741A9A199F81397C00BC207906A8D077AAA3632443B2A4A3D4BE99E50481CC9CDD20C4A69E401E775F10FC134D040301B7A75F6D33EA09646182406A510F';
wwv_flow_imp.g_varchar2_table(42) := '373D0DB9544F205854B336DCF013FEA8CFA57A0279440F641AE269C8A57A0269E8F64C03BC2EFF917000000365494441545902D1904BD504624CFDC02BEC718F3007B5E4523581A461710A330BCFB4E45235812CC9436D1C40F54FE57165B18505020323';
wwv_flow_imp.g_varchar2_table(43) := 'B954E58C6A02E5BFF1322D639F56D5AA500A27044E8FE452954FAA0944AD49C0518897A111D09A434D04B2C023086468FA005A73A889403D31B6531C3F310EE22018741B18C9A16AF7351168FD5B2F72F248EFAA6EDD748A460B487AD79B43F57E6B2210';
wwv_flow_imp.g_varchar2_table(44) := '35EB91A49FD3A728C643408FDC6926D0CA8A974E4980B81A33187F2867943BAD6E6B2610396011BD10C160A8A257CE7421504F73E36F397A8DBC88CD1808DC1CC999666F7521D0FAA33F753189FDB5666F8481E020C0A4DD94333D1AD38540E44841C5CE';
wwv_flow_imp.g_varchar2_table(45) := '77C1D82FE8BB28618C00CF51E1FE5D87F5F2503702914396F8E1BFE79FD5BC88CD3F048224CD8E8EE4087ABD742510ADA9B861D906091D10AF7043A0D9C3DC2594233D1DD39540E4D843075EAC654C7A987FAFE5456C618000BF64AF93243CBA72FF4BCD';
wwv_flow_imp.g_varchar2_table(46) := '7ABBA33B81C8C18203BBCE4A51B67C307C44FBA28414814F10655BBEA2A2ECAB407811100291A32BF6ED68AB75C53FC680D7685F94102020E167B5EEF84D948B40B51E300291C3DB0E6E73171C28DBCDBBD0DD7C5FD9BF17E48262D38C403FC04A0A2BCA';
wwv_flow_imp.g_varchar2_table(47) := '5EA11C2080AF8012C8E7F78A0365AFB9DCB61C48EC9F789D7F3FE6CC15C4A6188146DEE3FF94633DAFF0C0CE0AC55A1A04834220F26FD5C11D370B2B76FE0BEF5267F31EE96948F880D7F3AFFC5D6CAA11E08A6E48ECB004E9098EED2CDEE3FF3361CDEB';
wwv_flow_imp.g_varchar2_table(48) := '83B2058D40BE68A84BE53DD2FF1556943D6671BB92E191D641927E0CB0B721E13C00172F621B1F011761C418F6F1F27760AC78A80FC985153BB7AC38B0EBF784EDF86A81AB0D3A81EE0D25FFE0CB9D85EFECFABCB062D72F7897FB426145D9D2C2036576';
wwv_flow_imp.g_varchar2_table(49) := '0E4A02DC964C8B649D2B49C805D86AC62C9BC0A42D9150E45879CC143B6140581026840D6154B0BF6C072F3F2FDCBFF3B3A2F7CABA11C257480974BFB80994C2832F36E557BC709D2E3F0B0FECAC2CD8FFE287857C0A3E128A1C2B8F9962270C080BC2E4';
wwv_flow_imp.g_varchar2_table(50) := '7E7885B23E2C09144A4044DBFE212008E41F5E427A14028240A30011BBFE212008E41F5EE691D6291241209D808C54338240919A799DE21604D209C84835230814A999D7296E41209D808C54338240919A799DE21604D209C8C831F3DD480581BE8B87D8';
wwv_flow_imp.g_varchar2_table(51) := 'F3130141203F0113E2DF45E08F000000FFFF48283C4A000000064944415403001C27ED99F3AC756D0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26246225945549040413)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5DF9731CC7757EB3C0EE028BFB222E023C4000B4C013044DF0044951A4645996A82349598E1CC5492A954A9C542A7F46E24A2AF9254EA454';
wwv_flow_imp.g_varchar2_table(2) := '2A7625B213E7B064598A44D914259292484A247802200E922040E25C9C8B5D2CDCDFECCE01102076B1B38B391E0A3DD3DDD3FDFABDEFF537D3D33D33EBFAEC77DE98E3C01838B50FB888FF18010723C00470B0F3D974222600F7024723C00470B4FBD978';
wwv_flow_imp.g_varchar2_table(3) := '0713809DCF08F01088FB80C311E02B80C33B80D3CD670238BD0738DC7E2680C33B80D3CD670238B107B0CD2A024C00150A8E381101268013BDCE36AB083001542838E2440498004EF43ADBAC22C00450A1E0881310586823136021229C7614024C0047B9';
wwv_flow_imp.g_varchar2_table(4) := '9B8D5D8800136021229C7614024C0047B99B8D5D8800136021229C7614020E2280A3FCCAC6C68800132046A0B8983D116002D8D3AF6C558C08300162048A8BD9130126803DFDCA56C58800132046A02C5D8C955F120126C092D0F0012720C004708297D9';
wwv_flow_imp.g_varchar2_table(5) := 'C6251160022C090D1F7002024C002778996D5C120126C092D0F0013B20B09C0D4C80E510E2E3B6468009606BF7B271CB21C004580E213E6E6B049800B6762F1BB71C024C80E510E2E3B646C0C604B0B5DFD838831060021804248BB126024C006BFA8DB5';
wwv_flow_imp.g_varchar2_table(6) := '36080126804140B2186B22C004B0A6DF586B831060021804A4A9C4B0323123C00488192A2E684704980076F42ADB1433024C8098A1E282764480096047AFB24D3123C00488192A2E680504E2D59109102F625CDE560830016CE54E36265E049800F122C6';
wwv_flow_imp.g_varchar2_table(7) := 'E56D8500132049EE0CCF8569223845C381317A383542F72706A867AC9FBAFCF7A963F41EB58DDCA11B43DD72401C79388632288B3A2381715946786E2E495AB2582680817D6066364843D37EB9A3DF121DFCCED803EA9F18A2C1A9511A0D4CD064709AA6';
wwv_flow_imp.g_varchar2_table(8) := '4333149C0DD16C38ACB68C38F2700C65501675FA260609326E8DF4C832211B6DA81539923002362240C258AC4840301CA2C1E951BA3DDA2B870793C3724727234FDA42168801D968A7D3DF2BB7190ACFAE4867AEA421C004D0B0882B362A8627DD637DD4';
wwv_flow_imp.g_varchar2_table(9) := '31728F1E4E8ED06267E6DCA23CAAAC5F471B1BEB69F3C1EDB4ED4433ED7EB185F6BE7A9C5AFEE8393AF6172FCB0171E4E118CA6C3EB043AE83BA3942C642C502A1A0DC66FBC85D820EFE99898545381D2302AE18CB71B12802E8F818AFDF17C393A96020';
wwv_flow_imp.g_varchar2_table(10) := '9AABED0A2B4AA8E1F04E6AF9DE37A9F9F5A7A9E1B966DA74740755EFD94C655BD751C1C632CA292F206FAE8F5CE96972401C79388632D5CDF5721DD4DD2B641CFAFD67E989969D54585E440BFFA043EFF8807CF561222C4467F9B46BF9225C0208A073E1';
wwv_flow_imp.g_varchar2_table(11) := '8C8B8E8FF13AF2102449A235EB2B68EB53BBE9F01F7F8B9ABE7D942A9BEAC85B9085C386848CC26C5ABBBB8E9A5E3D26DA789EB61EDB4D25EBCA8844DB14FDC3154821C2D8CC64349777CB21E05AAE80D38F4F8502F2CC0D3A977ECCEDF6BAA9E148231D';
wwv_flow_imp.g_varchar2_table(12) := 'F9D393B4E3E58354BE7D2379B233930E97273B83CA776CA49DAFB4D051D1F6132D8D045D948641847BE30FE5A1D1F4EC8C92CDFB251060022C010C3ABBDC91FC7DF2CC8D520CC396BAE62D74488CE12B77D552BA2082722CD57BB4BD76772D1D12BAD4ED';
wwv_flow_imp.g_varchar2_table(13) := '699087538A0E181A758DDEA75E31FD8A1B75259FF7F3116002CCC7434E610881713EF67286D8482E8936ECACA7C3A2B3AD3FD04069ABD8F1853AF3FEA1CBFA835BE8D0F79EA575DB6A8984AE4A01BF987EC5CCD1B8589350F278AF21C004D0B010339773';
wwv_flow_imp.g_varchar2_table(14) := '84A9469CF9E794C52731CE5EFBC4063A283A57ED933B28DDE7D5D53057D4939349F5C71BE9D0EBDFA0CABA75AA72B0E5AE5893783835ACE6712482001320820361B5159D048B4DD12C796CDDFCCA117AE21B5FA78C3CE36E6A15F9C9DA67146453C3B7C4';
wwv_flow_imp.g_varchar2_table(15) := '94EBC9C394EE4E579B199CF2D39DF107B2AD6AA6C3234C00D10166E7C262A5B58F26C44AAD48CAFFB945F9B4EFB5A729B7BA444E5B715350532ADB90959FA3AA3F313325DB0A9BD54C07471C4F00DC20E2191C3C86A0F483F2DA6ADAFD9DA7C89BE753B2';
wwv_flow_imp.g_varchar2_table(16) := '2CBBCF10D3B17B5F3B4165356B551B602B6C86ED6AA6452389AAED6802CC8443F21467703614C1518CF71BC422D6D6E79B29CD6D1F685C9E34DA76721F6DDEB73D62A7D8C2E66E31C3E57412D8C7CBC2A9F1FC6308D0233AC06CF4A134B798D5C1781F8B';
wwv_flow_imp.g_varchar2_table(17) := '584412D9EF4FA2EA7D9B69CFCB4728DD932E9B170ACF8AE1503F010B39C3811B4712202CC6FC77C6FA091D003E47E7DFFBEA714B8FF761472C216FFD1ADA276C4DF7B8E5E2B812008BB032EB25E73A67E33802CC89C94ECC84601C2CBB590C7B9A5E6C21';
wwv_flow_imp.g_varchar2_table(18) := '3C6E20A71DB0C928CAA15D2F1C2412B693F8031677C5EC10B0114947FD3B8E00FD93C3845552C5CB5B8EECA29CCA2225E9987D9E98DDDA72B851B5178F5BE3A95635C321110B13207E0F613574647A4CAD58BDA5862A1A6BD4B4D32215BB365155C306D5';
wwv_flow_imp.g_varchar2_table(19) := '6CAC81E02D3635C30111C71000E3FDDEF187AA4B0B2B8A09ABA66A8643239B4F34516179B16A3D9E1D72D24DB16308D03739A8AE8066E6F868E78B87487239C67CB5832F8C0083ED2F1C20608263B36256AC7F720851470447F480C9D0348D8B15507834';
wwv_flow_imp.g_varchar2_table(20) := 'CD9D4E4D2F1FA6B48CC82C08F29C1EDC595EDAF5520B49E991EE8007E826438FBEEC63479C2216DBD1B2A84D98D9C04B2CD124D5EDDD4A9962164449F33E8280AF3897EA9BB74512628B17F2819D88DAFADFF604C0036098EB8617DD5E0F55ECDC84A8B5';
wwv_flow_imp.g_varchar2_table(21) := '4392B45F2B260494F501BC5833AC9B30485293AB2ED6D604088B052F7CB14141B96EEF165B3DE2A0D865D4DE2556886BF734A8E206A646C47D93F6F916F5808D22B626C0E0B49FF02C3CFCE5F579A97CE74644393C06818AC64DF263E0281216ABC3F8B0';
wwv_flow_imp.g_varchar2_table(22) := '17E2760DB62580EC3C4100C571B5CD5BC99596A62479BF040269EE340256CA61AC0D004B256DB7BD6D093012181397EF39D95F38FB976D5F2FC779B33C0278E9DE93E1910B625A74546029276CB8B12D01F497EEFA7DDBF9EC1F47E7C555A04ECC962955';
wwv_flow_imp.g_varchar2_table(23) := '8603E34A74D5F7462B604B02E05326CACC8FE492A8A4A1CA68DC6C2FAF74EB3A22811D0CC58CD0B44D3FB1624B02F8759F0A2CA92E17333FE9F0A3210173E39DA75BE9ECBFFC923EF8DBFF14FB77A9EBCC554364C72A24153AA479DCB4A6AA4C55C91FB0';
wwv_flow_imp.g_varchar2_table(24) := 'E7E7176D4F80B24DDAAB80AA3713887CF1A353D4F6D9551A1B1CA5706856ECFD74EB5C2B7DFEE30F13901A5FD554E9505A53A92A363A63CF6190ED0880257CDCB8299E2BACD1CE624ADE4AF73DE76ED270DFC0A2D587EF0FD0DDCF6F2D7ACCC8CC54EA50';
wwv_flow_imp.g_varchar2_table(25) := 'B8A95C551D986268A966D824623F02E8BEEC90575A48F8568E51BEEA6BEB7EACA8BE5B3D8F3D6EC4C154EA808FF6E61617A86A4F86A6D5B85D221622406C904FE99C64F4F067A4FFF11F961A1BF2C7A66402A552AD831EC3491B3E20672B02E0E650EFA4';
wwv_flow_imp.g_varchar2_table(26) := 'E29A8A04BADAA355F3CB1EFFE6584E61EEA3950CCEC92FD5CEC88B89365A87E21A6D1884B7C6166BD3CA79B62200A6EB94471F327232296B4D9EA1BE29AF7DFC746A797DB5A1ED2D26ACAC564C4F2E76209A67B40ED9F82D039F57960E6C81B19CB0C9C6';
wwv_flow_imp.g_varchar2_table(27) := '6604887EDF473827BF4C7BCB49240DF9AFDA534FB8AF584C58614531453EA9B2D851E3F2F0E319A9D6A1A054BBF2056683C619630249B62280DE399959C9F956FFD77FF718D5356F21E5A78B728A72E5F4AE6F1F4D993B53AD835787E54C9809903247C7';
wwv_flow_imp.g_varchar2_table(28) := 'DB90DE39DEECE47CD6502289F07974FC74D1F1BFFA6DDAFBFA33721AF9F1EA1B73F90505D1562A75C07052518187400A1226DCEB9DE3C9CA30A186D654C9E3D3AEA6F89CA435AD585C6B5B0D814261ED6743BD59911BB7C5CDE6DC7810F0666B27133DC6';
wwv_flow_imp.g_varchar2_table(29) := 'F1C8306B595B1100D3A00AD0EEE8CC8592E6FDCA11D0FF28086682562EC97C356D4500FD8B1B6E1E0219D6DBF4C3C9F09CBD5E91B41501F467278FEEB26D584F70A820B72FF2720CCC0F53E42523C4531192DD86AD0820266854BCC2217B9DA954C35623';
wwv_flow_imp.g_varchar2_table(30) := '2269DD043350ABA142B2DAD42C4B560B2994EBD231203869BF07B75208E5BCA68213DA47B2D25DF67AAFDA35CF528B275CBA33557062C6E2D698477DFDC98409601EBF3CA2899E003313C65C01FAAE74D3477FFF337AFFAFDFB25480CED0FD1190569011';
wwv_flow_imp.g_varchar2_table(31) := '18D7B04C97F80AB002085353457F760A4E4C19D2E8EDCFAE523060BDE57FE87CFBF36B86603033AE61A9C7D810E1AB2CC4C443A0F89171BBB4777F030611203327398F54C46F5DFC358CD27D46773FA5C7387E8DCC57C35604F0A4E909A05DB613813DBB';
wwv_flow_imp.g_varchar2_table(32) := '487BA4BAE5CF5FA0577EFC97A60E2DDF3FA99A9BA3D35DCD5C41649AAF002B406D15AA785CDA27CFF54E4B44153D0186DBFB12119592BA036DF7D476F4BAAB992B88E8B1E421D00A004C5515B7EE0A30DC3F289A4D7CD1C6579823E444FEFB759D2B9263';
wwv_flow_imp.g_varchar2_table(33) := 'BEEDC02D8D003E033E038FC5C5E1FBDA2FEBF04DB0F97CAE6A842B802449723A206681C6FB46E578221BBC11E57247663E1EB4DDA59911ED863011B9C9A81B1C9DA6FEDBBDB268FC1008749713096CC6EF0FAB93002E81ADFE24938058D354B5D53D001C';
wwv_flow_imp.g_varchar2_table(34) := '9499AE3D053A18ED0C89A08D8E545957258BC0D9B0F7D3E47FFA84E4D6E2DFDCFDF575A2B9C855AFB27E1DB9D222C48D5F925663F0F67D3591EDF189A5C6C80946CDB478C45604802FB2DCDAA3BB7DE28C8DBC4443F9D7B45F52BCF9C1A544C525A7BEE8';
wwv_flow_imp.g_varchar2_table(35) := 'F7B74E69BA9537AC37A49DDE36ED532FD96EEDBD0043849B4088ED08E04BD70830FA709802FEC4872C79EB4AC813FD5AB2BF7F887EFAEA0FCC17BEF303F23F1C91BB9427D34BB955DA7BBCB4C2BF807F92C607A39F7A11277E26C00A814C65350C81F433';
wwv_flow_imp.g_varchar2_table(36) := '15C3BA4BF84AF590248936367D6DA5D5535E6FE3AECD860C55063BB4E14F9638B1E857DA536E54921AB4DD150038E588B12AF608FD1DDAAC08D22B0D6B77D75166AE6FA5D55356CF979B45D0D588061FE8B0C3F8DF08996693614B02E479B3559C1F74DF';
wwv_flow_imp.g_varchar2_table(37) := '973F62AB66AC30E24A73D1134F3669B5C590A0BEBE8E1A1B1B5735D4D5D59238DD93F2D7F05493B8F94DDCADB3C1103DECD6D63D72DCA921BF6247AAF68923952A4DE3682723CD43CA74DD5C788EFABEEA8AA3F6D2458B6ACA69CD86E8D7E6C44DE7EDAE';
wwv_flow_imp.g_varchar2_table(38) := '4E9A09AEDE53A768FB76B7B04DE802ADF135E7820DC67C0CB8EF72A798508A08CE48F7907E5889B6EC126C490038A7C0AB2D60DD3A7B9966678C79A0ADE199AF8BA1506436040F9C7574DEA6D09CF6323EDA4E45409B72DBD107F57C3959F4C489DD8634';
wwv_flow_imp.g_varchar2_table(39) := '8DB3FFAD4FAFA8B2723D596ADC6E11DB12205F0C83B02E0087CD4CCFD0DD2FDA114D38B87D5EDAFDCA514AF7A4CBB2A6C627A9A3A383C2297C55106DA14DB40D25D2BD6EDAF55B8709BA219D68B873FED6BCC5AF7CDDC92451D966AB6F5B0260C6A22043';
wwv_flow_imp.g_varchar2_table(40) := 'FB586DFBE7D72838A9BDD9948823320AB269D7C9432449E24640089AF08FD3CD9B37293063CC037842E492FF68036DA14D1492C4BD49D38B872953E88474A2213815A0F60BDA63D4C0503991242ADB8CF56D4B00805D24082049914E8ACB7AF7F91BC836';
wwv_flow_imp.g_varchar2_table(41) := '24E45595D0CE6FEE57654D4D4CD2F51B3769707848CD333A32383C28B781B614D98DCFEDA7DCCA422599F0BEEBD36B140E468674922411304C58A88905988800C6A384AB40A1208122B9F392384B8BC51D259DE8BEB8BE92F67FF769C2F81BB2F09349DD';
wwv_flow_imp.g_varchar2_table(42) := '9D5DD4D1759B6602C65C6D2037206441667767B73AA3E5CBCB96DB2EDA14BD2947C10403165C0960C1000008A949444154BEBABE6C53A51465E4113054336C18B13501E0AFE2CC3C75060333429DE20C877CA34256491E35FFDE096D7648081E1D1AA1D6';
wwv_flow_imp.g_varchar2_table(43) := '6B57A9ABBB93FC7EBFB83B88CCA6884331FFE3235FA80B1957852CC8542A63266AEF778F13DA56F28CD8B77D7C459DF9C1AC4F5166AE11624D2DC3F6049048A2529F3644E869EDA0D1EE07863A0537A13B5E3A40BB9E3F48D9CA8F64883E3F34384CEDED';
wwv_flow_imp.g_varchar2_table(44) := 'ED74F9CA15BAD3D343830303E41FF3D394B85798990DC937CE61B1C5374D9187632883B2A883BA90211824EB8B175C9AC4BD07DAC2AF38CA99066DB0EADB7B5D4CA946E5013360174DDA76677B02C0735819CE746B4F895EF8DF33343D3C8E430606315E';
wwv_flow_imp.g_varchar2_table(45) := 'AEADA0BDAF3F2DEE0DF61186288A70DC7F3C149DBF5B90A0BDAD9DAEB75EA3D6AF2ED397172F89F0A5885F91F3700C6550167594FA59F9D984B17EF3EB27A850AC4590203519F83725B0B8F4F627AA449F3B8380999A61E388230800FF5564158BF1AC84';
wwv_flow_imp.g_varchar2_table(46) := '2885C49AC0A5FFF9986683C67F3C4B92242AD95C4507FEF0596A3AD942EBB7D592574C9DCA0DC7B1419D0D3B6A6519FBFFE0592AAE5F2BBA7D44FF38C42C5B1444BBF8B3D3EA8D2F667C80D5B2156D52C03104C0CBDCE582048ADFC606FD74ED17E79564';
wwv_flow_imp.g_varchar2_table(47) := '52F68535655477BC915AFEE405DAFFDA096A38DC48EB77D453D9C64ACA2D2990D712DC5E0FE5AD2994F336ECAC93CBEC7FED19B94EEDB14671C62F4B8A6E8AD0D6B7CFD1C4F09892A4CAEC12F59E49CDB471C43104800F7159CFCFC841540EF7DB7AE8CE';
wwv_flow_imp.g_varchar2_table(48) := 'F99B723CD99BAC35F954D9544B75C776D0B6170F50B3B8893DFAFD97E8C89F9DA43DAF3D25E7D53EB9532E93B52637D9EAC8F2BBC58480FE61C102814D963BB2CA2D1770C0C65104803F4B7D05E44D77232A87EB67BE32FCA658166CF2CD48D703BAA97B';
wwv_flow_imp.g_varchar2_table(49) := 'DC0198AC11D8985C6DC3D5731C012431925E9BBD46BBCCCFCDD1C5FF3B93849B62C37D6598404C00C0664520A63CABB24B05329292E598BDE30800CFE27EA03AB74C25413010A4B33F7A9FFC770770D8D60136C2564C04C05074FE753A2C90E7A4E04802';
wwv_flow_imp.g_varchar2_table(50) := 'C0C11E573A2D24C1B9B74E51EFA50E1CB665B877B1836023080F03D1F981014E0848AF4658ED361D4B00000F12CC3BFB89E150EB875FD08D5F7E417361E3A748D1E66A04D8029BAE9EFA42FD6A04DE9780EDC0603574324B9B8E26009C80B3DF86BC8A79';
wwv_flow_imp.g_varchar2_table(51) := '37C6582DBEF01F1F51686AF55E76816E4604D8005B6093222F23DD43EB73CB09B62B794EDD3B9E00707C9AE4A2753965841550A411867A07E8ECBFBE479303D1AF2220D36201BAC306D8A2A80E1BAB85ADB059C973F29E0910F53E9E7AACCA5943FAA747';
wwv_flow_imp.g_varchar2_table(52) := 'A7C627E9937F7B8FDA3FFACAB07709A2CD2575179A0CC83A4377D8A0348687DB60A34BAC562B794EDF3301743D40121381980BAFCE2D556788E666C374FBC20D3AFD4F6F53D799AB14123346BA2AA68A86A667A8F3E3ABF4AB1FFE5CD619BA43C1C8CD6E';
wwv_flow_imp.g_varchar2_table(53) := '29956416080B2564718822B08A04886A60C21D3EAEB551DC17E8BF2E8167666E9D6BA5D3FFF873EA39778390368BEA78DF193A9DFEE1DBD476BE557D6700FA61E51BB6C026A439CC478009301F0F3585215179561161A604ABA4CA01CC9FDF10ABC767C4';
wwv_flow_imp.g_varchar2_table(54) := '150153A6AB794540DBBD97DAE963D1F1A1137453F484CED0BDCC5748B045C9E7FD7C049800F3F17824852FCD61C604432349D2860F0131CE6E1553A6A7FEE1BFE9E25BBFA27B17DA687AC8E847AC1F5187A686C6E4B630B383B65B3FBC4078E95F292949';
wwv_flow_imp.g_varchar2_table(55) := '124157E80CDD957CDE2F8E001360715CE6E54A62E48C9BE34DF96BA938335FBD3F900B89B583813BFD74F5A38B74FACD77E8937F7E873A4FB7D2D8BD41C2D7A4E532096C2003B26E9FBE22CBFEF8CD5FC86D0DDE7DA0CEE9433CC6F9D00D3A4257E88C7C';
wwv_flow_imp.g_varchar2_table(56) := '0E8F478009F0787CE61D4D13D3A578C5129DAC4C0C8FF42FD928052746C6A9EDB3AB74F6DF3FA0FFFF9B9FD0A76FBE4B977EFA6BBAF9FE05EA3E7B9DFAAF76D368CF43C2F338B88F40401C7938863237DEBB20D7F9F48D77651990D5FED935826CA51D65';
wwv_flow_imp.g_varchar2_table(57) := '9FE5CE200CD5A01374838ECA31DE2F8F001360798C162D91EFCD96D70E6AF22BA9C4974F9E34ED09537D85F121BFFC89C1EECBED74F393CBF4D5BBE7E8FC4F4ED1E937DEA10FFFEEBFE480F87991876328D373A55DAE333EFCE81A449ACB4579DE2CF9B9';
wwv_flow_imp.g_varchar2_table(58) := 'FDBA826AAACA291569ED5390FAB639BE3C024C80E5317A6C09ACA6E2EB099869D928C8502EAE0C983D5A8A108F15B6C441C8C21C3E9EDBA9CDAF1267FC62F995459718EF2F5185B363448009102350B114F3B8D2E5B331480042E00C2DCFC40852445E36';
wwv_flow_imp.g_varchar2_table(59) := 'C9203C8680E770D25C11E8D189D1C131940171308EC7F0AA4A2CCA2932B0C71CBE4FF7EB37B1E8C365964720E285E5CB7189152080CE8D99180C974AC574649518AE6076A626AF927026DF5CB88E401274701C0371308E47F92C77A63CAC828C1534CD55';
wwv_flow_imp.g_varchar2_table(60) := '624480091023505CCC9E083001ECE957D35A6536C5980066F308EB935204980029859B1B331B024C00B37984F54929024C8094C2CD8D990D012680D93CC2FAA41481141220A57671638C404C0830016282890BD9150126805D3DCB76C5840013202698B8';
wwv_flow_imp.g_varchar2_table(61) := '905D116002D8D5B36C574C083001628229C1425CDDB40830014CEB1A562C15083001528132B7615A049800A6750D2B960A049800A94099DB302D024C00D3BAC61E8A99DD0A2680D93DC4FA251501264052E165E16647800960760FB17E49458009905478';
wwv_flow_imp.g_varchar2_table(62) := '59B8D911600298DD43AC5F521148220192AA370B67040C41800960088C2CC4AA083001ACEA39D6DB1004980086C0C842AC8A0013C0AA9E63BD0D41800960088C0B8470D2320830012CE32A56341908300192812ACBB40C024C00CBB88A154D06024C8064';
wwv_flow_imp.g_varchar2_table(63) := 'A0CA322D830013C032AEB286A256D3920960358FB1BE8622C00430144E16663504980056F318EB6B28024C0043E164615643800960358FB1BE86226020010CD58B85310229418009901298B911B322C00430AB6758AF9420C0044809CCDC885911600298';
wwv_flow_imp.g_varchar2_table(64) := 'D533AC574A106002180133CBB02C024C00CBBA8E1537020126801128B20CCB22C004B0ACEB587123106002188122CBB02C024C00CBBACE1C8A5B5D8BDF000000FFFFA0B2FFAF0000000649444154030001DA339714C0DF3A0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26246226285666040413)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D07741CC799E7BFEAC12047022091C10C46102448108C1245052BCBB22982B4AC15D3C97BF7DE9EDFADF7F9CEB7F6D161EFFCEEBCEFEDED';
wwv_flow_imp.g_varchar2_table(2) := 'BEDBDD5B3168AD158369CBB225DBA2255381620298930806900008102008220E086030D35B5F031D000C11667ABA7BA63FA06BBABABAFBABAF7E55FD9FEAEA3002D01F112002B625400260DBAAA78213010012006A0544C0C60448006C5CF954747B13C0';
wwv_flow_imp.g_varchar2_table(3) := 'D2930020050A44C0A60448006C5AF1546C228004480090020522605302240036AD782AB6BD09C8A527019049D09C08D8900009800D2B9D8A4C046402240032099A13011B122001B061A55391ED4D405B7A12002D0D8A13019B112001B059855371898096';
wwv_flow_imp.g_varchar2_table(4) := '0009809606C58980CD089000D8ACC2A9B8F62630B4F424004389D03211B0110112001B55361595080C2540023094082D13011B112001B051655351ED4DC057E949007C51A13422601302240036A9682A2611F0458004C017154A23023621400260938AA6';
wwv_flow_imp.g_varchar2_table(5) := '62DA9BC0C34A4F02F03032944E046C4080046048255F7BFAEFA3CEBCB43BB97CDDEE8CF2B25DB9E7BEF9F3296736EE9E717CDDAE39C737BC59786CFDAE45C737BE594CC17A0CA4BAE1758475857586758775887589758A753BA4BA6DBF684B0138B9FEAD';
wwv_flow_imp.g_varchar2_table(6) := '69E5EBDF7CB97CC38E1F9E28DBF15EF9FA1D67CACB76D6F120B624C575BBA3BD2DE0F0DE01106B7ADCEE2AB7D77B55708897045138E760E229C12B9CA4603D0652DDF03AC2BAC23AC3BAC33AC4BAC43AC5BA2D2FDB29F25087752ED53D6F03D8162A36EE';
wwv_flow_imp.g_varchar2_table(7) := '9A6A4735B08500946FDC5DC42BFDFBE51B767EC6E79D5EE6B90E4CF81588EC070CD88BC05811AFFC2C1E68B207812CAC738675CFDB00B605D12BDEC0B6C1C3A7E5653BFEFAC4FA9D0BC205C548E5084B01B8B4EE1791151B773FC32BF21FCBCB76D680D7';
wwv_flow_imp.g_varchar2_table(8) := '7B8643F81188B09ACFE378A08908F822806DE31100F663C6E02C6F3B55E51B76FD5D79D98EB5D8A6200CFFC24A004EADDB319D9FF3FD4F97A3A34AF47A7F07C0FE1C007279A08908F843600A88E27F06601F639B3A51B6F36FB08D4118FD85BC005C5AF7';
wwv_flow_imp.g_varchar2_table(9) := 'FFE22BCA766CE69573D8E360D7F839DF7FE3F593CD034D44404F02D90CE07BD8C6788FE0F3F2B29DAF63DBD33303336C85B400F083FEAB2E47CC7111D84E5E392BCD004879DA91005BC54BBDDB25C47C7A62E3AEA778DCB2D3688E85A4005494BDF96879';
wwv_flow_imp.g_varchar2_table(10) := 'D9AE63FCA07F977FE3CF1DAD90B49E08048500138B9957FC10DB22B6C9A0E41164A3212500D8E5E223F97B45103EE1077E6990D99079223046026229B6C9F2B21D6F631B1DE34E96D82C640480ABEC729723FA1C1FC92FB304397282080C23C05E7539A2';
wwv_flow_imp.g_varchar2_table(11) := 'CE1EDFF866F1B055164D080901E0D7645FE3DFF8FC5B1F6C79B38645DB0EB9E593009B267885A3FD6DD6E70686258E25234B0B800822E3037D7FC3AFC9FE2B2F4C240F341181502010896D96F75A7F6C75672D2B0078E34545D9EE5FF281BEEF591D22F9';
wwv_flow_imp.g_varchar2_table(12) := '47047C1310FFBA62C3CE7FC5B6EC7BBDF9A99614804F1EDD1EE17274FC8A77FB5F361F11794004FC27208AF01A6FCB07B04DFB6F25787B5A52006233727FCE8BFC1C0F3411817020F0425C46CE6E230B32D6BC2C27001565BB7ECABBFD1BC65A00DA8E08';
wwv_flow_imp.g_varchar2_table(13) := '840601F62AB66DABF96A2901E0E74BDFE6037FDFB51A24F28708E84100DB36B6713D6CE965C3320250F1CA8E15FC7CE96FF52A18D921025624C0DBF8CF4E6ED86999DBD62D2100384A2A0A8097FA2CE18F151B0EF91436041C1E1176639B0F5689C663D7';
wwv_flow_imp.g_varchar2_table(14) := '12075C97A3F347006C1AD01F11B001013EC635BDBFCD9B5F58D305A062FD8E79FCDCE83BE6A3200F88807104B0CD9FFCC6EEF9C6E5E83B27D305C0CBE027DC35070F3411013B1170783C1ED3EF14345500CACB762D67F85E363B553B9595080C10C0B6AF';
wwv_flow_imp.g_varchar2_table(15) := 'F780E080E931CF4C150000F1FF8CD953DA9008842101AF28F5804D2B9969027062C38E9778A997F3401311B0338147CA37ECF88A59004C130026B26F9B5568CA9708588A80C8FEAB59FE982200A737EEC8E705C65774F3194D44C0F604569F58F7E69440';
wwv_flow_imp.g_varchar2_table(16) := '29F8B3BF2902E0F6B24DDC59C6034D448008003070087F0626FC192E00FCFA271EF8AF9B5056CA92085896003F285E1B38360CF5D1700138B17EC7525E583C0530B4A0941911B0388129786C18EDA3E102E0600E1CFD37BA9C941F11B03C01C604BFAF06';
wwv_flow_imp.g_varchar2_table(17) := 'F85B38C3058077730C2FA4BF70683F22603001C38F0D4305E074D9CE2C0EB490079A8800111842809F1A979C5CF7FF9386240775D15001E8037892978697937FD2440488C050024C141C4F0F4D0CE6B2A102208A8C7ECD2798B549B6439E80178447C75B';
wwv_flow_imp.g_varchar2_table(18) := '8840B61702D979DCFB32B168DCFBD00E44C04E040C3E460C130071FB7681F7FDE9FCDF4E8D99CA3A6E02FC18998FC7CAB877F47307C304A0E26A3E1EFC317EFA49BB1101BB10883D55993FD3A8C21A2600A2D74BE7FF46D52AE513D20444AF67CCA7CA81';
wwv_flow_imp.g_varchar2_table(19) := '16D4300100911956A840A1D0FE44C054024C30EC58118C2A280371B25179513E4420940978C13BCB28FF0D130060906154A1281F2210CA041830C3BE2C8D1300200108E54649BE1B4A604C5F967A786488006CDFBE1DF349D5C361B241046C4060825197';
wwv_flow_imp.g_varchar2_table(20) := '02F1C00C3ACFC74FE7C6F14C2278A089081081D109384F9DCA8C1E7DB3C0B7304400E204C111B8AB648108D88780C311196944690D110021C16148618C004679100123088C76CCE8E5832102E01619F500F4AA31B2630B02461D33860880B7CF4DE7FFB6';
wwv_flow_imp.g_varchar2_table(21) := '68B65448BD081875CC1822001EA01E805E0D83ECD8838051C78C2102E0A453007BB45A2AA56E04463A6674CB841B3244001808340808F44704C64E20AC7A00003D632F396D4904880078A1D7908173437A00549F448008589300098035EB85BC22023E09';
wwv_flow_imp.g_varchar2_table(22) := 'E89D4802A037510BD9EBF5F641476F173477B7C11DD73DA8EE68809BEDF570BDF5365C6BAD852BF7ABA580714CC375B80D6E8BFB74BA1F00DAB05091C8159D099000E80CD42C731ED12B1DEC4D0F5AA0A6A3112A5B6AA0AAB50EEA3A9BA0A9AB15DA7A5C';
wwv_flow_imp.g_varchar2_table(23) := 'F0C0DD033D7D6EE8F37AC0E3F52AAE62BC8FA7E13ADC06B7C57D6E77DC956CA02DB489B65150302F65678A843401128010AE3EAF28F203BB53FA66BFD6522B1DECCD0FDAA1CBDD0D225FA757D1D016DA44DB28289817F614DA7A3A017DD02B1FB2633C01';
wwv_flow_imp.g_varchar2_table(24) := '1200E399079C638FA7171ABAEE4BDDF83BAE66E99BFD614613529360D2942C985C38030A562C80F96B97C082A797C3E2971E81D2F56B61E92B8F41F1732B61FE9A25306B59214C2B2A809C19799096950E7149F810A76FCBD853C0BCF1F4017D419F7C6F';
wwv_flow_imp.g_varchar2_table(25) := '49A97A1108861D128060500D92CDAEBE6EA8E5DDFB9B6D77A0B5BBC3E7B7FC84CC34E9405FF1CDA7E0C9EFBC02CB367D05167C6D15CC7C7211E42F9B05990BA7C2A4B9B930617A0624E6A641525E3AA4CECA86CCE2A990B762364C7BBC08E6BCB80C166D';
wwv_flow_imp.g_varchar2_table(26) := '7C0C566C7B4EB2B1E2D5A7A0607921244F9C30AC64D83B405FD0A7DACEBBD0D547977C8741B270020980852B47760DCFBB6FB5DF819AF64670F1EEBD9C8E73C61864CDCC83054F2D85357FFE222CFEC65AE9408F9B94CC57331E029D18C4652443FEF2D9';
wwv_flow_imp.g_varchar2_table(27) := '50F2DA13F0E8B75E84F98F9740C6F4DC61865DBD0FB88F0D80BEA2CFC336A004CB112001B05C95A80EF57ADCD2C184E7DDDD7DBDEA0A1ECB9E35194ABEFE28ACFDF6D760DE0BCB60D2FCC9E08C0BFE3B2422E3A321B3680A14BEB41C1EFFF6D761F1CB8F';
wwv_flow_imp.g_varchar2_table(28) := '4236F785BBA44CE82BFA8CE30458066505452C478004C0725502D2C05A233FC7AFE297ECF060525CE4DFF639B3F261D5A66760EE734B2179F224101C86DC30A6B8A08D08110E98307592E40BFA945D90A75D2D8D4D6019F0EA010D160E4233EE8560ED20';
wwv_flow_imp.g_varchar2_table(29) := '04CB30D9F58FC0037E0E5DD556072DFC1C1F44D54676011EF84FC39CE74A212635415D619118FA34F7F9659238654CCB51BDE265C0AB07788F41371FBC545750CC0A044800AC500B033EE0CD37D86DC66BF203499098960CCB363E01739FE707FE04EB1D';
wwv_flow_imp.g_varchar2_table(30) := 'F8B29FF21C85A0F0AB2BA0945F5D484A4F9193C1EDE9934E675ABADB95348A984F8004C0FC3A00BCB146BAD1A6AB15E46FFDE8D868287A7A1994BEFE2424640D1F7DB780DB23BA90C8AF2EE0A061211F9C8C8A8DEADF96F7061ABB5AA42B195E51BD11A9';
wwv_flow_imp.g_varchar2_table(31) := '7F257D9A418004C00CEA9A3C7190EC665BBD74F38E9C8CD7ED576C7D0626CEC5736A262787DC9C3106197C7072E5E667213D2F53F11FAF6454F13263D995448A3C9440305790000493EE28B6BBF875FD9BFCF29EB6CB3F6B6511BF6EBF121C91CE51F60E';
wwv_flow_imp.g_varchar2_table(32) := '9DD58E682714AD5B05334BE7294E6399F17221325012296238011200C391F76788B7D162B71F6FA4C114263058FCD26AC82B2DE08BA1FBADCF9DF73931C660F2CAB9B0E8B91500BCACB89157140119B4F7BA709182090448004C80DEDAD309781BAD7CBE';
wwv_flow_imp.g_varchar2_table(33) := '8F97D3F096DC09D3D56EB2096E199265DAAC1C2879F951C0324B19F27181FACE7BD2330DD2327D184A8004C050DC00F8886D83AB59C91507C870943F31274D490BF748F2E48980CF2138A3D4D39C3B5DCDE0723F08F7A28FBB7CC1DE810420D88435F6BB';
wwv_flow_imp.g_varchar2_table(34) := 'F8357E7CC4564EC20360E986C7216E62929C649B797C660A60D991815468DE13B8DDD904781F84B44C1F86102001300433003E2D77BBA351C9CDE18C8092F56B213A255E49B35B24362D11167F6D0D200B2C3B8E87E0C34E74750069181348000CE0ECE5';
wwv_flow_imp.g_varchar2_table(35) := 'D7BC6B3BEE4AB7F8627638E0B7E4E5476CF9CD8FE5D78684AC1469F0139960BA970F0CE2538538C7650AC1254002105CBE92751CF0C3CB5ED2021F0D5FFCE26AE9515C69993E20293F1D163DCBAF0E0CB0C0BB061BF998C0C0A26D6746149C0420C894F1';
wwv_flow_imp.g_varchar2_table(36) := '725F476F97924B41E95C489996A12C53A49F406A41364C5F32A77F817FB6F5B8A4579CF1284D412440021044B8788B6F63D77D2587E48913206FB9DAC895151491084C59351792D292A5387EDC71DD936E93C63885E0102001080E57C92A1EFCF2B92C0E';
wwv_flow_imp.g_varchar2_table(37) := '7415BEB0021863D23AFA184E800902143EBF02E47B0490DD5D8D800EDF8352022540021028C187EC8F97FCDA7937565E3D7BD502884E8E951769FE100231A9F1306B45A1B2164F05EC7869500110E408094010008B2082F6669FC4D464C82C9A1A849CC2';
wwv_flow_imp.g_varchar2_table(38) := 'D36476F174884F49540AD7C0070491A9924011DD089000E886523584DF5ADA6BD9F39E5E0AD8BD55B7A0D8480490D5BCA74A944DF0F70AB4BD29650545022640021030C2E106EE6B5E7A9133670AC467A8035BC3B7A6145F0412735221A7205F59D5AC61';
wwv_flow_imp.g_varchar2_table(39) := 'AA2452246002240001231C6C002FF929DFFE8CC1F4D5EAF9ECE02D696934025357CD073E6A0AF8874CEDF2AC0096D7A84002A033697CAD976C3277CE64C0B7E8CACB341F1F81E8E438C89999A7EC44BD0005856E111200DD5082F4208BF62DBE534AE7E8';
wwv_flow_imp.g_varchar2_table(40) := '68DD9EA62697CE560A8E3F4FD64D2F165578E8112101D083E2800D7CCE7F200A1953B3C1CE0FFAC81C029DC7A6270D7A9D989671A0B6697F0012009D5A01DEB4D2AE79B34D4EE1349D2C9399BC052ACBF69E4E7E91550C5B2846178C044027E23840858F';
wwv_flow_imp.g_varchar2_table(41) := 'B3A2B9882827244F9988515D83C7DD07573E3C094776FC0EFEF8B3FD706CF787507DF44B5DF3188FB1EAA397251FD017F4A9F2E029F0F679C663624CDBA64CCF8088C808695B14DACE5E7A71880443870F12001D20A289D6DE4E9C4921A7600A080E7D7F';
wwv_flow_imp.g_varchar2_table(42) := 'B1A7AFC70D27DEFE086A2EDE00576B7F5E1DCD6D5079F43C9C7FEFA894AF911F177EFD05CF9D94875B0000100049444154FB02A00F982FFA547DE13A94FFDBC7E0EDEDC324DD82E07040F6CC7CC59EB6A7A52452C42F0224007E611BBC13DEA5863D0039';
wwv_flow_imp.g_varchar2_table(43) := '35537A9DB7BCA4CFFCD207C7A1F3BEEF1FD568B85E0BB5E557F5C9680C566A8E57C29D1B753EB76CBFD70A5F1EACF0B92E90C4CC39AA00E06BD5907920F668DF7E022400FD1C02FAC4D1697E622AD98888744242B6BE3FE4D1DDD2098D37EB25FB0FFBB8';
wwv_flow_imp.g_varchar2_table(44) := '7EE2D2C356E99E7EEDC4C5116DD655D6404FBBFA08F4881B8F7165426EDAA037073D18F263A9633463E9CDCC708E044007EA5D7DDD8A95F47C7CB32F5396F58874DDF3FDCDAFB5EDEEE9859E367D0F3AAD7D39DEDDDA053816212F3F6CEEBADBF6B0557E';
wwv_flow_imp.g_varchar2_table(45) := 'A533C6202D471D579144D72F4BB4939600098096869F71FCA51B79D7D43CB591CA6981CE9DF24F6B8D62C8191F35CA1681AF8E1C631ECED8E8C0331B62212D7F9292A2155D259122E3264002306E648377C05169EDCD3FC94178BD77ECC424A5FB3B3877';
wwv_flow_imp.g_varchar2_table(46) := '75694256BAEE038FAA7535264438202523554DF011C3AB2078FDDEC7AA809292B2D395FD510090BD924011BF089000F8854DDD497B671A1318C4A425AA2B758AE1CB4466AF2E1AD1DAACC7168DB85ECF95B3D6168F686ECEAA222E58FA37ADB8499AD7A7';
wwv_flow_imp.g_varchar2_table(47) := '8BFD6F5A1ED191105A6996ABFAD792592531295FB7C7ADE41C979C008CE97BFE2F1BCF5A380DA6970CBFB538825F1F5FF0D452439F384CC84C81429E270A93EC9F3C471F3382F4EE032608109B142F67056EAFBE971B15C3368A90000458D9BD9A469890';
wwv_flow_imp.g_varchar2_table(48) := '9A1CA0B591779FBA7A3EACDAFC0C2C7C6E39CC5DB3088A5F5C05ABB63C0B93E64F1E79C720ACCDE079AEDAF20C2C7A6195E4CB22EED3EACDCF02FA1884EC14930913D41E56AF87044001E3678404C04F70F26EDA6F216DE394D7EB3D8F999000E9B37221';
wwv_flow_imp.g_varchar2_table(49) := 'BB7806A4CEC802679CFE836D63F539323E06D2666649BEA4719FA227A8DFCE63B531DEEDE227A8A7016EAFDAFB1AAF1DDABE9F0009403F07BF3F95F7FD730B91F1E61D8C3C7B5B4CD109314A39DD5EFD6F3B568C1B1831332B128000E97B45AF622122D2';
wwv_flow_imp.g_varchar2_table(50) := 'A9C429121C028EA848C5B096BD924891711120011817AEE11B7BB402104502309C90BE294E3EE8295BF48AFC5280BC4073BF089000F8854DDDC9AB15004DE354B7A0989E0422A25591D5B2D7330F3BD9220108B0B63D5EF5144020010890E6E8BB0B4E55';
wwv_flow_imp.g_varchar2_table(51) := '00B4BDAFD1F7B4E616667B450210680D682EFB33A65908D42EEDEF9380A8E97189F213583EB7A4C4B1102001180BA511B611403DE8C7F290CC08A668D51808F4BA7A94AD1C4C50E214F18F0011F48F9BB297A069841E9D5F84A164421185406FA7FA3620';
wwv_flow_imp.g_varchar2_table(52) := 'A6115F65038A8C8B0009C0B8700DDF789000B8F5BB33CDD3EB86EA6397E1EC2F0F8774A83EF6E5981E1F1E4ED6774AAF4B7DF4DA218476F3F55D426353896080BC05CD797F6F97DA3D0DD02CDCBBD60095472EC0DD5BF5211D2A8F9C87961B7702C5A1EC';
wwv_flow_imp.g_varchar2_table(53) := 'DFEDA21E80024387080940801023048762E1C1C0BBFA94840022A23B7C6E73C5F719068062D0AEDD9A5300A7D0FFA2D0411BD0C2B80890008C0BD7F08DA31CEA6529574BC7F00DFC4C894D551F7A71464742F12B8F8654888852EFD8D396C54F1CCA6E5A';
wwv_flow_imp.g_varchar2_table(54) := '01887490002860FC8C9000F8094EDECD29A802D0D932FAABBBE4FD469B47A7C4299BB8BB7B61F2538530F5C5452111F2D6CE83BE9E5EC57F7C8049590830F2A0C3A55888D4B057124324621537490002AC89484D0FA0939F02883ADD9E1A191F030ECD8D';
wwv_flow_imp.g_varchar2_table(55) := '45ADD71A03F4D4B8DDDBAE37289945F0328CF59566CA4E0F89205B7CF7A1BC5ACB5E4EA3F9F80890008C8FD7B0ADA31D6A5717F8C1DFD5A45F2F20292D59C9EFBEE6A052122D1A69D1F89A3451BF3724BB1A5AD5123380282D7B750DC5C6418004601CB0';
wwv_flow_imp.g_varchar2_table(56) := '7C6D8A5701A223541168ADBDEB6B33BFD2D2266729FB551D19F955DCCA86664744802A7EF95276237D72A61C0D78DE745D7D357A4C441420FB808DDADC0009800E0D20CE19AD5869AED6AFAB9E394F7DD34FDB9D6668BDD2A0E463D548CBA57A686BB8AF';
wwv_flow_imp.g_varchar2_table(57) := 'B83749F3831E4AA29F91FACA5BCA9EB15C009485108B58C95D12001D6A2326421580A6DA467E26C0BF0675B01B951803699AD78C57BE5F0EED571B2D1DAE7C50AE943C3D3F03B00C4A420091EE964EE527D1D04CAC86392E53F08F0009807FDC06EDA5FD';
wwv_flow_imp.g_varchar2_table(58) := '36C2E701DA6A9A06AD0F642167DE3465F79AB3D7E1E00FDFB174B87DA14AF157EBBB92E867A4B96AF0CD445AD1F5D324EDC60990007008814E783B70ACE634A0E1CB9A404D2AFBA7CDCC86687E454049089108BEBA2B75867EE7FF0D576B9592E329179D';
wwv_flow_imp.g_varchar2_table(59) := 'FF2B38028A900004844FDD392952BD6E5F57590D5E8F3EEFAB13221C30678D71EFFC574B14586CCE9A6240DF03B3D2BF775F8F1B9AEBEFF52FF0CFA4A8E0BF7C94671394C96A46490074AA91042E008CF16B53DC1E9E06B4DED4F16A40410EA46A7E15C7';
wwv_flow_imp.g_varchar2_table(60) := 'C14561EEBCB9B068D1224B04F4057DE24597A6D49C89803D176941878FE6EBBCFBCF2FB1A229C618C43B63314A41070224003A404413D8254D8C541B66EDB9EB98AC5B98F544B162CBD3E781AA5B37A14FD4A797A118F623823EA02FE893BCFB9C2716CB';
wwv_flow_imp.g_varchar2_table(61) := '515DE677BEAC56EC2472A145D64A0245022240021010BEC13B27472528098D37EBA1EBBE7ECF06C4A525C15CDEAD963378D0D905B7AA6F81D7C4B7E260DEE803FA22FB35EFF1C51093AA7290D3FD9DBBEEB64B4F43CAFB2753F75F46A1CB9C0440178CFD';
wwv_flow_imp.g_varchar2_table(62) := '46F0E694186754FF02FFACD6DC10C317039EB28BA7437EE10CC54EFBFD36A8A9D56FC051313C8688C885A7A6B61AD0077973F42DAB48BD6A21A70732BF75E2B2B23B0EB422632521C4225674970440E75A498B567FB9A6F64A35F474A8CFAFEB91D5CC27';
wwv_flow_imp.g_varchar2_table(63) := '16425ADE24C5D4FDA666B8596DECE90076FB6FF2DEC7FD26CD0D3F53B3017D531CD321D2DDE682BAABAAC0A546AB4F48EA609E4C700224001C829E539C3306A222069E10E40357559F9FD7D33C30C660C1575742BCE637F25A9A5BA0B2B2123A1FA84FCA';
wwv_flow_imp.g_varchar2_table(64) := 'E99AA9C698ABBB4BCAAB95E7292727F0D39379CF2F937C93D3F4985F47769C21DAC2DBAD912DC629E8478004403F968AA5B468F5219EDA2F6F41477D8BB24E8F08FE2A6FC9C6B58077DAC9F67ABABAE1EA95AB50D7501F9471013CDF47DB955F5602E625';
wwv_flow_imp.g_varchar2_table(65) := 'E78B3E2C297B0C1C4E879CA4CBBCFD7633D4576ABFFDD59E952E199011890009808441DF8F047E3500BFB164AB973FAAD0EDF660D966447424147D7D35CC5C365F4E029E0934D637C0E5CB97A0A1A911DC62E0EF28747BFB245B68136D631E728605CB0B';
wwv_flow_imp.g_varchar2_table(66) := 'A168DD6A405FE4343DE6A2D70B170FAAB71423CB04CE540FDB66D9B06ABE240041AA99CCB854C5725B530B349EBBA92CEB15618CC1E41573A064DD1A706A7E96ACB7BB17EA6BEBE0D2854B50557B0BDADADB603CBFA283DBB6F27D6ED4DC844B172F49B6';
wwv_flow_imp.g_varchar2_table(67) := 'D0A6ECB7332A1296BEF218E42F9F0D8CFFCBE97ACDEBCF5681F2721506A065A9571E64A79F0009403F07DD3FA31C919012AD5E0EBBF4D919C0412DDD33E20693F327C2CAADCF42C1F2F910A111026F9F075AF940DD8DEB37E0EC99B370F1CB8B70B5EA1A';
wwv_flow_imp.g_varchar2_table(68) := 'DCBA5D0D758DF570F7DE5D686CBA2BC5310DD7E136B86D15DFA7ED5E0BA00D9E853445F003BF604521ACDAF62C24E5A54B697A7FF4B475C195C3E714B313A212E9B97F8586FE111200FD992A16D36392417E6928DE1D78EEBD23A0D72DC24A260311674C';
wwv_flow_imp.g_varchar2_table(69) := '14FF469E038FBCF13CCC79642144C5AA9723073681DE07BDD0D9DA01F7EF3643635D03DCAEB90D75B5B7A538A6E13ADC46DE5E9EA3ADB96B16C123DF7A1EF297CDD6BDCB2FE7836CCEBC7758798D38B24BE30CE5F534D79F000980FE4C158BF89050567C';
wwv_flow_imp.g_varchar2_table(70) := '9AB28CA702559F05F7C51E8E4827E42C9909ABBFF5022CDBF82414AC58D07F1B313F5D501C192DC2B7C55B8F67AD2C82E5DF7852B2955D3C830FF405F7259CD7FE740EDA9BD4B7FE20BB70B8EB6F34DC66AE270108327D7C6E3D35461DC1AE3A7D059AAF';
wwv_flow_imp.g_varchar2_table(71) := 'DD0972AE004C1020212B857F63CF82E20D8FC1DABF78194AD7AF8585CF2E87D9AB17C29445B32063462E64CECC83A9C5B3A5345C87DBE0B6B84F5E6901C467A648B620C87FF7AEDC86EAF3D7945CF09B1FD9290914090A011280A0601D6C144F05B47708';
wwv_flow_imp.g_varchar2_table(72) := '9EFDFD51E86C50BFE9066F1D9C25BC7498989B06E9B37321B76426CC786C0114BEB81CE6BFB00CA6AF2994D2701D6E83DB06C70BDF563B1B5BE1ECC1E3CA4ABCE32F4D239ACA0A8AE84E80044077A4BE0DE6C44F1C341E5071E01074DDD3EF05A2BE73B5';
wwv_flow_imp.g_varchar2_table(73) := '7EEA83E60E28DF7F08BCEEFE079B9C8E08C8890FCE00A3F56918EF21098041CC1D4C80BCC40C1018BFAEC5F374F7B8A1E2C027D0DD1AFCBBF77876969CBA5B3AE1C4BE3F415F6FFFAF20219BDC84499C51F8344B4B82D73845A43530821D8D14F8B75BC2';
wwv_flow_imp.g_varchar2_table(74) := '44902F9DF7B8BAE1D8DB0701BBC060B33FD7DD5638F66F1FF12B133DFD25E7BA88073F32EA4FA04F2308900018415993070E6C65C5A52929D813C06FC1F65AF58D37CACA308DB4DFBE07C7F67E0C6ECDAF072193187AD3AFE1354E02603872007CA94586';
wwv_flow_imp.g_varchar2_table(75) := 'E64E41BC47E0C42F0EF1AB03EA7BEF4D70CB902CEF55DE86139A737ECC145920138C533096000980B1BC95DCF0C516399AD301FCD9AB53BF390C559F5F00BC175ED9304C2258A61B9F5D80D3EF1F012CAB542CDEED4706C8425A0EB38F50280E098089B5';
wwv_flow_imp.g_varchar2_table(76) := '14EF8C81BC047560105DB95E7E192AF61C02BC251697C321E04067F9DB1FC38D0AF5E51E38E097CFCB8E0CC2A18CA15A061200936B0E7F5360725296FA0E01EE4F6B43337CF1D61FE076C535C06F4E9E149213FA5E73A2120EBFF57BC0BB20E542E0FB12';
wwv_flow_imp.g_varchar2_table(77) := 'A6F032D339BF4CC4BC39098079EC959C71E47B7262262469DE7787E302973F3B0DC7DE3AA8FBFB04948C8318E9A86B86A3BB3F842B87CF82D8E755724A8E4E002CAB935F11511229621A011200D3D00FCE98F16B83997C60303B3E1D1863CACACEFBED70';
wwv_flow_imp.g_varchar2_table(78) := '6CCF1FE1CA1F2AC0ED1AB864A6ACB55EC4CD2F6D5EFE7D39E028BFAB457D292A630CB06C19B11380F17FEB79AEAF47A1628D04C06235852FBE98CABBC7F19131833CABB954059FEFF8006E7C7A017ADAF57DCFE0A08CFC5CC0318BEB9F9CE33EFE0E6E5F';
wwv_flow_imp.g_varchar2_table(79) := '1EFCEE8384C8589896940D38F7D33CED162402240041021B8859EC1EE3ADC3B9FC2A81D311A198C2D3821B272FC367FFF25BB8F2E1496833F9DE017C7CB7E566A3E4CB676FBE0F55A7AE288FF2A2D3E87B5EE224E99B1F1FEDC5340AD622400260ADFA18';
wwv_flow_imp.g_varchar2_table(80) := 'E44D1CBF4A80BD017C2C1607CEB42B6B2EDEE0D7D3FF0487FFF97DB8F5C525C39E2B7077F5C0DD4BB570F1B7C7E0D03FFC1A2A7EF529A02F5ADFA22322017D46DFF1C627ED3A8A5B8B000980B5EA63983778BE8C37C94C49CC02EC11C4697E8414377ED0';
wwv_flow_imp.g_varchar2_table(81) := 'D905578F5F94AE1AA01860CFA0F1C22DC0876C00F4F999727C68E976C55538B5F7107CF24FBF81B37F380AF5576BC0DBD7FF000FFA81017D431F27F3014DF4197DC774BB85502A2F094008D5561CEF11E4264C8229499930213A5179BA502E028A410DEF';
wwv_flow_imp.g_varchar2_table(82) := '199C3B78020EEFFE3D1CFAFB77E1243F68AF7E7C16EE9CA9E2A70C4DFC8AC2FD41A1ADA609EE5DA985BA53D7784FE23254FEF1149C7FF70B38B9E7107CF1E607F0D1DFFE421297CB9F9D81E6BA26AE29834505BBF6A93189924FE81BFA28FB4373EB1320';
wwv_flow_imp.g_varchar2_table(83) := '01B07E1D0DF310DF3738313605A627E7407E6286240678BE3D74C3BEDE3EB8CF0FDA5B672BE1C29F2AF829C32143790E5E000008A54944415438B6E7A341016F413EFDC151B8F4C969DE93B800D5E7AF4343551DDCAF6F82AE36172877ED698C473A9C52';
wwv_flow_imp.g_varchar2_table(84) := '9E9837FA901E9342EFEDD3F009A528094028D5960F5FF1661A14031C659F9A9C0D93E226403CBF828077DAF9D8DCAF24B48536D1F6349E079EDB639E98B75F066927CB102001B04C5504EE48A4100129510980571066A6E4010A02DE6B9F1E9B0C495171';
wwv_flow_imp.g_varchar2_table(85) := '806F25C2C144ECB63B04B5EA1D82209D4EE03ADC06B7C57D705FB481B6D026DAC62B14407F0F25106A2BD456106A9E93BFA3124041C07BED53A39320332E0DF0DEFB297C3011BBED33927361D6847C29601CD3701D6E83DBE23EB82FDA183523DA206409';
wwv_flow_imp.g_varchar2_table(86) := '9000846CD591E34420700224008133240B442064099000846CD591E35623108AFE1822007D1039F88E915024453E1301030938C1D96B447686088003441200236A93F2081B026E66CC31638800185598B0A97D2A88ED0918F5A5698800185518DBB71A02';
wwv_flow_imp.g_varchar2_table(87) := '601A01BD3316229C7D7ADBF465CF100130AA30BE0A48694420140938C3E914C0D1D967BD37588462AB209F6D43C0DBE1099F41C048675C976D6A8E0A4A04742060D43163C829C0DC03AFA09A59FF85763A541C99B01F812094B867E0980982E9C1260D11';
wwv_flow_imp.g_varchar2_table(88) := '00CC520468C03905224004462660E4B1629800F02293007008341181D10830805B60D09F81022092001854A9944DA81330EE58314C000410AE847AB590FF44602881602C3310C2B007207ACF02FD110122303A01038F1561746FF4D982090E12007D5092';
wwv_flow_imp.g_varchar2_table(89) := '95302760E4B16298001417545FE5F5E6E581262240041E4EA06BE05879F8163AAE314C00D8F6ED5E60704D47DFC91411309540303217012E48C74A308CFBB069980048798B229D064820E883083C8480C80C3D460C150011D8A70F293625130122800498';
wwv_flow_imp.g_varchar2_table(90) := '18C602E0F07EC0CB28F24013112002C309884E80DF0E4F0E5E8AA13D80D277B6DDE64539CF034D4420A40904C9F9F38BF66DA90F926D9F660D1500F48001FB10E714880011184CC08C63C3700100F090000CAE775A220212018FE8794F8A18F861B800B0';
wwv_flow_imp.g_varchar2_table(91) := '44EF113E08506D6019292B2210020458CD83C6BA93463B6AB8002CFE9737DCBC906FF1401311084902C1705A0471F79A4FB71BF21E40ADFF860B0066EE14C4DD7CCE3B02FC9326224004FA1C9EBE5D666030450016EDD95A0D22FCD18C02539E44C06A04';
wwv_flow_imp.g_varchar2_table(92) := 'F8B7FFEF161F78A3C60CBF4C11002C2863DE9FE29C0211B03B0101C4BF338B816902B064DFB64F792FE0A05905A77C89803F0474DF478483D2B1A0BBE1B119344D00D03D11E0BB38A74004EC4A408810FECACCB29B2A004BF76F39C7CF7F7E632600CA9B';
wwv_flow_imp.g_varchar2_table(93) := '08984500DBFEE277365D302B7FCCD754014007223CF01DDE13E8C43805226023022E8718F1976697D77401283EB0F5BAC0E0FB6683A0FC89C06804F45CCFBFF4BEB378FFEB37F4B4E98F2DD305009DBED997F00F1CC81718A740046C40E0C8D27D5BFED9';
wwv_flow_imp.g_varchar2_table(94) := '0AE5B48400BC72E0154F8447DCC445804E05ACD02AC88760127009A2E3CF8299C1786C5B4200D0E1815381D779DCCB034D44201C0978F997DC37ADD0F597E15A4600D0A1257BB7FC0A44F8EF18A74004AC44400F5F1883BFE45DFF5FEB614B2F1B961200';
wwv_flow_imp.g_varchar2_table(95) := '2C54C9FE2D3F0506F8AC002E522002E14180B1FFCBBFE04CBBE3EF61102D2700E8A890D0F70600FB08E88F088407815F2F29A8F92F562C8A2505001F19165CEE9700D8BB407F44208409E0CD3E82ABEF55235FF53D1E5C9614002CC0E2F7DFE85AB26FD3';
wwv_flow_imp.g_varchar2_table(96) := 'D701D84F80FE88808904FCCF9AFDAF927D5BBE8A6DD97F1BC1DDD3B20280C566C0C4927D9BBF2F8A80974D3C984681088400815E10E155DE76BF876DD8CAFE5A5A0064704BF76FF9B9006C051F1CAC94D3684E042C4940840BFC52DF0A3E98FD8E25FD1B';
wwv_flow_imp.g_varchar2_table(97) := 'E2943064D9B28B8BF76D3EE18A128A38DC1F7227DD3CD04404AC4400DBE48F85A4BE627EA9CFF077FBF90B226404000BB8E6AD4DDD1CEE7651F4CC0391BD8F6914884030098CC1B6C8BF947EE9F088734AF66DF9010E608F611FCB6C12520220535BBAFF';
wwv_flow_imp.g_varchar2_table(98) := '3F5C2DD9BFF905E61557F2B4233CD044044C20C03E6520E237FEBAE2035BAF9BE040C05986A400C8A55EF28BAD47B8EAAEF48ADE655C85DFE6E93D3CD044048249A0878F45BD835F3E25FB36AF59B26FEB996066166CDB212D00329CD2FDDB8EF35383D7';
wwv_flow_imp.g_varchar2_table(99) := '04D6970320FE150FA63F6629FB46F3B021502532F65D6C63257BB7BC8A5F3EE150B2B01000B92216EF7DE35EC9BEAD3FE361BA28B0AF8008FFC8D7D5F2401311183701BE036F3BE23F31E67DB264DF96694BF76EFEDFD8C6787AD84C612500DA5A59BA67';
wwv_flow_imp.g_varchar2_table(100) := 'F3C192FD5BFE13AFB83C3E4A53C47B05DFE75DB7CFF9362E1E682202BE08B806DAC80F40101662DBE15F26FF71C9DE6D617B5B7AD80A80B67697EEDF728E57E44F4AF66E7984576A3C13D83410BD5F0326FE086FD504513CCBB737F45759797E349947A0';
wwv_flow_imp.g_varchar2_table(101) := '1EEB5CAA7BDE0680B70541744CC7B631D0467E5CB26713B609F33C3428675B08C050964BF66CAE2AD9BFEDDD92BD5BFFC7D27D5B5F2AD9BF15D53E9B370096D2E68A76760B29E0113201585E94D339D5290833BD1E36D7CBBC0B3C222BF60ADEC514ACC7';
wwv_flow_imp.g_varchar2_table(102) := '40AA1B5E475857586758775887589758A758B758C73C64639D4B75CFDB40096F0B8B2DF07A2E30E1CF96023012E7197FF88B9E85EF6D6A2D39B0A9A164DFE6DA056FBF7673E19E4DD74A0F6CBE5CBA77DBF965FB379F2EDDB3ED1405EB3190EA86D711D6';
wwv_flow_imp.g_varchar2_table(103) := '15D619D61DD621D625D629D6ED4875AF5D67973809805D6A9ACA49047C102001F001859288805D089000D8A5A6A99C44C0070112001F5028C9DE04EC547A12003BD5369595080C2140023004082D12013B112001B0536D535989C0100224004380D0A2BD';
wwv_flow_imp.g_varchar2_table(104) := '09D8ADF4240076AB712A2F11D0102001D0C0A02811B01B011200BBD53895970868089000686050D4DE04EC587A12003BD63A9599080C1020011800413322604702240076AC752A33111820400230008266F62660D7D29300D8B5E6A9DC4480132001E010';
wwv_flow_imp.g_varchar2_table(105) := '6822027625400260D79AA77213014E80048043A0C9DE04EC5C7A12003BD73E95DDF60448006CDF0408809D099000D8B9F6A9ECB627400260FB26606F00762FFDBF030000FFFF9C4FD5AA00000006494441540300094972F163924B550000000049454E44';
wwv_flow_imp.g_varchar2_table(106) := 'AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26246226539015040413)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000002A9494441547801EC534D6B1351143DEFCD4C92D634DA648C6D6817556B8B694B11AC1FB5B890222EFC580ABA70E95AF0E7882208AEDD145D882882B55045DA6A';
wwv_flow_imp.g_varchar2_table(2) := '25DD1849D0A66DD27C676612E74E9C692C99CC249B8264E0E6DD7BCEB977CE7B99C73FDE7E543BC8E038E0A76BA07B02DD13E8E804AAB52A0A6A193BE5AC119413D6C98D6ECB400D356C6B3988533222D7A288DEBB6C04E5C244085B3A479A768CB836A0';
wwv_flow_imp.g_varchar2_table(3) := '5455946401D13B73183A7B0A816119628FC708CA87CF8D6152E78A4106D2BA35E1CA404DDFB97254C2D88D1948BD5EDBD9A2CE8DDF3A0F35ECB1D5EC275C19C8D68A18BD7A667FAF6D7D627E1A19AD60CB3712AE0C1C1A0D43F049465F255FC2762C69E4';
wwv_flow_imp.g_varchar2_table(4) := '8D3F84114718FD35FE519952C7703450D62A381C09598372C91DC43EAC58B59910469C59F745645434C52C6D57470374C5FC03FDD680E0C941CCDC9DB76A33218C38B30E4482C655356BBB95DB118D38E3CC2A13CB31FC58FCD63412CB1B968EB1BD1E0B';
wwv_flow_imp.g_varchar2_table(5) := '6C92381AF0091E1453BB562BF38898BC7FA56940DC7B693E95814F74BE0DCE06F421D9CDB465A090CAE2F583A778FFF0F93F4158299DB774B9DF197885FA876B814D1247030C0CE9B524344535DA47E64E430AF4409044848EC9088565704980F7482F46';
wwv_flow_imp.g_varchar2_table(6) := '2E45418F565190F99AD43B19952D83B764FF927E45C2C6ABCF46C5050153372F6268760C0879C1C23E0CCF8E63E2FA05305E1F177BF9097ED579F734B0DE41598B60FA5E78B284F5174B500A6543D9A77FE583D3C731303502CA09248E34E2AF8ADEC108';
wwv_flow_imp.g_varchar2_table(7) := '720C5706688A878BF0A554AC3E7B879F4BDF91896F422D56A014CBD88DA7105F5C3738D248BA162E1FD706681ED3F71514FC50BFA4905C58C3EAE337587BF216898555682B5B208E34A4751B6D19308772C6D12B7AD1EF0BA0DFDB67E45CC74CBE9DB523';
wwv_flow_imp.g_varchar2_table(8) := '03EDBCC049DB35D03D81FFFF049C6EC11F000000FFFF77C7511C00000006494441540300928138104BF49F690000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26246225666988040412)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBDE79B1CD795E6F9467A53DE5B0055F0B6E03DE8AD484A6A4AA3366A75CFF46C6FEFEC7EDB7F639F673EAE6D33BD336AA9BBC569594AA268';
wwv_flow_imp.g_varchar2_table(2) := '45031204400084F7A63CCA7B939539F724081126C364569A306FA2129919D79DF33B91196FDC7BE386EFD89FFC5D8A4F32E03EC07D80FB00F701EE03DEDA077CE0830448800448800448C06304000A00CF859C0E93000990000990000500F70112200112';
wwv_flow_imp.g_varchar2_table(3) := '200112F01C0171983D0042814F12200112200112F018010A008F059CEE920009900009789DC03DFF2900EE71E0FF24400224400224E0290214009E0A379D250112200112F03A81FBFE5300DC27C15712200112200112F010010A000F059BAE9200099000';
wwv_flow_imp.g_varchar2_table(4) := '09789DC0D7FE53007CCD82EF48800448800448C0330428003C136A3A4A0224400224E075020FFA4F01F0200DBE27011220011220018F10A000F048A0E926099000099080D7093CEC3F05C0C33CF889044880044880043C418002C01361A6932440022440';
wwv_flow_imp.g_varchar2_table(5) := '025E27F0A8FF14008F12E16712200112200112F000010A000F04992E920009900009789DC0E3FE53003CCE845B48800448800448C0F50428005C1F623A480224400224E0750299FCA700C84485DB48800448800448C0E50428005C1E60BA470224400224';
wwv_flow_imp.g_varchar2_table(6) := 'E0750299FDA700C8CC855B49800448800448C0D50428005C1D5E3A470224400224E075027AFE5300E891E176122001122001127031010A00170797AE910009900009789D80BEFF1400FA6C984202244002244002AE254001E0DAD0D231122001122001AF';
wwv_flow_imp.g_varchar2_table(7) := '1330F29F02C0880ED348800448800448C0A50428005C1A58BA450224400224E07502C6FE530018F3612A09900009900009B8920005802BC34AA7488004488004BC4EC0CC7F0A0033424C27011220011220011712A000706150E912099000099080D70998';
wwv_flow_imp.g_varchar2_table(8) := 'FB4F0160CE883948800448800448C0750428005C17523A440224400224E0750256FCA700B042897948800448800448C0650428005C1650BA430224400224E07502D6FCA700B0C689B948800448800448C0550428005C154E3A430224400224E0750256FD';
wwv_flow_imp.g_varchar2_table(9) := 'A700B04A8AF948800448800448C0450428005C144CBA420224400224E07502D6FDA700B0CE8A3949800448800448C0350428005C134A3A420224400224E07502D9F84F01900D2DE625011220011220019710A000704920E906099000099080D70964E73F';
wwv_flow_imp.g_varchar2_table(10) := '054076BC989B044880044880045C418002C01561A4132440022440025E2790ADFF1400D912637E122001122001127001010A001704912E900009900009789D40F6FE530064CF8C2548800448800448C0F10428001C1F423A400224400224E07502B9F84F';
wwv_flow_imp.g_varchar2_table(11) := '01900B359621011220011220018713A000707800693E099000099080D709E4E63F05406EDC588A044880044880041C4D8002C0D1E1A3F12440022440025E2790ABFF1400B9926339122001122001127030010A0007078FA6930009900009789D40EEFE53';
wwv_flow_imp.g_varchar2_table(12) := '00E4CE8E2549800448800448C0B10428001C1B3A1A4E0224400224E07502CBF19F026039F45896044880044880041C4A8002C0A181A3D92440022440025E27B03CFF290096C78FA549800448800448C0910428001C19361A4D0224400224E07502CBF59F';
wwv_flow_imp.g_varchar2_table(13) := '0260B904599E044880044880041C488002C08141A3C92440022440025E27B07CFF290096CF90359000099000099080E3085000382E6434980448800448C0EB04F2E13F05403E28B20E122001122001127018010A0087058CE6920009900009789D407EFC';
wwv_flow_imp.g_varchar2_table(14) := 'A700C80F47D642022440022440028E224001E0A870D158122001122001AF13C897FF1400F922C97A48800448800448C0410428001C142C9A4A0224400224E07502F9F39F02207F2C591309900009900009388600058063424543498004488004BC4E209F';
wwv_flow_imp.g_varchar2_table(15) := 'FE5300E49326EB22011220011220018710A0007048A06826099000099080D709E4D77F0A80FCF2646D24400224400224E0080214008E08138D240112200112F03A817CFB4F01906FA2AC8F044880044880041C408002C00141A2892440022440025E2790';
wwv_flow_imp.g_varchar2_table(16) := '7FFF2900F2CF94359200099000099080ED095000D83E4434900448800448C0EB040AE13F054021A8B24E12200112200112B039010A009B0788E6910009900009789D4061FCA700280C57D64A02244002244002B626400160EBF0D038122001122001AF13';
wwv_flow_imp.g_varchar2_table(17) := '2894FF14008522CB7A49800448800448C0C60428006C1C1C9A460224400224E0750285F39F02A0706C593309900009900009D8960005806D4343C3488004488004BC4EA090FE530014922EEB26011220011220019B12A000B069606816099000099080D7';
wwv_flow_imp.g_varchar2_table(18) := '0914D67F0A80C2F265ED24400224400224604B021400B60C0B8D220112200112F03A8142FB4F015068C2AC9F044880044880046C488002C08641A1492440022440025E275078FF29000ACF982D9000099000099080ED085000D82E2434880448800448C0';
wwv_flow_imp.g_varchar2_table(19) := 'EB048AE13F05403128B30D12200112200112B019010A009B0584E6900009900009789D4071FCA700280E67B64202244002244002B622400160AB70D018122001122001AF132896FF1400C522CD7648800448800448C0460428006C140C9A420224400224';
wwv_flow_imp.g_varchar2_table(20) := 'E07502C5F39F02A078ACD91209900009900009D8860005806D424143488004488004BC4EA098FE5300149336DB22011220011220019B10A000B049206806099000099080D70914D77F0A80E2F2666B24400224400224600B021400B608038D2001122001';
wwv_flow_imp.g_varchar2_table(21) := '12F03A8162FB4F01506CE26C8F044880044880046C408002C00641A0092440022440025E27507CFF29008ACF9C2D9200099000099040C9095000943C0434800448800448C0EB044AE13F054029A8B34D122001122001122831010A80120780CD93000990';
wwv_flow_imp.g_varchar2_table(22) := '0009789D4069FCA700280D77B64A02244002244002252540015052FC6C9C0448800448C0EB044AE53F0540A9C8B35D122001122001122821010A8012C267D32440022440025E27503AFF29004AC79E2D9300099000099040C9085000940C3D1B26011220';
wwv_flow_imp.g_varchar2_table(23) := '0112F03A8152FA4F01504AFA6C9B044880044880044A448002A044E0D92C099000099080D70994D67F0A80D2F267EB24400224400224501202140025C1CE46498004488004BC4EA0D4FE5300943A026C9F044880044880044A408002A004D0D924099000';
wwv_flow_imp.g_varchar2_table(24) := '099080D70994DE7F0A80D2C780169000099000099040D1095000141D391B240112200112F03A013BF84F01608728D006122001122001122832010A80220367732440022440025E27600FFF2900EC11075A4102244002244002452540015054DC6C8C044A';
wwv_flow_imp.g_varchar2_table(25) := '4F20851492297926D5AB3C536A4BAAF486D10212F00801BBB84901609748D00E12C8814022B984B9A5054C2DCE626C7E0A237313189A1DC7DDD951F4CF8CA0777A08772607706BB21F3727FA7063A21737C6FBD2EF6F4EC83679AAED6A9BA4499EDB2AFF';
wwv_flow_imp.g_varchar2_table(26) := '9DA941F44CDD45DFF43006543D7767C730AAEA9E5898C6B46A4BDA5C4C2672B09845488004EC428002C02E91A01D249081809CA92FA5925850075B39E8DE3FD0CB01590EEE7DEA002FCF5E75B0EE5707EBC199512500C6303C3B81B1B9494CCCCB017B0E';
wwv_flow_imp.g_varchar2_table(27) := 'B38BF3984B2C603EB18885A5CC4F49933C338B73985E98C5E4C20CC695A81855F50C2B5131A0EAEE9D5282428903694B9ED2B6888DD1F9498830985762446C156122B66770899B48C0E304ECE33E05807D62414B48204D20A90EF872F09533F85B937DB8';
wwv_flow_imp.g_varchar2_table(28) := '36D68DEB633DB8A9CED2BB270721075E3920DF3FB8CB813BA9BAF4D3858BF19F1A2D10A130AD84C2B81218223606A647544FC360BA77416CBD3EDEA37A1DFA208244844152F9540CD3D80609908075021400D659312709E49D801C18E5AC795C9D690FA8';
wwv_flow_imp.g_varchar2_table(29) := 'AE76E986BFA60E9E3DD377D367F0453FB8E7C9C3A4122462BB0C49C870C2F5F15E251006D24313136A18417CCE5353AC86041C45C04EC65200D8291AB4C51304A44B7F263187E1B9F1F4187DB7EABEEF53DDF7D2D52E07CDA564125067D9AE81A17C4924';
wwv_flow_imp.g_varchar2_table(30) := '97D41081F2590D4D88AF3D6A28A1570D5F8840984DCC4398B8C65F3A42020E214001E09040D14CE7139083BE1CF4A44BFFF6843A1B9E19C3941A6B5F5CF2D664BA94EA1D9079083284214304B726FA2143067D4A10CC2831E0FC48D30312D02360AFED14';
wwv_flow_imp.g_varchar2_table(31) := '00F68A07AD711181A41AF796F16F19CBBFAAC6F16576BD1CF492EA00E82237F3E2CA92EAF5189F9FC6EDAFAE5690898533AA9724A918E6A50156420224F018010A80C790700309E44E20A5FAEEE5EC5666C5F7A8AE7D79CA6CFC84EA025749B9579C4D49';
wwv_flow_imp.g_varchar2_table(32) := '0DD0340DBEFB4F9F0F816000C15000A15008E14838FD8CC6A38896C5108E46100A872069A15010C160107E9FEF0FE5354D4BD787623CD470814C30948985C24E9EC252F809DB6298C03648A05004EC562F0580DD22427B1C49400E4E930B3390F1FCEB13';
wwv_flow_imp.g_varchar2_table(33) := 'BD9059F1324B3E59A4B3FD80CF8F78388ABAEA5AAC686BC7AAD51D58B3692DD6EFD882CD07BAB0F5899DD8F6EC3E6C7FE510767DFB09ECFBE367B0F74F9EC59EEF3D8D3DDF7912BBBEF50476BC7C00DB9EDE83CD077760E39E6D58DFB5096B36ACC5CA55';
wwv_flow_imp.g_varchar2_table(34) := 'ABD0D2DC8CBAAA9A741BD216B4C2876949F50A0843617975BC3BBD2E815C0629AC0BDF3A5B2001F713A000707F8CE9610109CC2D2DA42F75BB36D6933E40C9F5F3853AD30F974751DFDE84959B5763C3BEADD8FEFC3EECFFA3A771E4CF5FC2E1FFE915EC';
wwv_flow_imp.g_varchar2_table(35) := 'FB8F2FA2EBFB4F62DD1FEDC5EA577662E5F3DBD0F6E40634ED5B83BAAE55A8DDDC86AAD50D286BAB41A4BE02E1EA38223565883555A17C452D2AD736A1666B3BEA77AD42F3A1B5687B6A2356BCB80D6BBEB90B1BBE7B00DB7FF054BA8DC37FF50D1CF9B3';
wwv_flow_imp.g_varchar2_table(36) := '97B0EF8F9E42971215EBF76EC58A4D9DA853B6496F424170AB9E01992F2197415E1EBD935EE448D817A42D564A02052160BF4A2900EC17135AE40002326B7D68761C72409299EC09E9E2CF97DDAACB3D140DA3B2A91AED5B5763F3B3BBB0FBF527D267E9';
wwv_flow_imp.g_varchar2_table(37) := '9B5EDC83B5CFEFC08A239BD0A00EEA15EA801E6DAA44A8228A402C0C7F24089FEAEAF705FDD002EAE9F74153DDF99ACFFA29BBE44D9751E57DF25475F9A5CE7030DD46A82A866873252A5737A271C72AAC7C42F5143CD5854D2FEEC6EEEF3E89DDDF790A';
wwv_flow_imp.g_varchar2_table(38) := '9B9EDF8D964D2B51D9508360340468D6DB87C9432611CAB08AB0EF9B1E4E2F6C645284C92440021908F8326CE3261220011D0272FD7ADFF4106452DFD0EC18F275E0D7340D3226DFD8D1828D87B763CF779FC2DE3F7F1E1BD541B575C71AD47436A3ACA9';
wwv_flow_imp.g_varchar2_table(39) := '0A6175F09583B28E7925DB1C888510A98A23DE58859A8E46B475ADC6966FECC7DE1F3C87BDAF2B4170B80B4DCAB7483C827C8901613F3E3F051972E9A310001FF6266047EB7C76348A369180DD08C8F8FEEDC901C8FAF9E3F3D390B3D0E5DA188FC5B072';
wwv_flow_imp.g_varchar2_table(40) := '7D07B6BFB00F47FEE32B38FC9F5E43D7778EA07DDFBAF4815483B6DC264A5E5ED334C49BABD1B66F3DB629DF8EFCA76FE2C9BF7A253DDF60E5C64E088365BBA98607C64508C862435383E03C8192879D063884000580430245338B4F40269BC9C1A45B1D';
wwv_flow_imp.g_varchar2_table(41) := '54E4FA7D59237F39077E2DE0535DE2D558B57D1D767FFB09ECFDCBE7B1F6E55D68D8B62A7DF6AC2DFB48587C46D9B6283E86ABE3A8DFBC02EB5EDC89DDDF7F163B5F3E8895DBD6A0BCAE129A1AB2C8B6CE07F3CB1C8CDEA9BBE9C998B2C0D083697C4F02';
wwv_flow_imp.g_varchar2_table(42) := 'A52360CF962900EC19175A55620272A73BE956967166997C96EB815FC6D2836A3CBF65C34A63B1176A0000100049444154EC78E920767CEB30D63DB703356B9A1154DDE176ECCE2F167A2DE047B83286BA4DED58FFC22EECFEA327205722B4AC5F817045';
wwv_flow_imp.g_varchar2_table(43) := '14D034E4F2902B2F4408C8024322DC2496B9D4C33224E0760214006E8F30FDCB8A808C2BA7D7E457DDC9B2684F56851FC82CD7D5B7AE5F855DDF3C8C27FEE6356C79753FEA36B422A40E780F64E3DB070804159BBA0D6DD8F2DA011CFE0FDFC0AED70EA1';
wwv_flow_imp.g_varchar2_table(44) := '4D09A74028F840AEECDE4A0CE53E0472F74499B8995D69E62681FC10B06B2D1400768D0CED2A2A01E9EE9F5898868CF3CB9AFC721699B5013E0D756B5BD1F5AD4338F83FBF824DAFED4D9FE9FBD5996ED67579BC803F1840EDBA566C7C751F0EFFCD2BD8';
wwv_flow_imp.g_varchar2_table(45) := 'F9FA1134AC6985A68651B24523BD3772F74419CA995C98414EB1CDB651E627010710A00070409068626109C8F5E4DD6ADCB8776A28A74BCAFCE1209A37AD4CCFDCDFFECA0134AE6D83F40068D00A6BB8076AD714C350388CBACE166C7BF50076A96182A6';
wwv_flow_imp.g_varchar2_table(46) := '8D2B20CCB3757F76713EBD5643EFF45D2C24BD75FF856C59317F3E09D8B72E0A00FBC686961598808C0DCB38FFCD893EC89871B6CDC9596AEBC655D8FB9DA7B0E51BFB50BDA2015E1ED3CF965FB6F9856DCDCA466C53226BEFEB4FA275730764BD0364F9';
wwv_flow_imp.g_varchar2_table(47) := '90391D37D4108F0CF5C8904F96C5999D045C438002C035A1A4235609245349C86563772607D3AF48592D792F5F509DF177EED98003FFFE456C7A652FCA5B6AD479AA762F91FF178540796B2D36BDBC0707FFF225ACD8B106D90EB3C8B0800CF5DC9AECC7';
wwv_flow_imp.g_varchar2_table(48) := 'D8FC94DA05B2DC098AE2251B7103013BFB400160E7E8D0B6BC1390857C7AA6872067FE72D39E6C1A8854C7B1FAF0561CF8F72F61CD935D885596F1C09F0DC03CE7D514FD585519363CBB0B87FEFA55AC39B01972554136CD2C2E25D03F3D0C19FE911EA1';
wwv_flow_imp.g_varchar2_table(49) := '6CCA322F09389D000580D32348FB2D1390333D59C827DBEE7EB95C6FCDE12DD8F3FA5358BD7F1322E531CB6D3263710844E211741EDA827DDF7B06AB0F6CCA7A8E804C0E94A120D9478A63315BF106017B7B490160EFF8D0BA3C109071DEC199D1F4999E';
wwv_flow_imp.g_varchar2_table(50) := '74FD5AAE52D3D0B0AE1D7BFFEC1974A8037FB4BACC7251662C0D8148653C2D04F6FFE039D4AF6905540C61F1B1944C42E605F4CF8C4086892C16633612702C010A00C7868E865B2120DDFC3DD3772137ECB192FF7E9E784325767EE708B6BDB61FF1CA72';
wwv_flow_imp.g_varchar2_table(51) := '4877F3FD34BEDA9B80C42A5E5581EDDF3E841DDF3D82686DB965834520A66F3434C52B052C4363465D02764FA000B07B84685FCE0446E7277163A20F72F997D54A64D5BED5D295FC27CFA26E55337C1ABF2256D9D92D9F0881FA95CDD8F7C7CF62F5C1CD';
wwv_flow_imp.g_varchar2_table(52) := '08C6C3964D94659F6FA97D47F621CB859891041C46C0E7307B692E0998129015DF7AA787D2DDB97246675A4032A8AEE2A60D2BB0FBDF3D894E3586BC9CD5E7A43A3EED4320140BA35309809DDF3A8CBA8E66CB86DD1F12906181443E6FF76CD902667436';
wwv_flow_imp.g_varchar2_table(53) := '01FB5B4F0160FF18D1C22C08C82CFF3B930390256061F1CA2E595DAEEBD503D8FAEA7E943754B3BB3F0BDE4EC92ABD01952D75D8FEFA116C79712F02E19035D3D53E24970B8AA0947DCB5A21E622016710A00070469C68A50502726DBFDC00662EB16021';
wwv_flow_imp.g_varchar2_table(54) := 'F7BD2CB2BCECE1BF78198DEBDB79E0BF87C4D5FFFB544F4FCBD60E1CFA8B17D24B0B5B75568604D257902CCE5A2DC27C1E27E004F729009C1025DA684840D6F197B15AE9AA4DA6D4299B61EE7B89B294EC9A035BB0E5E5FD88D694DDDBC8FF3D43205C19';
wwv_flow_imp.g_varchar2_table(55) := '57B1DF87B587B6427A80AC382EC34977A606D30B0759C9CF3C246077021400768F10ED33242007FCE1D9090C4CCBA55BD60EFE51F5E3BFFD1BFBD1716893EA0A0E18D6CF44F712088483E838B0093B5E3B8C703C62CD51B58BF54F0F677D5589B5CA99CB';
wwv_flow_imp.g_varchar2_table(56) := '3D049CE109058033E2442B331090837FFFCC308666C732A466DED4BC71250EFCE58BA85DDDC22EFFCC883CB7B56E7533F6FFE00534CABA0116BD4FAF2B313302E97DB25884D948C0760428006C17121A6485802CDBDAA3BA63D393FD2C1408C6C2D8F0F4';
wwv_flow_imp.g_varchar2_table(57) := '0E6C7E690F38C3DF02308F65099745B1E595FDD8F0C476F843D67A8564BD0059529A5708786C67B1E0AE53B25000382552B4F30F0464711F99953DBD38F7876D466FCAEB2BB14D8DF5AFD8B50E3EBFDF282BD33C4C40EEEEB862EF7A35247008E1F2A825';
wwv_flow_imp.g_varchar2_table(58) := '122240FBA68720979E5A2AC04C246023021400360A064D31272007FFDB93039617F7A96AADC3CED79F406D479379E5CC41028A408DDA57F67EF76994D754AA4FE67F2244E5EA13D937CD733387FB0938C7430A00E7C4CAF3964E2FCEA657F6B3DAE5DAB6';
wwv_flow_imp.g_varchar2_table(59) := 'A903BBBFF7943A9B8B799E1D01644740960FDEF5A74FA3B6A9DE524139F8774FDD85ECA3960A301309D8800005800D824013CC09C80F6B8FFA81954BB1CC73039D7B3662C38BBBD8E56F0516F36424108A86D1F5DDC36858696DF54011017DD3C39849CC';
wwv_flow_imp.g_varchar2_table(60) := '67AC8F1BBD41C0495E520038295A1EB5557E58E5EC4A66FD5B41B0FE7017563FB195077F2BB098C790402012C2B6D70F61C5FA0EC37CF713A577AA5B0D51CD2D595F8CEA7E59BE9240B1095000149B38DBCB8A802CBF2A63FE56CEFC7D3E1FBABEB11F2B';
wwv_flow_imp.g_varchar2_table(61) := 'F76F80A66959B5C3CC24A047C0E7F763FD2BBBB17ED766C0C26E254255D60AA00880071FCE729902C059F1F294B572E62F5DAA725665E678B8228A5DAF3F81C64D2BCDB2329D04B226A02971B9E2C9CDD87C603B44689A5520CB510FCC8CF0EA0033504C';
wwv_flow_imp.g_varchar2_table(62) := '2F29010A8092E267E37A04E4B2AA9EE9BB901F52BD3CF7B7C7ABCBB0FBB523A85ED5787F135F4920EF04349F86D683EBB0F5C82E042DAC1520B7A1EE9E1AE46241798F847D2B749A6514004E8B9807EC4DA69290097FF38945536FCBAB2BB0F3F527116F';
wwv_flow_imp.g_varchar2_table(63) := 'AE36CDCB0C24B07C021A1AF77462FBB3FB110C064DAB1311D03F3D4211604A8A194A418002A014D4D9A62E0139F80FCC8C42EEBEA69BE9AB8458753C7D7BD7A8EA01F86A135F48A02804AA37B762E7CB8710F09B2F2C2577A91C9A1D2F8A5D6CA494049C';
wwv_flow_imp.g_varchar2_table(64) := 'D7B6CF7926D3623713B83B3B06F9C134F3315211C38E6F1C020FFE66A4985E280295EB1AD570C06EF8FDE63FA3C34A00C8FD030A650BEB25815C0898EFB9B9D4CA3224900301394B92DBFA9A150D04FDE87A693FBBFDCD4031BDE004EA77AFC2861D5B60';
wwv_flow_imp.g_varchar2_table(65) := 'E5EA8091B9094BE2167C389280138DA6007062D45C68F36C621EC373AA9B3465E29C06ECF8D61154AEA837C9C86412280E81962737605DD7265811010333235C2D107CD8850005805D22E1613B64C6BF5CEE6776ADBFA669E87A6E2F67FB7B785FB1A3EB';
wwv_flow_imp.g_varchar2_table(66) := '9AA661E5D39BD1B1618DA979C9540A0333A348A692A67999C149049C692B058033E3E62AAB65D114B9E6DFCCA9F547BAD0D8D561968DE9245074029ADF87D52F6E47FBCA76D3B6655FEF573D01299875779956C50C24B02C021400CBC2C7C2CB2520E3A2';
wwv_flow_imp.g_varchar2_table(67) := '930B33A6D5ACDDB7052BF6AE33CDC70C24502A02BE801F6BBEB10B8D2D8DA626C86D84E5699A91191C41C0A94652003835722EB05BC6FD0767474D3D59B165353A8E6C56F934F5E41F09D89740301EC6E66FEE47557595A99103AA1780CB059B62628602';
wwv_flow_imp.g_varchar2_table(68) := '12A00028205C56AD4F602199808CFB9BF582D6AF6AC6BAE776E857C41412B019814059045B5F3B8078346668593295820C7F25391FC09093FD139D6B2105807363E758CB65EC7378760C32166AE444ACB20CEB8E6C8374AD1AE5631A09D88D40B4A10232';
wwv_flow_imp.g_varchar2_table(69) := '67C5E733FE8995A5AE4508CB77C26E3ED01EF71330DE3BDDEF3F3D2C010119F71F9F9F366D79EDFE2D88379A77A59A56C40C2450020275DBDAB166D35AD396650E0CE7039862B26D06271B4601E0E4E839D0F699C43C64B53F33D3576E5983C62D2BCCB2';
wwv_flow_imp.g_varchar2_table(70) := '319D046C4C4043DBA10D68686A30B551E6C2CC24E64CF3310309E4930005403E69B22E4302725BDFC19911988DFBC7ABCAB1E6D92E40E3A43FF0E1680281F208D63EBD1DD160D8D08FA56412B21226E7031862B261A2B34DA2007076FC1C65BD2CF32B63';
wwv_flow_imp.g_varchar2_table(71) := '9E464607C3416C7E6627FCC1805136A691806308C45BABB1F1995D80899E951B600DCF4D800F122816010A806291F6783B72C9DFF8FC942985D55D1B50D5D9649A8F1948C04904EAB6B6A3D3C24A81323F46AE9071926F5EB6D5E9BE5300383D820EB15F';
wwv_flow_imp.g_varchar2_table(72) := 'AE794E24970CADAD6F6F42CBAED586799848024E25B0F2C9CDA86EAC35345F96C31E9E1D57A3645C25D0101413F3428002202F18598911818985699875FDCBE552EB9FDA8E40DC78ACD4A81DA691809D0904CB22587F702B42A1A0A199D253263D668699';
wwv_flow_imp.g_varchar2_table(73) := '98680302CE378102C0F931B4B50772A31F2BB3FED7EFDF865863A5AD7DA17124B05C0215AB1BB166F716D36A06D3370C622F802928665816010A8065E163613302A37393585C4A1866AB69A843DBDE3586799848026E21D0B26F352AAA2A0CDD911EB3F4';
wwv_flow_imp.g_varchar2_table(74) := 'EDB10D7331B19404DCD03605801BA268531FA41B7374DE7856B3ACF2D7B97713B480DFA65ED02C12C82F019FDF8FF547B69B563A3A3781C5A4B17836AD841948C080000580011C262D8FC0D0EC18969249C34A566EEC44CD8666C33C4C2401B711A85EDF';
wwv_flow_imp.g_varchar2_table(75) := '84A676E3FD3E994A41BE435C26D88ED177874D1400EE88A3EDBC985C98C1B4C9CA66A148082BF7AEB79DED3488040A4F4043E7E1AD8844A3864D8DCF4F636A61D6300F13492057021400B99263395D0232F14F963685D11C260D58B77F0B42D571DD7A98';
wwv_flow_imp.g_varchar2_table(76) := '40026E2650D65A858EAE35307B8CA861B424EF186886A9A8E96E698C02C02D91B4911F63F393A613FFAA2AABD0BCBDD34656D314122836010D8D5B3B50555B6DD8B0CCA519B7B0889661254C24810C0428003240E1A6DC0924924B90EE7FA31AFC013FD6';
wwv_flow_imp.g_varchar2_table(77) := '3CB18D13FF8C2031CD1304429551AC53430186CB04AB9EB41125AA3917C02EBB847BECA000704F2C6DE1C98485457FDAD6AC44CD3A2EF76B8B80D1889213A85ADB8CA695AD8676C8A5B49C0B608888893910A000C8011A8B6426206728A3EA4C2573EABD';
wwv_flow_imp.g_varchar2_table(78) := 'AD7EBF1F2B76AE551F34F5E41F0990801058B577030241E31B60C9772B9952DD015280CF92117053C314006E8A66897D995E9C331DFB5FB16535224D9525B694CD9380BD0854ACA843F30AE35E00B95BE0F422AF08B057E49C6D0D0580B3E3671BEBE5CC';
wwv_flow_imp.g_varchar2_table(79) := '44AE59363228E0F3A3656B27341FCFFE8D3831CD9B04DA77AE813F60BC20960CB1494F9B3709D9C16B77D94001E0AE7896CC9BD9C49CE90D7F9A3A5A116BAC28998D6C9804EC4C20D6528596CE764313A5076036316F9887892460950005805552CC6748';
wwv_flow_imp.g_varchar2_table(80) := '607C61DA30DDEFF3A16DCF7A681ACFFE0D4131D1B3047CC100DABB5603065F11E9691B99335E5E1B7C148C80DB2AA600705B444BE08F9C954C2DCC18B6DCD0D68C8AB66AC33C4C2401AF1388B556A3B6A1CE1083CCB591CB6D0D333191042C10A000B000';
wwv_flow_imp.g_varchar2_table(81) := '89598C09C8D9BF9C99E8E5D2023EACDCB556251B9CDAA854FE9180D709C8CDB13AF66D82A6E97F5752A91446E7D90B50FC7DC57D2D5200B82FA645F5480EFC323BD9A8D1FAD64694AF343EAB312ACF3412F01281EAB54DA86BAC3774797C7E1AEC053044';
wwv_flow_imp.g_varchar2_table(82) := 'C4440B0428002C4062167D02322BD9E88748D334B46F590DCD6476B37E0B4C21016F11D0340DAD5B3B6074B58C7CE73819B0B8FB851B5BA3007063548BE4935C8E34BE3065D85A55532DAA3B1B0DF330910448E06102B59BDA506BD60BA0BE7BF21D7CB8';
wwv_flow_imp.g_varchar2_table(83) := '243F918075021400D65931E7230416961631BB687C49D28A6DABE10B1BAF70F648B5FC48029E27E0972B02B6CB8E9438AB0000100049444154BC197D14738905CCABEFA07E0EA6E48F803B6BA20070675C8BE295D9D87F281842F59AE6A2D8C24648C06D';
wwv_flow_imp.g_varchar2_table(84) := '042A9BAA0C1706926180A905AE0CE8B6B817D31F0A8062D276515BC954125326CB92D6B73522180DB9C86B7D5752C914920B092CCD2D426669EBE7644A2E0452C9649A6D723E01799F4B1D4E2B13A888A2798DF1C240538BC697DF3ACD67BBDAEB56BB28';
wwv_flow_imp.g_varchar2_table(85) := '00DC1AD902FB251390E4A9DB8CA6A165D34A68EA9F6E1E8727C8817E72641CDDE76FE0FCBB27F0F94F3FC0E7FFFD7D5C78FF24BA2FDEC4D4D8A43A58F1E62DB9863985946238A5F85EC7B9B74FE0B337DEC3E7FFA6F8BEA7F82AE69323132A877BF9FA82';
wwv_flow_imp.g_varchar2_table(86) := '7E34AE6983A669BA08E79616B0904CE8A63381048C08500018D1619A2E814975F69F4CE9FFF886232194AFAA871B1F4B4B4BB873E20A3EFAFB5FE1D37FF82DCEBF790C3DA7AE61FCF610267A47D07DE22ACEFFF2331CFD87DFE0F77FFB0BF49EBDE1EA03';
wwv_flow_imp.g_varchar2_table(87) := '55BE639C54BD4B3D5F5EC7C78ADFD1BFFFB5E2FB397ACF5CC754DF28C6BB87D1FDC535B5ED9862FF9B749E9ED33790543D04F9B6C30EF555AD6A40341CD637457D05274D56E1D42FCC146B04DC9B8B02C0BDB12DA86753262BFF35AD6C45C085DDFF93FD';
wwv_flow_imp.g_varchar2_table(88) := 'A338F9D30F71F1FD2F303B3A0DE905D0039D5A4A627E6216677FFB394EFDE2234CDD1DD7CBCAED5F11981A1EC7F19FBC8FF36F1DC7CCB03AC33738B00B7BC973FEEDCFF1F93FBF9BCEFF5535AE79F14702A8554369460EC9A5B8229A8CF2308D043211A0';
wwv_flow_imp.g_varchar2_table(89) := '00C84485DB0C09CC24E690482DE9E691D5CC1AD7B7E9A63B3561F052378EBFF101466F0C181EF81FF34FF594DCBDD48BE3FFFD030CAA3A1E4BE7863481BB577A70EC9FDEC1D8ADBB59F1152130DE338C4F7FF43686AFF5A6EB72CF7F1A9A36AD801A0780';
wwv_flow_imp.g_varchar2_table(90) := 'DE633EB108C3E138BD82DC6E89809B335100B839BA05F26D7C7E0AAA4F5BB7F6AABA6A9437D7E8A63B3161727014A77FF90916678D2F7B34F26D617216A77F75149377478DB279326D6260145FFEF61812F38B39FB9F985BC4E95F7F86F1BEE19CEBB063';
wwv_flow_imp.g_varchar2_table(91) := 'C1F295F5282F8B1B9A26A2DC300313492003010A800C50B8499F807435CACD48F473004DAB5BE12F3318B7342A6CC3B4C5B9799C7EF3685667A57A6EC80CF6F3EF9DC4E2DC825E16CF6D4F2412F8F22D75F0CF039384AAE3CC6F3E83D4E916908170104D';
wwv_flow_imp.g_varchar2_table(92) := 'AB5A0DDD9949CC63299534CCC3C45C08B8BB0C0580BBE39B77EF169309C8F5C77A156B9A86AA554D7AC90EDC9EC2ED93573033349937DB65B2E0ED1357F2569FD32BBAF1F1394C0F8CE5CD8DD9E149DC3C7A216FF5D9A1A2DA352D90AB02F46C595C4A60';
wwv_flow_imp.g_varchar2_table(93) := '7E89A2528F0FB76726400190990BB7EA1090D5C77492D29BEB5B1A11AB2B4FBF77C37F738393B8FE59FE0F26374F5CC0DCB01A4A7103A465F830AF18DC3C79791935642E7AE3F84557F18DB756A1A2B62AB3B36AAB8872CE035020F2FCE7F6EA2800DC1E';
wwv_flow_imp.g_varchar2_table(94) := 'E13CFA975203FFD2D56854657D47933A5371CF6E3578E1366436BF91CFB9A42D2D2C61E0ECAD5C8ABAAACCD0B5BE82F095980D5FEF770D2B7F2484DAD606437F28000CF130310301F7FC5267708E9BF24B6031B964DACD58D156AF1AD55FB844253AEA6F';
wwv_flow_imp.g_varchar2_table(95) := '6C62A260F68EDE1D2958DD4EA858564E1C1D2A1C83F151195648390185251BABDB1BE053436C7A99CD7AE7F4CA71BB1E01F76FA700707F8CF3E6A1DCFC67CE609C31100C2056EF9EEE7F0137379FFBAC7F296FF49C9E9CCACBC442A336EC9C965C5CC2E4';
wwv_flow_imp.g_varchar2_table(96) := '68E1D64698999E466226F7AB0AECC6AEACBE127EBF5FD7AC446AC9707E8E6E4126789600058067439FBDE3E9330C8313AA8A9A2A57DDF94FAE2F4F260A37B37A7E660E285CF5D907B8C825926A18646EAC706BD9CB95162925328AEC56C19A0B4482A86C';
wwv_flow_imp.g_varchar2_table(97) := 'AED3AF5F7D37390CA08F27DB142FE4F779C149FA981F02B34BC667C335AAFB5F83969FC66C508BA669D07C5AC12CF107D4D95CE1AA2F98DDF9AAD817F021148FE4ABBAC7EAF1F9FDD0FCDA63DB9DBA410BF951D36220009463538BB390B93AEA2DFF48C0';
wwv_flow_imp.g_varchar2_table(98) := '94000580292266B84F408600EEBF7FF435100AA25A098047B73BFD733852B8F50C226531681EFE06FA4201C4AACB0AB68B44CB6390360AD640912BD6340D95ED32C746BFE199C41C9229D515A09F85299608782393877F7EBC11E07C7929D718CBA5467A';
wwv_flow_imp.g_varchar2_table(99) := 'F585A261B86DF53FF1355E199797823CABEA6B54BD9A7A7AF3CF170EA0A25EFFD2B6E552A9A8AB749500101EF1C64A040301799BF1B9B894C052527F99EE8C85B8D1B30428003C1BFAEC1C9F599C339CB016AF2C43A0AC7067CBD9599BBFDC554663AECB';
wwv_flow_imp.g_varchar2_table(100) := '6846D3D4D95C73ED326A7047D18AB4082A8C2FE575D585A9B884B506A321945555C0E831BFE49E898F467E1632CD2B7553007825D2CBF053C6146712C6E3FFD52DEE3C9855A88374A42ABE0C7A998B466ACA50B3DA4D2B2666F6D36C6B557B1D82B1FC0B';
wwv_flow_imp.g_varchar2_table(101) := 'C7402484CA36F7ED931A34D4B6D61B629D3399AB635898899E224001E0A970E7E6ACCC869F33B8FC4F6A8DD7BBEF6C4BFC0A9747B16AFF26799BBFA73AFB6FDBDA8950010E7CF933B2383505D5817AC5CE758062827C3D545D2B77AF432018CC578DB6AA';
wwv_flow_imp.g_varchar2_table(102) := 'A7AAAD0E9A5FFFA77B9E3D00CB8C97778AEBEF45DE61404F4D08C89422A3F1FF80DF8F4845D4A416E726B76E5E85B296FC8D5557773662A51CF49C8B24AF96AFDCB31E91EAFCF5B294B7D460D5DE0D79B5D14E95C5EAAB2043017A362DA5925C0F400F0E';
wwv_flow_imp.g_varchar2_table(103) := 'B73F44C0F7D0277E20810C04645291F40264484A6FAA5067FFC16838FDDE8DFFF9351FB6BDB81FFEA0FEE42BAB7E4B1D9B9FD9059F8F5FBDFBCC44406E7F693F7C7259E4FD8D39BECA7EB8F9A99DF0FBFC39D660FF62A1EA2882E190AEA122D6179209DD';
wwv_flow_imp.g_varchar2_table(104) := '74261813F0522A7F85BC14ED1C7D4DA48C6715C7AACB1108BBB3BBF53EB2B2DA4A6C7D6E0F02AACBFAFEB66C5F83F108BA5E3D885865E12E7DCBD626BBE4AF68A9C58E6F1E823F94BBC8F2AB7DB0EB95FDA868AEB18B5B05B143BAFFC3B1886EDD220016';
wwv_flow_imp.g_varchar2_table(105) := '390CA0CB87095F13A000F89A05DFE910585C323E9B8856C41188EA9F91E854EBB8CD0D9B5760D7B78E20DE90FD7040795315767FFB09D4AD6E769CDFC532B8B6B3197BBEF3146275C6B3DC33D913AB2EC39ED79F448DAB6E459DC95340260246CBE3D07B';
wwv_flow_imp.g_varchar2_table(106) := '486F9DDCB7432F9DDB8D08782B8D02C05BF1CEC95BB31F93689577CE682BDBEBB0FFFBCF6145D76A689A66CE53E5E9D8B3017BFFF4399437BB73A2A43904EB392A5A6B71E0FBCFA7E748683EF39F27C9B372D73A1CF8CB172165ADB7E4EC9C6535C62269';
wwv_flow_imp.g_varchar2_table(107) := '31C94B019D1DE1E2586FFE0D2B8E1D6CC5C604164DC613232E9E0098292C7EBF1F1B9EDF8D237FF32ABA54B7F5DAA7BAD0B66335EAD6B7A0664D33DA76AEC5BAA7B763E7F79EC493FFDB37B1F6C92E48994C7571DBE304649EC4FA6776E0C9FFF59BD8FE';
wwv_flow_imp.g_varchar2_table(108) := 'EDC38ADF36C5770D6AD6B6A06E435BFAFD9A27B629F607F1C4FFF22AD63FBD03FE40EE43078F5B60FF2D3204A069FA02947300728BA1D74A5100782DE259FABB949E516C3C04105143005956EB8AEC91B2181AD7B5A163F7066C7A763776BE7624DDCDBF';
wwv_flow_imp.g_varchar2_table(109) := 'E9999D58B56B3DEA5634211C89B8C2D75238118A84D1B0A6151D7B362ABEBBB05B0DBFEC7CF550FA7DE7DE8D8A7D3BC2B168294C2B799B9178043E030160366C57720768802D085000D8220CF63542D6FF5F34585A540BF81088BA7B0220F820019B1190';
wwv_flow_imp.g_varchar2_table(110) := '9B28450D96A94EA56F092417F0DACC705B9BE33DE32800BC17F3AC3C4ECF28361802909BE5683E2DAB3A9999044860790482B108C2F1A86E25321150BEBBBA199840028A00058082C03F7D0289D492E13D00629565D02C4CD6D26F8129244002D9120856';
wwv_flow_imp.g_varchar2_table(111) := '446034F426E7FE8B06C23DDBF6BC90DF8B3E52007831EA59F86C761611AF2E5302803D005920655612C80B8148454CB71E1902E03C005D3C4CF88A0005C05720F89299C0522A9939416D9533FF70595CBDE31F099040B109044D56DF34FAEE16DB56FBB7';
wwv_flow_imp.g_varchar2_table(112) := 'E74D0B2900BC1977CB5EA70C0400D4897F68192BE3593682194980041E23100CF91FDBF6E0862519BE830C063CB895EF49E06B0214005FB3E0BB0C049229FD1F1059CF3E1809029C0498811C3791406109F802C66B1FC877D7E0EB5B58E31C56BB57CDA5';
wwv_flow_imp.g_varchar2_table(113) := '00F06AE42DFA9D343983F08743AA2340B3581BB3910009E48B80CFE8E6494AB7278D7AEFF26504EB7134010A004787AFF0C6A70C4E21344DF3DC0A6CE083046C42C05000281B136901A094807ACF3F2302DE4DA300F06EEC97EDB93AFE231831EE865C76';
wwv_flow_imp.g_varchar2_table(114) := '23AC800448202301B3210011EF3CFC6744C78D5F11A000F80A045F321390CB8932A700320740F35300E8F1E176122824017FC8F8E79B4300D6E87B3997F11EE46532F43D4D40CE22D26F32FC273D007EA371C80C65B8890448203F047C4163F19D54C377';
wwv_flow_imp.g_varchar2_table(115) := '46DFDFFC58C15A9C4C8002C0C9D12BB5ED9A0F3E934B914A6D22DB2701B712D04CFAF7932999C26B92C9AD702CFBE5ED8C1400DE8EBFA1F7D2FD2F4FBD4C3EBF1200EAA997CEED2440028523A0C9E5B7F2D46942BEBB3CFCEBC0E1E634010A803406FE97';
wwv_flow_imp.g_varchar2_table(116) := '0B019FCF8FF48F502E8559860448605904E4BBA719D490EEFE57C30006593C9FE4750014005EDF0396E3BFFCFA189C812CA76A962501123026A069EA0BC8EF9F3124A61A12A00030C4E3ED442DBDC48FA60B41CE3052497632EA026202091490807CFF60';
wwv_flow_imp.g_varchar2_table(117) := 'F0FDD334F5DD9567016D7076D5B49E0280FB40CE04924B0924134B39976741122081DC0988F84E1A0980B480CFBD7E96743F010A00F7C778591E6A9A3A8BD0A921B594422AA17FB7409D62DC4C02249007022200F4BF9D804FF3510218706692DA470881';
wwv_flow_imp.g_varchar2_table(118) := '048C0868EA27442F5D2E334A262900F4F8703B091492407A08C0A0019F12EF9AA619E46092D709F8BC0E80FE2F83801AFE5F5A482CA30216250112C8954072D1F8BBA7693CF8EBB3658A10A000100A7CEA1230FA099133100A005D744C20818212482C18';
wwv_flow_imp.g_varchar2_table(119) := 'CFBFB9370450501358B9C3095000383C800537DFE02C422E314E268CCF420A6E5F411A505D1BE9DB20F315AEE250909DA564952E99F4000434F9793792F02533BDE40DD3807B04640FB9F78EFF93400602FEF48F488604B5497A0016E616D53B67FFCD8F';
wwv_flow_imp.g_varchar2_table(120) := '4EE3FA875FE2E87F7D0B1FFC3F3FC77BFFE7CFF8742183F7FFEF9FE1B31FBE8D6B1F9EC1FCF0B4B3775A657DCA68FE8D3AEE077C7E958B7F24A04F8002409F0D531401CD6012A00880C5D905758E2867CA2AB303FF16D4C1FFCBB78EE1EA67E73139308A';
wwv_flow_imp.g_varchar2_table(121) := 'F9C9592CCECCF3E942060B537318EF1BC6B5CF2EE0D4AF3EC6E2F8AC03F7D8AF4D36EB01D0C09F77647C70E37D02DC43EE93E06B46023E832180E452128BB373305A8C2463A536DA3870E13646EE0CDAC8229A520C02E383A318BCDC538CA60AD64662DE';
wwv_flow_imp.g_varchar2_table(122) := 'B8F74DBEBBF22C9801ACD8F10428001C1FC2C23A60F803924A616E6AA6B00614B8F6A16E1EFC0B8CD8B6D54F8D4DD8D6362B862DCC28F16D90D16F307C6750CCF54974F06B0214005FB3E0BB0C04FC9AF138E2CCD814D4184086920ED9E4D31C6228CDCC';
wwv_flow_imp.g_varchar2_table(123) := '3781A4E6DCA1AB543285D909FD790C9A1ABAE31C807CEF31EEAB8F02C07D31CDAB47663F22220052469391F26A4DFE2B8BC4A3F9AF94353A8240281276849D998C4C4CCE6276DCB8F72DE80B642AEAF16D74FF410214000FD2E0FBC708880008FAF57F48';
wwv_flow_imp.g_varchar2_table(124) := 'E65437E4D2A2F1F5C88F556AA30DB1AA321B5943538A4920128F14B3B9BCB625936FE7C6F57B007C9A860005405E99BBB1320A00372CA4637D000010004944415446358F3EC98F888800BD2A5332117066412FD9F6DB231571F8027EDBDB4903F34F20E2';
wwv_flow_imp.g_varchar2_table(125) := '60F137373D87F969FDAB186411201101F9A7E6EC1A69FDC30428001EE6C14F8F1008A9B308B3AEC4F949E3AEC847AAB4D5C768650CC1B87E5770DBD64EFCBB1FFEEF7C3A9041DB964EFD7D4D9D21876211FD749BA7C8C1DF680683D977D6E6EED1BC2211';
wwv_flow_imp.g_varchar2_table(126) := 'A000281268273713345950647E42FF4CC4EE7E876BCB108CE90B80FECB7790E2FD8EEC1EC6C7EC939849EC1E4BF86A434875FF07A3A1AF3E39EF65766206A994BE04A000C814536E7B940005C0A344F8F93102415FF0B16D0F6E70F2A580A16818723078';
wwv_flow_imp.g_varchar2_table(127) := 'D09F07DFCBB5D6D3DD230F6EE27B071098B93382C482FE75F2F1C64A04C3CE1500532363865108AA9E3BC30C4C24014580024041E09F3181903F609861767C0A4EBD12402E978A96C70CFD9BB8C6B5020C01D93071F46ABFA155E53595F0059D39F72385';
wwv_flow_imp.g_varchar2_table(128) := '14E667E60DFD33EBB5332CECD244BAF538010A80C79970CB2304CCCE26A6C7A6E0E46180B2EA8A473C7EF8E3DD2BCE5E31EE616FBCF169E84A9FA1A365B515D07C9A611EBB262617935898D39F782B57ED04FDC6BD7676F58D76159700054071793BB235';
wwv_flow_imp.g_varchar2_table(129) := '9951AC69FA3F96D3A39390F5F31DE99C32BAACBA5CFDAFFF3770E98E7E22536C49A0FFE24D43BBCA6A2A0CD3ED9C383F3E8DC4BCBE0090AB76E469671F8A6F1B5BCC4480022013156E7B8880060D46BD00F3B3739833B824E9A1CA6CF8216C321B7CBC5F';
wwv_flow_imp.g_varchar2_table(130) := '8D274F1977B9DAD02DCF9AB430368BC9BBE386FE472AE386E9764E9C1D9E84AC03A0676340F323C43900E0C39C0005803923CFE79093FF68C078C2D478F7B06339C98A704657028863E35706E4854F0710309BB3110807213177802B8F9928E3FF13BDC3';
wwv_flow_imp.g_varchar2_table(131) := '4826F417DF329BB3F358A51ED840173313A000C8CC855B1F20203D00D14004AA23007A8FF141E70A80402C8C9A967A3DD7D2DBFBBEB89E7EE57FF627D07BF2AAA191558D35F0F99DFBD3376472F7CA885FFFB25643304CF41C01E77E0B3C17AAD23A1C0B';
wwv_flow_imp.g_varchar2_table(132) := '46E0335000B353335830599BBCB41EE8B7EE0BFA51DFD1AC9F41A55CFDF82C96E613EA1DFFEC4C40627445C54AD746D59DD5B8BA4D37D9EE098B6AEC7F6C68C4D04CF6003C8A879FF508F8F412B89D041E2420638A7E830581E6A7E7303930FA601147BD';
wwv_flow_imp.g_varchar2_table(133) := 'AF5BD30CCDA7FF75589C5BC0E0B11B8EF2C98BC6F67F7A1549837B53042241D4AE6E762C9AE98171A492060B00F903BC078063A35B7CC3F57FF18A6F0B5BB439815840BF6B7169218191EEBB36F740DFBC503C8ACAE61AFD0C2AE5FA0767D4FFFCB33381';
wwv_flow_imp.g_varchar2_table(134) := '6BEF19C7A8BABD1E912AA74E004C61B47BC810BF7C477D9A6698C76B89F4579F0005803E1BA63C4220EC0F3DB2E5E18FC36A6C5226293DBCD5399FDAB6AE86A6E9FF78F65EB885D9FE09E738E4314B6707263070A55BD76BE9E1695EB74237DDEE09D2B3';
wwv_flow_imp.g_varchar2_table(135) := '31D66D3C19351E8C4253FFECEE0BEDB307010A007BC4C1115684FD41F87DFABBCCE4F01896E6F4975FB5BB93320C2013028DECBCF3E105A364A69590C0ED77CF19B61EAD2953BD3CB58679EC9C28ABFF8DF7EA8FFF6B9A86A8412F9D9D7D2B9C6DACD988';
wwv_flow_imp.g_varchar2_table(136) := '80FEAFB95129A6799280F400849408D0735EC626674626F5926DBF3D1409A3AED3787CF8CAFBA7D418ACED5DF19E814B295C7CF7A4A1DF351D4D883AF8FAFF99E1092C2EE94F44F56B3EC3F53AC007093C428002E01120FCA84F4056170B9B0C038CF7C8';
wwv_flow_imp.g_varchar2_table(137) := '18A5FE2425FDDAED91D2BCAE1DFE6040D79899B1698C9CB9AD9BCE84D210183A751B0B26EBE3B7A8D896C6BAFCB43AD63F0C187CB52201E321BAFC58E1AC5A68AD31010A00633E4C7D84804C327A64D3431F87AEF763C96016F643996DF8A1BAAD1E72A7';
wwv_flow_imp.g_varchar2_table(138) := '3823D3DEFD3F7E827FFDFE7FE6D3460CDEFBCF6F18850C654D55A868A836CC63E74499643B9A16D73A566A403C10D149E46612C84C80022033176ED5216036C638DC338885D9799DD2F6DF2C67FF8D9DADF63794166645A06D73277C7E7F5665EC947976';
wwv_flow_imp.g_varchar2_table(139) := '78129343FACB1BCBF2BF118EFF3F12327E34234001604688E90F11F06B7E840CE6012493498CDEE887931F8D6BDBA169EA94CAC94ED0F63F10F0878368DCD0FE87CF4E7C33726B008BD373BAA6CB77D24C9CEB166682670950007836F4B939EE5307C6F2';
wwv_flow_imp.g_varchar2_table(140) := '50CCB0F0C0951E2417F4272B1916B64162AC3A8EA68DCE3E60D800A36D4CA85FD98470D4B9DDE3C9540A83378C6F491D63F7FF63FB1B379813A0003067C41C8F10A80CC5018313E4D1BE614CF53B77554071AEF3C016689A8193E0C3090402D1103A0F6C';
wwv_flow_imp.g_varchar2_table(141) := '7282A9BA364EF58D62CC68954DB59B56988872DDCA99E0690214009E0E7F6ECE4B7763C4E06A80C4FC0206AFF7E656B94D4AC5ABCBD1B673B54DACA119B91268DFB90665F555B916B745B9810BB70DEFFE2767FF01DEFEF79158F1A315021400562831CF';
wwv_flow_imp.g_varchar2_table(142) := '630464C5B1C7363EB061F0561F645D80073639EE6DC79E4D88375438CE6E1A7C8F40ACBE02ED5B9D2DE2120B8BE8BF627CD96985EA9193A139F041025912A000C81218B3DF2350168C42D605B8F7E9F1FFA7472631D93BFC788283B644CAA268DFB18E43';
wwv_flow_imp.g_varchar2_table(143) := '010E8AD983A6761CD88C4899F17C9507F3DBF1FDD4E03866A7670D4D93EFA261060F26D2656B042800AC7162AE470884D51040C460E191D45212FDE76FC3C9F70610975B36AC44F5EA46796BF86C6A6EC2CE9D3BF92C0203616D180C9558B9A21E4D6B5B';
wwv_flow_imp.g_varchar2_table(144) := 'D53BE7FEA552A97B67FF068BFF4483614321EE5CEF6979310850001483B20BDB902EC7F2A0F1D955EFE55B48CC3BF7DE0012B6403080D587B742F31B7F55FAFBFA313EAE7F9DB6D4C5E7F2098C8D8F41581BD52413FFD63ED505BFE637CA66FBB4C5C939';
wwv_flow_imp.g_varchar2_table(145) := '0C5E33984BA3011526DF41DB3B59100359A95502C6BF6A566B613E4F12280BC50CBBC717E6162033989D0EA7AAAE1ACD5B5799BA71F3F62DCC2FE85FAB6D5A0133181210B6C2D830934A6CD8D086EA861AF5CED97FA3B707313736ADEB44C81784D95C1C';
wwv_flow_imp.g_varchar2_table(146) := 'F04102060428000CE030C998804FD3D40F90F1F5D5B74F5F452AB1645C91CD5335685877781B02E180A1A54B8B095CBF710349F5CF302313B326204CD36C4D96998ED69663ED81AD2A625AD66DD8A9402A9944CFB91B8626C9C23F218345B90C0BBB3891';
wwv_flow_imp.g_varchar2_table(147) := 'AE59274001609D15733E4240533FB395A1B247B63EFC71F0462FC67B471EDEE8C04F72A7C0B54FEE30B55C266CDDBC79D3341F33644740980A5BB352EB9EE84238662C4ACDEAB043FAD8ED218CCACD7F0C8C290B460D52994402E6042800CC1931870181';
wwv_flow_imp.g_varchar2_table(148) := '7830024DD37473A41249747F795D37DD4909AD9B57591A0A181B1943774FB7935CB3B5ADC252989A19D9B46515EA3B9ACDB2D93E3D85146E1EBF00E951D23336E80F407A00C0C72304F8311B021400D9D062DEC708F8341F2AC326BD00D77B30D533F258';
wwv_flow_imp.g_varchar2_table(149) := '59A76DF0F97D587B702BCA9ACDEF2A373830889EFE3EA7B9683B7B7BFA7B212CCD0C8BD55560E3D33BE0F339FF276DEAEE18866E0F18BA2C3D6F4697E11A166622097C45C0F9DF96AF1CE14BE90854290160F463245702DCF9E28A3AAF31B89EA974E667';
wwv_flow_imp.g_varchar2_table(150) := 'D572A43C86AE6F1E44301E312D37D0DB87DE018A0053503A19E4E03FD06B7E63A95059043BBE7518C17048A726676DBE79EC92E1225A9AA641BE73CEF2AA38D6B295EC08500064C78BB93310906581E326E391BDD7BA31373693A1B4F336C5CBCBB0E5D5';
wwv_flow_imp.g_varchar2_table(151) := '7D90038F99F5FD3D2202CC0F6266F5782DBD77A01F560EFEC15848C5623F64E96637309A1D9E40DF45E395FF64ECDF4870BB81037D280E010A80E270767D2B359172407F2A407A3CF3F6894B70CBA3AEBD119D47B6406E356BE6537F4F2F7AFA0CAEE736';
wwv_flow_imp.g_varchar2_table(152) := 'ABC063E9C24A9899BAADCE84D73EBF0BB56D0DA6599D9041C6FE7BCEDE0052FA3D657E9F0FD5112E4F9D399EDC9A2D010A806C89317F4602617F08B22679C6C4AF36CA8FDBFCB43BAE93D794DA69DFDC899587367CE59DF1CB405F3F6EDFB98DA41A0831';
wwv_flow_imp.g_varchar2_table(153) := 'CEE9DD546173EBCE2D082B530AE9837F175AD7B6AB4868A6D99D90617A601CB74E5F353455CEFE6381B0611E269280550214005649319F29811A933393C46202BDA7AF99D6E3940C9A3AF474ECD8801507AC8980A1BB43B872F50A1612CE5E1DB110F111';
wwv_flow_imp.g_varchar2_table(154) := '2697AF5EC6F05D6BF78F58B16F1D566C5DAB22A015C29C92D4D97BF626961612FA6D2B57ABC2AAA74D3F87A753E87CF6042800B267C6123A04EECD05309E1C77FBDC75CC19AC6EA653B56D37FB355FFACA80860DED966C9C9E98C2C58B173131396129BF';
wwv_flow_imp.g_varchar2_table(155) := '1732090B613233A1BFEADD831C5A77AE4E2FF623EC1FDCEEE4F7332313E8BB74CBD005E96133BAFF8661612692400602140019A07053EE04E40C45D3D4A98A4E15F3E333E856BD0032DEA993C5719BE540B4E5C53DA85BDD62C976B9C5EBD52B57D1D7DF';
wwv_flow_imp.g_varchar2_table(156) := 'A70604F4C77B2D55E6E04CB20FF4F6F7425808132BAED4AD69C1FA435DF0FBFD56B23B26CFA5774F617EC660784C7DA5A4874D537D1E8E71AAA886B2B15C085000E4428D657409C8D500660B94DCF8E21226EF58EBEAD56DC86609816010DB5EDD8FAA96';
wwv_flow_imp.g_varchar2_table(157) := '1ACB96F5F5F6A5870466E6662D97714B46F1598643FA2D5CE677DFE7CAE65A6C7B793F02E1E0FD4DAE781DBB3384BB378D2F1795EF94F4B0B9C2613A611B021400B609853B0CF1A9B3FF6A93714A591DF0CA4767904ABAEBEC5744C0EE3F7E06AD5B3B2C';
wwv_flow_imp.g_varchar2_table(158) := '07734A8604CE5FC09DBE6E2C2169B99C533326524BB8DDDB8D8BCA67F1DDAA1F2D5B3AB0FB7B4FB9EEE02FABFD5DFEE89431060D30FB4E1957E0FE547A981B010A80DCB8B1940181742F40D078A6F270CF5D0C5EBE63508B33937C7E3F36BDB0076B0E6F';
wwv_flow_imp.g_varchar2_table(159) := '81954B04EF7B79B76F10E7CE9DC3F0E8B02B870552CAABBB23C3387FFE3C86FA07EFBB6DFAEA0F06B0E1B91DD8FCC26EC87BD3020ECBD07FEE36C67A8C7BC3E4FB24E3FF0E738DE63A800005800382E43413A517A03E6ABE5CEEC5F7BFC0C2A4FBBABF35';
wwv_flow_imp.g_varchar2_table(160) := '4D43E7FECDE87AF500229571CBE19315136FDDB8854B572F63DC459304C5978B572EE1CECD5B101FAD02918596BABE75102BB6AF83E673DF4FD5CCC814AE1D3B678843D334D49A5C5D6358812712E964AE04DCF7ADCA9504CBE595805CAB5C1E8A19D639';
wwv_flow_imp.g_varchar2_table(161) := '3F3587DBC72FAB7343770D05DC77BAAEA3197BBEFF2C2A57D6DFDF64E95566C35FBB721572D01C9D18530303CEE393545115DBC507F1657632BB5520AB3B1BB0F7FBCFA16E95F36FEEA317F41B9F9DC3DC843117E9FA97F17FBD3AB89D04964380026039';
wwv_flow_imp.g_varchar2_table(162) := 'F458D690406DB412664B96CA658193BDA386F53839311A8B62D71F3D8115FBADAD15F0A0AF3393D3B871F53A2E5CBC80BB237721E3E70FA6DBF1BDD838387C376DB3D82E3E6463A72FE047C7E1CDD8FEEA61C4CAADF79E64D3861DF24EF40DA3EF92F110';
wwv_flow_imp.g_varchar2_table(163) := '98DFE7837C8734CEFC370C191373274001903B3B96342120B396AB658960837C89B9055CFFECAC3A5F74DE59AE815B0F25050201AC3FB40D5B5FD99FD5BC80FB95C8E561776EDEC1975F7E891B776E626C7ADC5662400EFA63536369DBC4C6EE5B778C2F';
wwv_flow_imp.g_varchar2_table(164) := '69BBEFD823AFD2E5BFEDB50358A3864F822177CDF47FD0D5A5C412CEBF731249F5FAE0F687DE6B405DA4127E8D3FD10F71E187BC12E0DE95579CACEC5102D28569B678C9E0B53EDCBDDCF36851577DD6340DCD1B57E2C09F3F8FF246F3F911999C4F2592';
wwv_flow_imp.g_varchar2_table(165) := '18BD3B82EB97AEA527D3DDE8BE89D149110306ABC765AA280FDB12A944BAEDEB4A90C8C4BEEB97AFA76D131B73A9BE4231D9F7C7CFA26175AB3ADF5547AE7C75F40000100049444154BF5C2A7148997E75E63FD16F7C7BEC5820824A93AB691CE26E81CD';
wwv_flow_imp.g_varchar2_table(166) := '64F5CB214001B01C7A2C6B4AC0A7CE601A633550BFEA307A5C78FB04E6A7DC3721F0519F63D5E5D8FB27CF62EBCB7B11AE8C3D9A6CF9B34CA61B1D1CC18D2BD770F6CB73B872FD2A7A07FB313A358EB9A585BCCE1B48AAFE19A953EAEE19E8C3E5EB57D2';
wwv_flow_imp.g_varchar2_table(167) := '6D4ADB634A90882D960D7F2463ACAE025B5ED883BD7FF61CA2D5658FA4BAEFE3CCF814AE1F359EF827DF1559F4C7A744A3FB08D0233B11A000B053345C6A8B4C62929B9818B927DDDC573E3C83E492FBAF85F707FD68DEDCA17A035E40C7DE0D8854C58D';
wwv_flow_imp.g_varchar2_table(168) := 'D098A6255557F2E4D804FABB7B71E3B2EA1D38730E67CF9D5507EAABE8EEEDC1E0D05D8C8C8F62727A0A33F3B3984B2CA821847BBD06727097B379D926699247F24A19297B59090BA9EBBCAA53EA1EE8E9C3D4D824A44D53C30C3244D4C17EDDD33BB0FF';
wwv_flow_imp.g_varchar2_table(169) := '4F9F45CBB64EF8FCEEFF294A29217555EDE3B363530664802A75E66FF67D31ACC0438974757904DCFFAD5B1E1F96CE1381BA6815FC3EE3DDADF7DC4DF49CBD9EA716ED5F4D281AC6DA27BAB0E77B4F63D5C10D084442F9313A954A5F6E37A544C160FF00';
wwv_flow_imp.g_varchar2_table(170) := 'BA6FDFC1CD6B3770E5D2655C3C7701E7CF9CC5992FCEE0E4C9933875F28BF47BD926699247F24A19292B75A4CFF0559DF9302E180B2B5F37299F9FC1AA5DEB1008E7C9E77C1857E03A6E7C7A1EFD97BA0D5BF1FB7CA857DF15C34C4C24813C1130FE45CE';
wwv_flow_imp.g_varchar2_table(171) := '5323AC86046442606DA4D214C4A5F74F61E4D680693E37658856C4B1EE60170EFDF537D4C17103FCA1809BDC4BFB120807D17168230EFED54BCAD7AD889647D3DBBDF2DFB81AF3BFF6F139C0444849D7BF5FE3CFB2B5FD82B9964B807BDA7209B2BC6502';
wwv_flow_imp.g_varchar2_table(172) := 'D2B5190B460CF327179770EEADCFB1303B6F98CF8D89E170581D1CBB70E03FBC8C8E831B1176C141325C11C3AA039BD2E266ED816D08478CE3EFC6B8CE4E4CE3ECAF3F53C77EE32B5D64B2AC08003732A04FF624400160CFB8B8D22A9FA6A1395E6B3A14';
wwv_flow_imp.g_varchar2_table(173) := '303B3E8DCB1F9C8217E603640A74AC3C96BEC5F06E3534D0A10E9E658D5508445557B9E29729BF9DB6699A96B635DE5081354F6EC35EE5C3BA435BE1C503BFC425B9B4842B1F9FC1F4F0847CD47DFA7DBEF47743931980BAB998F02001BE5F3E010A80E5';
wwv_flow_imp.g_varchar2_table(174) := '33640D591008FA0290F90066BF73BD676F62E0E2AD2C6A765B560DF1EA72AC5507CFFD7FFE3C767EFB303A0E6C40797335D2F71850075A3B792CEBF497B7D6A2E3D026ECFA774FE2C00F5E42E79E8D8856B97F66BF5E1C64D25FF7A9EB90F5FEF5F2DCDF';
wwv_flow_imp.g_varchar2_table(175) := 'DE14AB45D8AF44DEFD0D7C25812210A00028026436F13001591BA032643EF3FDE207A72163A70F97F6DE27B994B2AAB51E6B0FAA33EA3F7B0EFBFFFA256CFDEE21346DEFC0722E255C2EC9686D399A777662CB770F62FFDFBC8CBD7FF20CD6ECDF82CA86';
wwv_flow_imp.g_varchar2_table(176) := '1A486FCF72EB777AF9F1EE615CFEF0B4A91B15E138CA43B95F126ADA802B33D0A97C10A000C80745D691358186580D64CCD3A8E0E2CC3CCEBD750C89C57B97AC19E5F54A9A5FF3211E89A179652BB63EB307D23BB0EF2F9EC7A697F762D5914D68DAD189';
wwv_flow_imp.g_varchar2_table(177) := 'DA752DA868AF43BCBE02CBB9B2205416557554A272453D6AD7B7A2795767BA8D2DAFEDC7BEBF7C017BFFF4596C797A375A56B5A76D12DBBC1207333FE5B2D6B36F7E0AB3CB25E53BD0A4BE0B66F5319D040A418002A0105459A729013958B4C4EB4CCF14';
wwv_flow_imp.g_varchar2_table(178) := 'A706C771F6E7472163A9A6957A2C83E6D3108E46D267DC6D9B3BB06EDF566C7D7637BA5E3B886DAFEEC7C6177763C3377663F50BDBD17E703D1ABB56A2666D332ADA6A11ABAF849CC1CB33DE50854A25186AD6B6A071FB2A957703D6BCB803EB9EDF890D';
wwv_flow_imp.g_varchar2_table(179) := '2FA8FABE7D1072674339D84B1B2DEB57A2B2BE1AE148189AA6798CBAB9BB72D0BFFAF197909B3A19E5F6FB7C688855ABEF80CF281BD33210E0A6FC10E09E971F8EAC250702217FF0DE35CF26C790C11BBDB8F1F179D359D43998E0BA221A3404343F62F1';
wwv_flow_imp.g_varchar2_table(180) := '386A9AEAD1D2D98ED5DBD663E3C1EDD8F6FC3EECFCE661ECF9E3677040F51AECFF8B17B0EFCF9FC7FE1F3C0799702869DB9EDBABF276A173EB3AB4AC6E436D731D22A148BA4EA9DB75C0F2EC502A95C2F56317D173DA7C3D8BFA683564C9DF3C9BC0EA48';
wwv_flow_imp.g_varchar2_table(181) := 'C032019FE59CCC48020520501DA94065A8CCB4E66B9F5FC0CD63974CF331833E013980CB7C02BFE6835F8984A03F805030987EEF57DB7CEA6C5EF2E8D7C014230229A883FFD1F390057F8CF2495AA51AF7AF0A9BEFF79297CF4709F073BE085000E48B24';
wwv_flow_imp.g_varchar2_table(182) := 'EBC999405DB4D2743E803AFDC7B5A367D1F3C515F5336B7C3D75CE86B020092C8340EFD91BB8FE99EAA94A1A2F671D0D86D1C871FF659066D17C11A000C81749D6933301B93430FD83A819572163AB173E388D91EBFDC619994A0245263078A507E77F77';
wwv_flow_imp.g_varchar2_table(183) := '0229937B59047C7E48D7BFF4C414D944D7344747F2478002207F2C59D33208C80D836452A059152202BEF8C5C718EF1E32CBCA7412280A81911B7D38F3ABA3A6077F2881DB1CAF55E3FEE1A2D8C54648C08C0005801921A6178D404528AEBA46AB61F690';
wwv_flow_imp.g_varchar2_table(184) := 'E5824FBF7914E377EE9A65653A091494C068CF104EFFE61844981A35A4699ADAB76B100F468DB231CD940033E4930005403E69B2AE6513904981E995024D6A9A9B98C1D9B78F63FAEEB8494E2693406108C8F2BE677EF10916A7E74C1B9035FEABC3E5A6';
wwv_flow_imp.g_varchar2_table(185) := 'F99881048A498002A098B4D99625023229B02A62FE63293FC0A7D470C0DCD8B4A57A998904F245606E7206C77FF201E6A7664DABAC0C97A971FF2AD37CCC604E8039F24B800220BF3C595B9E0834C6AA213F9C66D54D8F4CE2D88FDFC144F7B05956A693';
wwv_flow_imp.g_varchar2_table(186) := '405E088CDC1EC4673F7C1BF34A049855180F46D25DFF66F9984E02A5204001500AEA6CD39480062DBD4A5A3C643E663AA7CEC24EFEF2630C5FEE35AD97194860390486AFF5E2CC2F3FB174E62FB7BE6E2B6F80ACAFB09C3659F63E01BEE69B000540BE89';
wwv_flow_imp.g_varchar2_table(187) := 'B2BEBC11F06B3EB4C6EB202B069A55BAA044C0E9B73EC5E0A53B6659994E02391048A1FFC26D7CA1C6FC1766E64DCB470221B496D52B19AB99E66506122815010A80529167BB9608C8F5D27216253FA8660512738B38A5CECEBAB95890192AA667414056';
wwv_flow_imp.g_varchar2_table(188) := 'F8BB75FC32BEB470731FA956AEF56F2B6B800858F9CC677E08B096FC13A000C83F53D6986702215F400D07D458EA09400A38FFEE17B8F1FB739075D9F36C0AABF31881643289ABEF9FC6E5DF9FB1B43FC9F2CA2BCA1B2122C063A8E8AE03095000383068';
wwv_flow_imp.g_varchar2_table(189) := '5E34391608437A02E407D6D4FF540A573F3F8F0BBF3D8EE4D29269766620814C0496E61771F1DD93B871E232524A0864CAF3E036D937E5E06F65C8EAC1727C6F8500F3148200054021A8B2CE8210909E00F9819599D5A60D2811D07DF63ACEAA6EDBC5F9';
wwv_flow_imp.g_varchar2_table(190) := '05D3ECCC40020F12989F99C3B9778EA3FBD43540ED4B0FA6657A2FEBFBAF2C6F822C6B9D299DDB48C08E042800EC1815DAA44B407E609BE2B528B370758054D27FA91BC77FF42E260746E5239F24604840C6FB655F39F1E3F7D07FFEB661DEFB8932DBBF';
wwv_flow_imp.g_varchar2_table(191) := '5D8DF9B3DBFF3E91FCBFB2C6C210A000280C57D65A400222025AE2F5280FC52CB53239348EE36FBC7FEF4E8216BA722D55CA4CAE2320C345DD5F5CC5673F7A0753231396FCAB0CC7D19EBED48F3FA596803193AD0870AFB55538688C55023E4D4B5F6625';
wwv_flow_imp.g_varchar2_table(192) := '4BAC5A29B338B3909E1C78E1AD13981BE7CA8156987929CFDCC4342EFCEE382EBC731266EBFAA7B96880EC7BD21BA5414B6FE27F8522C07A0B458002A05064596F5108D4C7AA204F2B8DC95501322FE08B373EC4640F570EB4C2CC0B7926BA8770E25F3E';
wwv_flow_imp.g_varchar2_table(193) := '40CFD99B96DCD5340DB5914A34C4AAD5A19F077F4BD098C9960428006C19161A659580A67E82E5C7B8315E63B5082647C6F1E93FBF83EE8F2F2095485A2EC78CEE222082502E17FDF4C7EF607A6CD29A731AD207FEFA28D7F6B7066CF9B95843E1085000';
wwv_flow_imp.g_varchar2_table(194) := '148E2D6B2E2201B9D39AACBC667522562A99C2F9A3672077739BEDE71D058B182A5B34353B3289B33F3B8A2BC7CE5AB6472EF393C97EB2AF592EC48C246063021400360E0E4DCB8E804C0A94B502E4922CAB2507AEF5E08B9F7F84E12F6F43CE08AD9663';
wwv_flow_imp.g_varchar2_table(195) := '3E6712585A4C60E0CC2DC83050DF55EBCB46CBA5A76D65F58807A3CE74DCB156D3F04212A00028245DD65D7402117F08ED658D90D9D9561B9F9A98C289DF1EC5A91FBE8FA9EE11ABC598CF6104A6556C4FFDF803C83D23A6C62D76F92B1F655F6A2D6B40';
wwv_flow_imp.g_varchar2_table(196) := '58ED5BEA23FF48C0350428005C134A3A729F805C2120B3B3E5A9696AD0F67E82C9EBDDFE411CFDC93BB8F2E671CC8FF24A01135C8E499E1B9EC2A55F9FC0A73F7917C3034396EDF6FB7C907DA8395EC73BFA59A696DF8CACADB00428000ACB97B5978880';
wwv_flow_imp.g_varchar2_table(197) := '060D55E132C8CA81E140D0B2153229F0C6F96B38F9C6EF31A88605643958CB8599D156049289250C9EBE85136F7C805BE7AE62497DB66A60C81F448B3AF0CB3E64B50CF39180D3085000382D62B4372B02D14058898026C42DAE1C78BFF2C9B1099C52C3';
wwv_flow_imp.g_varchar2_table(198) := '02E77EFE1966FAC6EE6FE6AB43084CF78FE3CB373EC6A9DF7D8A6935C4938DD9B2AF8870E4787F36D40A919775169A000540A109B3FE9213F06B3EB495D5DF5B2F40CBCE9CFE5B3DF8E49FDEC2D5DF9CC0FCD84C768599BBE80464E8E6D2AF3EC7273FFC';
wwv_flow_imp.g_varchar2_table(199) := '2D06EEF465D7BEDA37644D09D957AC5E4D925D03CC4D02F622400160AF78D09A0211D0D49080AC1720DDBAD2BD9B4D33C9540AD7CF5EC5E7FFFC1EBA3FBE8485B41048655305F31698C0ECF0247A3EBA8013FFFA3E6E5DB89EF5151DF72FF1937D44F695';
wwv_flow_imp.g_varchar2_table(200) := '029BCBEA2D106096C213A000283C63B660230215A13864EDF68A703C6BAB6626A770FEE8297CF16F1FA685809C6D0214025983CC5B81146482DFED8F2FA871FEF771EED333902B3AB2AD5E2E1F953BF9B1CB3F5B72CCEF740214004E8F20EDCF9AC0BD9B';
wwv_flow_imp.g_varchar2_table(201) := '09D561454513E2C148D6E5C787C79410388D4FFEF137B8FAD6297510B27E4959D68DB1C06304D277ECBB3B86736F7E8EDFFFE39BB878F40C6626B21F9E91BBF8C93E90CD02528F19C30D0522C06A8B418002A01894D9862D09C40261C8F5DDB278907401';
wwv_flow_imp.g_varchar2_table(202) := '676BE4622281EB672E2B21F05B9CFFB74F317E631029DE6D305B8C96F327161318BADA8393FFFA013EFD6FBF43CFF91B4032FB1E1819DF9775FC65AC5FF601CB06302309B88C000580CB024A77B223E0D3349405A35855D18C5C8605A4B5447209DDD76E';
wwv_flow_imp.g_varchar2_table(203) := 'E1F8CF3FC4F99F7E86D14B7D581C9F516220FB8393D4C7E7D7046475C6D9F169749FBE86E3FFF22E4EFDF228866F0D20B594C33D1C34A4178892B37EB9939F4FE3CFDFD7A4EDF58ED6148700BF01C5E1CC566C4EC0AF0E063241500E0ED2359C8BB9B2CC';
wwv_flow_imp.g_varchar2_table(204) := '6CCFF5DBF8FC17BFC727EA0CF5DAFBA731D13D92DBC12A17035C5466617E0183377A71EE9DE3F8FC5FDEC3F9DF1DC744DF28E4DAFE5CDC9498CA38BF2CEA13F20572A9826548C0750428005C17523AB41C02D225DC56D600B9BB60B6570B3CD8EEFCEC1C';
wwv_flow_imp.g_varchar2_table(205) := 'AE9FBC8463FFFC368EFDFD5BB8F5C19798EE1F839CD13E988FEFEF1190717DE94919EEBE8B0BBF3B814FFEF64D9C7AE343F49EBA8E39D503702F57F6FF4702A1742CA5BB5FD684C8BE0696283E01B6582C021400C522CD761C43C0A78605E48E6F2B2B9A';
wwv_flow_imp.g_varchar2_table(206) := '2063C532669CABF17209E1F8F8382E7D7E1E477FFC364EFEE33BE8F9F812E40E849C2F0048AFC9B83AE85F79EF343EFDFFDFC2173FF900774E5FC5C2EC7CAEC8D3E5644E878A70C50600000F7549444154C46E45791324963ED5C3934EE07F2440027F20';
wwv_flow_imp.g_varchar2_table(207) := '4001F007147C43020F13F0AB83868C15AFAE6A85CC1497B3C9877364F749BAAF87878671EEE8297CFAC67B38FDB34FD0FDC5154CF40E2331338FE4E292AAD0CDF30652CAC704E6A76631D27B17D78F5FC0F19F7E80133FFD08374F5CC2CCD044CE5DFC0A';
wwv_flow_imp.g_varchar2_table(208) := '5CFA4FEE0429B1EAAC6C81C4CEA7C45C3A81FF3986000D2D1E010A80E2B1664B0E25A041835C2B2ECBC336C76B210719B56959DE2CAA33DCC16B3D38FFCE491CFBD13BE92B09CEFDFA18BA4F5CC544CF70FA0C38E582350692C924643864AC7B08373FBF';
wwv_flow_imp.g_varchar2_table(209) := '88533FFF049FFCC3AF71FC9FDEC5D5F7CF60FCD61012730BCB6229B190CB39E5C0DFAE866F245612B3E555CAD224E07E021400EE8F313DCC1301E946AE0C97410E32CDB15A2CB747E0BE59324C30373D8BBECBB771FEBD93F8F4476FE3E3FFF75738F10F';
wwv_flow_imp.g_varchar2_table(210) := '6FE3DAAF4EE2EEC99B98E91EC3D2DCA29204F6ED2110C192989EC7D4AD610C9EB88E2BBF3A8EE3FFE56DFCFEFFFA398EFDF81D5CFEE00C866EF461717EF1BEEBCB7BD50099DCD71AAF477B79635AA4498C9657294B9796005B2F26015F311B635B24E006';
wwv_flow_imp.g_varchar2_table(211) := '0272901121207304565434667DA3212B0C16171731323C826B17AEE0D47BC7F0E9CFDFC3A73FFC1D4EA833E7B33F3D8A6BEF9C46DFC96B18BDD287E9DEB1F4F2C42210ACD4BD9C3CA9642A7D89E34CDF18C6AEF5A3FFD40DDCF8FD597CF9D34F946DCAC6';
wwv_flow_imp.g_varchar2_table(212) := '1FFD0EC77EFE014E7F7002372E5CC3D8C828A4CC72DA7CACAC3AF09785A2E8A86886F4CA9487628F65E10612200173021400E68C9883043212D054DF732C10819C818A18A88D56A67B05344DCB983FD78D72E540626601D3A3936AEC7C08BD576FE3DA17';
wwv_flow_imp.g_varchar2_table(213) := '1771EEBD1338F98B8F70EC5FDEC169D5B57E410D275CFBE86CFA9AF9BE0BB770F76A2F866F0F62BC7F04D343E3AAFC146627A6313735931E8797B178792E4CCFA53FCF8E4F617A6422FD1C1F18C1B03A5BBF7BA51B7DE76EE2CEC92BB8F6D19738F7E667';
wwv_flow_imp.g_varchar2_table(214) := '38FDAB4F71F2E71FE2C4CF3EC497EF7C8E2BC7CEA1EFEA1D65DB5DCC8C4D23A1CEF053AAEB3F577F3395D3342DCD5618CB815FBAFBC3FE50A6ACDCE6600234BDB80428008ACB9BADB990804C34934BCCEAA355E9AE689927105767A84A1F14D45B193A58';
wwv_flow_imp.g_varchar2_table(215) := '52075A599170747018BD176EE2DAA7E7D2D7CC7FA90ED25FFC541DA4FFE53D7CF6DF7E878FFFCB6FF0F1DFFD0A1FFD7FEAF9776FE2E83FFE16C77EF8363E53BD0A1FFFFDAFF1FBBFFD253EFCDB3721EFE5F9D97F55BD0D6FFC1E5FFCEC637CF9EBCF70E1';
wwv_flow_imp.g_varchar2_table(216) := 'DD93AAEEF3E8BD78EBDE817E7206D2B68893423A295760C8024D2DF1BA345B612C077EADD0700BE914EB26019B10A000B0492068863B08F8351FD2371C2A6BC0BAAA15906586CB5517B54F9DC1DAC1433960CBD5067299DDAC3A88CF4DCEAA31F905A412';
wwv_flow_imp.g_varchar2_table(217) := '4920658FF905C2AA321C5707FC067456B6420EFEC2D0AFD8DA81216D281401D65B6C021400C526CEF63C43C0A70EFAB2CC704B591D3A2A5BD01CAF4555A43C7D15819CD97A068489A37E9F2FCD44D808AB558A559362150F46210C4D8A33990448204702';
wwv_flow_imp.g_varchar2_table(218) := '14003982633112B04A40BAAB83BE0064E26053AC06B2D2A01CE8EA6355285343056931A059ADCD05F994AFE2B30C93080319CF1726C2467A4F428A95C62E7E17043A3B1798BBF80428008ACF9C2D7A9C805F7565CBE4C1DA48655A0CC842439D152D90B3';
wwv_flow_imp.g_varchar2_table(219) := 'DE72355C200747B721129FA45B5F7A41C457F1592EA71406C24298B8CD67FA43027627400160F708D13ED713D0D4D96EC81F4455B80CD233207726ECA86C4EAF612FDDE2F16004E140107E9FFABA6AF6C621077AB155CEEEABD57087889A55CA978EAFBA';
wwv_flow_imp.g_varchar2_table(220) := 'F5A517447CD594CFF6F684D61597005B2B0501F58B528A66D926099040260272604C1F44FD21C81AF6D22D2E8BDCB49635A029568BC66835E4C05AA6860E22811024AF4F53A5D4337D4CD532D59AA76D52B77A6A9A961E9BF7FB7C696122B6884D8DB16A';
wwv_flow_imp.g_varchar2_table(221) := '34AA210EB9E35E5B597DFABD889A88F2C5AF7A3DB4B481E0830448C0260428006C12089A41024604645CBC3C145307FF8AF48155C6CCA5A740BAD265A6BC88041108D2A52E67D99257CEC2A5F740962E16B12067E672F62DA2419E7E9F2F2D20E4BDDC3C';
wwv_flow_imp.g_varchar2_table(222) := '47D2259FE49772525EEA91AE7BE989A88D54A44588B4256DAEA96A43871ABA105BE4C05FADD225BF1CF079B0071F591060D6D210F095A659B64A0224900F0272A09503782C104E0F21D4452BD30241C6DA5BE275685167E2ADF1FAF45C033950B7973740';
wwv_flow_imp.g_varchar2_table(223) := '162D5A51D1A45E9B21AFE96779E31FF248FE7BE5EAD01CAF55F5D5A241F53CD446AAD26D485BD2A6B49D0F1F58070990406908500094863B5B258182109083B22FDD45EF835F75BBCB530ED6F2942B11EE3FA547E1C1E7FDED924F9E52CEA7CADF7B6AE9';
wwv_flow_imp.g_varchar2_table(224) := '2E7F9FAA177C9040DE09B0C25211A000281579B64B02244002244002252440015042F86C9A04488004BC4E80FE978E000540E9D8B365122001122001122819010A8092A167C324400224E07502F4BF940428004A499F6D93000990000990408908500094';
wwv_flow_imp.g_varchar2_table(225) := '083C9B2501122001AF13A0FFA5254001505AFE6C9D044880044880044A428002A024D8D92809900009789D00FD2F35010A80524780ED93000990000990400908500094003A9B2401122001AF13A0FFA527400150FA18D00212200112200112283A010A80';
wwv_flow_imp.g_varchar2_table(226) := 'A223678324400224E07502F4DF0E042800EC1005DA4002244002244002452640015064E06C8E04488004BC4E80FEDB830005803DE2402B48800448800448A0A80428008A8A9B8D9100099080D709D07FBB10A000B04B2468070990000990000914910005';
wwv_flow_imp.g_varchar2_table(227) := '401161B32912200112F03A01FA6F1F021400F689052D2101122001122081A211A000281A6A3644022440025E2740FFED448002C04ED1A02D2440022440022450240214004502CD6648800448C0EB04E8BFBD085000D82B1EB486044880044880048A4280';
wwv_flow_imp.g_varchar2_table(228) := '02A02898D90809900009789D00FDB71B010A00BB4584F69000099000099040110850001401329B2001122001AF13A0FFF623400160BF98D022122001122001122838010A808223660324400224E07502F4DF8E042800EC1815DA44022440022440020526';
wwv_flow_imp.g_varchar2_table(229) := '40015060C0AC9E04488004BC4E80FEDB930005803DE342AB48800448800448A0A00428000A8A97959300099080D709D07FBB12A000B06B64681709900009900009149000054001E1B26A12200112F03A01FA6F5F021400F68D0D2D230112200112208182';
wwv_flow_imp.g_varchar2_table(230) := '11A00028185A564C022440025E2740FFED4C8002C0CED1A16D2440022440022450200214000502CB6A49800448C0EB04E8BFBD095000D83B3EB48E044880044880040A428002A02058592909900009789D00FDB73B010A00BB4788F69100099000099040';
wwv_flow_imp.g_varchar2_table(231) := '0108500014002AAB2401122001AF13A0FFF627400160FF18D14212200112200112C83B010A80BC23658524400224E07502F4DF090428009C1025DA4802244002244002792640019067A0AC8E04488004BC4E80FE3B8300058033E2442B49800448800448';
wwv_flow_imp.g_varchar2_table(232) := '20AF042800F28A93959100099080D709D07FA710A000704AA4682709900009900009E4910005401E61B22A12200112F03A01FAEF1C021400CE89152D2501122001122081BC11A000C81B4A5644022440025E2740FF9D448002C049D1A2AD244002244002';
wwv_flow_imp.g_varchar2_table(233) := '2490270214007902C96A48800448C0EB04E8BFB3085000382B5EB49604488004488004F2428002202F18590909900009789D00FD771A010A00A7458CF692000990000990401E085000E40122AB2001122001AF13A0FFCE234001E0BC98D1621220011220';
wwv_flow_imp.g_varchar2_table(234) := '01125836010A806523640524400224E07502F4DF890428009C1835DA4C02244002244002CB244001B04C802C4E022440025E2740FF9D498002C09971A3D524400224400224B02C021400CBC2C7C224400224E07502F4DFA90428009C1A39DA4D02244002';
wwv_flow_imp.g_varchar2_table(235) := '244002CB204001B00C782C4A022440025E2740FF9D4B8002C0B9B1A3E5244002244002249033010A809CD1B12009900009789D00FD7732010A0027478FB693000990000990408E0428007204C76224400224E07502F4DFD90428009C1D3F5A4F02244002';
wwv_flow_imp.g_varchar2_table(236) := '2440023911A000C8091B0B9100099080D709D07FA713A000707A04693F09900009900009E44080022007682C42022440025E2740FF9D4F8002C0F931A407244002244002249035010A80AC91B10009900009789D00FD7703010A003744913E9000099000';
wwv_flow_imp.g_varchar2_table(237) := '09904096042800B204C6EC24400224E07502F4DF1D042800DC11477A41022440022440025911A000C80A17339300099080D709D07FB710A000704B24E9070990000990000964418002200B58CC4A022440025E2740FFDD438002C03DB1A4272440022440';
wwv_flow_imp.g_varchar2_table(238) := '022460990005806554CC48022440025E2740FFDD448002C04DD1A42F2440022440022460910005804550CC46022440025E2740FFDD458002C05DF1A437244002244002246089000580254CCC44022440025E2740FFDD468002C06D11A53F244002244002';
wwv_flow_imp.g_varchar2_table(239) := '2460810005800548CC42022440025E2740FFDD478002C07D31A54724400224400224604A8002C01411339000099080D709D07F3712A000706354E913099000099000099810A0003001C46412200112F03A01FAEF4E021400EE8C2BBD2201122001122001';
wwv_flow_imp.g_varchar2_table(240) := '4302140086789848022440025E2740FFDD4A8002C0AD91A55F2440022440022460408002C0000E9348800448C0EB04E8BF7B095000B837B6F48C0448800448800474095000E8A2610209900009789D00FD7733010A00374797BE91000990000990800E01';
wwv_flow_imp.g_varchar2_table(241) := '0A001D30DC4C022440025E2740FFDD4D8002C0DDF1A577244002244002249091000540462CDC48022440025E2740FFDD4E8002C0ED11A67F2440022440022490810005400628DC44022440025E2740FFDD4F8002C0FD31A68724400224400224F018010A';
wwv_flow_imp.g_varchar2_table(242) := '80C790700309900009789D00FDF702010A002F44993E92000990000990C0230428001E01C28F24400224E07502F4DF1B042800BC11677A49022440022440020F11A0007808073F9000099080D709D07FAF10A000F04AA4E927099000099000093C408002';
wwv_flow_imp.g_varchar2_table(243) := 'E001187C4B022440025E2740FFBD438002C03BB1A6A724400224400224F0070214007F40C13724400224E07502F4DF4B042800BC146DFA4A022440022440025F11A000F80A045F48800448C0EB04E8BFB7085000782BDEF49604488004488004D2042800';
wwv_flow_imp.g_varchar2_table(244) := 'D218F81F09900009789D00FDF71A010A00AF459CFE9200099000099080224001A020F08F04488004BC4E80FE7B8F000580F7624E8F49800448800448001400DC0948800448C0F30408C08B042800BC1875FA4C0224400224E0790214009EDF0508800448';
wwv_flow_imp.g_varchar2_table(245) := 'C0EB04E8BF370950007833EEF49A0448800448C0E30428003CBE03D07D122001AF13A0FF5E254001E0D5C8D36F1220011220014F13A000F074F8E93C099080D709D07FEF12A000F06EECE939099000099080870950007838F8749D0448C0EB04E8BF9709';
wwv_flow_imp.g_varchar2_table(246) := '50007839FAF49D0448800448C0B30428003C1B7A3A4E0224E07502F4DFDB04FE07000000FFFF7C8D215700000006494441540300494C34E145D929640000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26246226853394040414)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(26246228143853040415)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(26246236969367040459)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(26246236969367040459)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(26246237655176040461)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(26246237230851040460)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/fot_job_job_ref
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(26247119566021699154)
,p_lov_name=>'FOT_JOB.JOB_REF'
,p_static_id=>'fot-job-job-ref'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'FOT_JOB'
,p_return_column_name=>'JOB_ID'
,p_display_column_name=>'JOB_REF'
,p_default_sort_column_name=>'JOB_REF'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:gocSFVIHFpKbo9wp0K2by7ktD6RWnYa4MjU51YAb5Ag'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(26246228430733040417)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(26246239933005040464)
,p_group_name=>'User Settings'
,p_static_id=>'user-settings'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(26246223248212040401)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110128Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26662274225360216199)
,p_short_name=>'Assign Job page'
,p_static_id=>'assign-job-page'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261223110128Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110128Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26246223450541040401)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26247118325362698942)
,p_short_name=>'Log Visit'
,p_static_id=>'log-visit'
,p_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>3
,p_created_on=>wwv_flow_imp.dz('20261222030156Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030156Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26246444942448066266)
,p_short_name=>'My Jobs'
,p_static_id=>'my-jobs'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261222030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030056Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(26246224119183040403)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(26246222537371040400)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(26246240176090040465)
,p_build_option_name=>'Feature: Push Notifications'
,p_static_id=>'feature-push-notifications'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:3WlknQG5FntlPjuOlArqfjFp2TNiokODRfRu8mMBFuw'
,p_feature_identifier=>'APPLICATION_PUSH_NOTIFICATIONS'
,p_build_option_comment=>'Allow users to subscribe to push notifications on their devices.'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(26246240444236040465)
,p_build_option_name=>'Feature: User Settings'
,p_static_id=>'feature-user-settings'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:JnASmz458-j5t7kNO3o77354WxlsY67o7JM4yPsoWsg'
,p_feature_identifier=>'APPLICATION_USER_SETTINGS'
,p_build_option_comment=>'The user settings page is a drawer that links to all user settings pages.'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(26246222844469040400)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_updated_on=>wwv_flow_imp.dz('20261223104427Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222025637Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Scenario 5'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246236381920040458)
,p_plug_name=>'Scenario 5'
,p_static_id=>'scenario-5'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'My Jobs'
,p_alias=>'MY-JOBS'
,p_step_title=>'My Jobs'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'23'
,p_created_on=>wwv_flow_imp.dz('20261222030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246444460618066234)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26246223248212040401)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261222030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030056Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246445553708066570)
,p_plug_name=>'My Jobs'
,p_static_id=>'my-jobs'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM fot_job WHERE /*assigned_to = :APP_USER AND*/ status <> ''DONE'''
,p_query_order_by_type=>'ITEM'
,p_query_order_by=>'{ "itemName": "P2_ORDER_BY", "orderBys": [{"key":"JOB_ID","expr":"\"JOB_ID\" asc"}]}'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261222030059Z')
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(26246445873135066572)
,p_region_id=>wwv_flow_imp.id(26246445553708066570)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'JOB_REF'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'CUSTOMER'
,p_body_adv_formatting=>false
,p_body_column_name=>'ADDRESS'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(26247201502183706806)
,p_card_id=>wwv_flow_imp.id(26246445873135066572)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>10
,p_label=>'Full Card'
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_JOB_ID:&JOB_ID.'
,p_button_display_type=>'TEXT'
,p_is_hot=>false
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246446786900066574)
,p_name=>'P2_ORDER_BY'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26246445553708066570)
,p_item_display_point=>'ORDER_BY_ITEM'
,p_item_default=>'JOB_ID'
,p_prompt=>'Order By'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:Job Id;JOB_ID'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_warn_on_unsaved_changes=>'I'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030059Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030059Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Log Visit'
,p_alias=>'LOG-VISIT'
,p_step_title=>'Log Visit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261222030155Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223142103Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26247117896838698911)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26246223248212040401)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261222030156Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030156Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26247118769545699151)
,p_plug_name=>'Log Visit'
,p_static_id=>'log-visit'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'FOT_VISIT_LOG'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26247126722046699164)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26247128051100699166)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P3_LOG_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26247127246979699165)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(26247118769545699151)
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
,p_button_condition=>'P3_LOG_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26247127617511699165)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P3_LOG_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26247128429116699166)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247119494533699154)
,p_name=>'P3_JOB_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_prompt=>'Job Id'
,p_source=>'JOB_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FOT_JOB.JOB_REF'
,p_lov_display_null=>'YES'
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247120933711699157)
,p_name=>'P3_LAT'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_source=>'LAT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222031605Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247120113601699156)
,p_name=>'P3_LOGGED_BY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_default=>'APP_USER'
,p_item_default_type=>'ITEM'
,p_prompt=>'Logged By'
,p_source=>'LOGGED_BY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261223142017Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247119003846699152)
,p_name=>'P3_LOG_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_source=>'LOG_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247121370895699158)
,p_name=>'P3_LON'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_source=>'LON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222031605Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247121711607699158)
,p_name=>'P3_NOTES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_prompt=>'Notes'
,p_source=>'NOTES'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>4000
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
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247122178126699159)
,p_name=>'P3_PHOTO'
,p_source_data_type=>'BLOB'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_prompt=>'Photo'
,p_source=>'PHOTO'
,p_display_as=>'NATIVE_IMAGE_UPLOAD'
,p_cSize=>60
,p_cMaxlength=>255
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_copy_paste', 'N',
  'allow_cropping', 'N',
  'display_as', 'DROPZONE_ICON',
  'display_download_link', 'Y',
  'preview_size', 'AUTO',
  'storage_type', 'DB_COLUMN')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030250Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26247120529809699157)
,p_name=>'P3_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_item_source_plug_id=>wwv_flow_imp.id(26247118769545699151)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:En route;EN_ROUTE,On site;ON_SITE,Done;DONE,Failed;FAILED'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261223035639Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(26247201040368706801)
,p_name=>'Get Current Position'
,p_static_id=>'get-current-position'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
,p_created_on=>wwv_flow_imp.dz('20261222030445Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030445Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(26247201126409706802)
,p_event_id=>wwv_flow_imp.id(26247201040368706801)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-get-current-position'
,p_action=>'NATIVE_GET_CURRENT_POSITION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_high_accuracy', 'N',
  'latitude_item', 'P3_LAT',
  'longitude_item', 'P3_LON',
  'return_type', 'lat_long')).to_clob
,p_wait_for_result=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222030445Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030445Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26247128859054699166)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(26247118769545699151)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Log Visit'
,p_static_id=>'initialize-form-log-visit'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>26247128859054699166
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26247129233846699167)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26247118769545699151)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Log Visit'
,p_static_id=>'process-form-log-visit'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26247129233846699167
,p_created_on=>wwv_flow_imp.dz('20261222030158Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030158Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26247201224470706803)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Job Status'
,p_static_id=>'update-job-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  UPDATE fot_job',
'     SET status = :P3_STATUS',
'   WHERE job_id = :P3_JOB_ID',
'     AND assigned_to = :APP_USER;',
'',
'  IF SQL%ROWCOUNT = 0 THEN',
'    raise_application_error(-20020,',
'      ''Job not found, or it is not assigned to you.'');',
'  END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26247128051100699166)
,p_internal_uid=>26247201224470706803
,p_created_on=>wwv_flow_imp.dz('20261222030716Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030800Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Assign Job page'
,p_alias=>'ASSIGN-JOB-PAGE'
,p_step_title=>'Assign Job page'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261223110128Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223142844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26662306673257216399)
,p_plug_name=>'Assign Job page'
,p_static_id=>'assign-job-page'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'FOT_JOB'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26662272969574216168)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26246223248212040401)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261223110128Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110128Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26662312164870216404)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26662313477984216405)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'CREATE'
,p_button_condition=>'P4_JOB_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26662312666595216405)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(26662306673257216399)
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
,p_button_condition=>'P4_JOB_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26662313027195216405)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P4_JOB_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(26662313846666216406)
,p_branch_action=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662308180779216401)
,p_name=>'P4_ADDRESS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_prompt=>'Address'
,p_source=>'ADDRESS'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>400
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
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662308541493216401)
,p_name=>'P4_ASSIGNED_TO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_prompt=>'Assigned To'
,p_source=>'ASSIGNED_TO'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT user_name d, user_name r',
'  FROM apex_workspace_apex_users',
' ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110235Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662307780569216400)
,p_name=>'P4_CUSTOMER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_prompt=>'Customer'
,p_source=>'CUSTOMER'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662309492415216402)
,p_name=>'P4_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_prompt=>'Due Date'
,p_source=>'DUE_DATE'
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
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662306984851216399)
,p_name=>'P4_JOB_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_source=>'JOB_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662307393536216400)
,p_name=>'P4_JOB_REF'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_prompt=>'Job Ref'
,p_source=>'JOB_REF'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>30
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26662309034357216402)
,p_name=>'P4_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_source_plug_id=>wwv_flow_imp.id(26662306673257216399)
,p_item_default=>'ASSIGNED'
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110210Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26662314218867216406)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(26662306673257216399)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Assign Job page'
,p_static_id=>'initialize-form-assign-job-page'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>26662314218867216406
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26247201443915706805)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Notification'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF apex_pwa.has_push_subscription(',
'       p_application_id => :APP_ID,',
'       p_user_name      => :P4_ASSIGNED_TO) THEN',
'    apex_pwa.send_push_notification(',
'      p_application_id => :APP_ID,',
'      p_user_name      => :P4_ASSIGNED_TO,',
'      p_title          => ''New job '' || :P4_JOB_REF,',
'      p_body           => :P4_CUSTOMER || '' - due '' || :P4_DUE_DATE);',
'    apex_pwa.push_queue;',
'  END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(26662313477984216405)
,p_internal_uid=>26247201443915706805
,p_created_on=>wwv_flow_imp.dz('20261223110351Z')
,p_updated_on=>wwv_flow_imp.dz('20261223142844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26662314621243216407)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(26662306673257216399)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Assign Job page'
,p_static_id=>'process-form-assign-job-page'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26662314621243216407
,p_created_on=>wwv_flow_imp.dz('20261223110130Z')
,p_updated_on=>wwv_flow_imp.dz('20261223110130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Scenario 5 - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261222025637Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246229056190040419)
,p_plug_name=>'Scenario 5'
,p_static_id=>'scenario-5'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26246230974839040452)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26246229056190040419)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246229850415040450)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26246229056190040419)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246230653746040451)
,p_name=>'P9999_PERSISTENT_AUTH'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26246229056190040419)
,p_prompt=>'Remember me'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246230276151040451)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26246229056190040419)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled and not apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246229453995040449)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26246229056190040419)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26246235000886040456)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26246235000886040456
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26246234673588040455)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>26246234673588040455
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26246231337959040452)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26246231337959040452
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26246232398571040453)
,p_page_process_id=>wwv_flow_imp.id(26246231337959040452)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26246232803415040453)
,p_page_process_id=>wwv_flow_imp.id(26246231337959040452)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P9999_PERSISTENT_AUTH'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26246231896319040453)
,p_page_process_id=>wwv_flow_imp.id(26246231337959040452)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26246233267544040454)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26246233267544040454
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26246234278257040454)
,p_page_process_id=>wwv_flow_imp.id(26246233267544040454)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26246233761341040454)
,p_page_process_id=>wwv_flow_imp.id(26246233267544040454)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_20000
begin
wwv_flow_imp_page.create_page(
 p_id=>20000
,p_name=>'Settings'
,p_alias=>'SETTINGS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(26246239933005040464)
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:t-Dialog--noPadding:js-dialog-class-t-Drawer--pullOutEnd:js-dialog-class-t-Drawer--md'
,p_required_patch=>wwv_flow_imp.id(26246240444236040465)
,p_protection_level=>'C'
,p_help_text=>'This page contains a list of settings applicable to the current application user.'
,p_page_component_map=>'23'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246245182003040477)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user'
,p_region_template_options=>'#DEFAULT#:t-HeroRegion--hideIcon'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246245532079040479)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user-2'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--styleB'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_WORKSPACE_APEX_USERS'
,p_query_where=>'user_name = :APP_USER and workspace_id = :WORKSPACE_ID'
,p_include_rowid_column=>false
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 ',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(26246246026433040481)
,p_region_id=>wwv_flow_imp.id(26246245532079040479)
,p_layout_type=>'ROW'
,p_card_css_classes=>'a-CardView--noUI'
,p_title_adv_formatting=>false
,p_title_column_name=>'USER_NAME'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'EMAIL'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'INITIALS'
,p_icon_class_column_name=>'EMAIL'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246246513040040482)
,p_plug_name=>'Settings'
,p_static_id=>'settings'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-MediaList--showBadges:u-colors'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(26246244035261040474)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_20010
begin
wwv_flow_imp_page.create_page(
 p_id=>20010
,p_name=>'Push Notifications'
,p_alias=>'PUSH-NOTIFICATIONS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings - Push Notifications'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(26246239933005040464)
,p_javascript_code_onload=>'apex.pwa.initPushSubscriptionPage();'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_patch=>wwv_flow_imp.id(26246240176090040465)
,p_protection_level=>'C'
,p_help_text=>'This page contains the settings for controlling push notification subscription for the current user.'
,p_page_component_map=>'17'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246241817925040470)
,p_plug_name=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion'
,p_icon_css_classes=>'fa-bell-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--info:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'BELOW'
,p_plug_source=>'Push notifications have to be enabled for each device you want to receive the notifications on. The first time you enable push notifications, you will have to grant permission to your browser. This setting can be changed at any time.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246241426873040467)
,p_plug_name=>'Push Notifications Not Supported'
,p_static_id=>'push-notifications-not-supported'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion--not-supported u-DisplayNone'
,p_icon_css_classes=>'fa-bell-slash-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_plug_source=>'Push notifications are not currently supported in your browser.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26246241004350040466)
,p_button_sequence=>10
,p_button_name=>'BACK'
,p_static_id=>'back'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Settings'
,p_button_redirect_url=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_button_css_classes=>'t-Button--inlineLink'
,p_icon_css_classes=>'fa-chevron-left'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246242316515040471)
,p_name=>'P20010_ENABLE_PUSH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26246241817925040470)
,p_prompt=>'Enable push notifications on this device'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#:margin-top-sm'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(26246242628351040471)
,p_name=>'Change P20010_ENABLE_PUSH'
,p_static_id=>'change-p20010-enable-push'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P20010_ENABLE_PUSH'
,p_condition_element=>'P20010_ENABLE_PUSH'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Y'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(26246243083282040472)
,p_event_id=>wwv_flow_imp.id(26246242628351040471)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Subscribe to push notifications'
,p_static_id=>'subscribe-to-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.subscribePushNotifications();')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(26246243536249040472)
,p_event_id=>wwv_flow_imp.id(26246242628351040471)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unsubscribe from push notifications'
,p_static_id=>'unsubscribe-from-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.unsubscribePushNotifications();')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222025638Z')
,p_updated_on=>wwv_flow_imp.dz('20261222025638Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(26563616379216572672)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261223034053Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223034412Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/deployment/install/install_installation_script
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '  CREATE TABLE "FOT_VISIT_LOG" '||wwv_flow.LF||
'   (	"LOG_ID" NUMBER GENERATED BY DEFAULT AS IDENTITY MINVALUE 1 MA';
wwv_flow_imp.g_varchar2_table(2) := 'XVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  N';
wwv_flow_imp.g_varchar2_table(3) := 'OSCALE  NOT NULL ENABLE, '||wwv_flow.LF||
'	"JOB_ID" NUMBER NOT NULL ENABLE, '||wwv_flow.LF||
'	"LOGGED_BY" VARCHAR2(255) NOT NULL E';
wwv_flow_imp.g_varchar2_table(4) := 'NABLE, '||wwv_flow.LF||
'	"STATUS" VARCHAR2(20), '||wwv_flow.LF||
'	"LAT" NUMBER, '||wwv_flow.LF||
'	"LON" NUMBER, '||wwv_flow.LF||
'	"NOTES" VARCHAR2(4000), '||wwv_flow.LF||
'	"PH';
wwv_flow_imp.g_varchar2_table(5) := 'OTO" BLOB, '||wwv_flow.LF||
'	"PHOTO_MIME" VARCHAR2(100), '||wwv_flow.LF||
'	"LOGGED_ON" TIMESTAMP (6) DEFAULT SYSTIMESTAMP, '||wwv_flow.LF||
'	 PRI';
wwv_flow_imp.g_varchar2_table(6) := 'MARY KEY ("LOG_ID")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE TABLE "FOT_JOB" '||wwv_flow.LF||
'   (	"JOB_ID" NUMBE';
wwv_flow_imp.g_varchar2_table(7) := 'R GENERATED BY DEFAULT AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 S';
wwv_flow_imp.g_varchar2_table(8) := 'TART WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  NOT NULL ENABLE, '||wwv_flow.LF||
'	"JOB_REF" VARCHAR2(30) N';
wwv_flow_imp.g_varchar2_table(9) := 'OT NULL ENABLE, '||wwv_flow.LF||
'	"CUSTOMER" VARCHAR2(100), '||wwv_flow.LF||
'	"ADDRESS" VARCHAR2(400), '||wwv_flow.LF||
'	"ASSIGNED_TO" VARCHAR2(2';
wwv_flow_imp.g_varchar2_table(10) := '55), '||wwv_flow.LF||
'	"STATUS" VARCHAR2(20) DEFAULT ''ASSIGNED'', '||wwv_flow.LF||
'	"DUE_DATE" DATE, '||wwv_flow.LF||
'	 CHECK (status IN (''ASSIGNE';
wwv_flow_imp.g_varchar2_table(11) := 'D'',''EN_ROUTE'',''ON_SITE'',''DONE'',''FAILED'')) ENABLE, '||wwv_flow.LF||
'	 PRIMARY KEY ("JOB_ID")'||wwv_flow.LF||
'  USING INDEX  ENABLE,';
wwv_flow_imp.g_varchar2_table(12) := ' '||wwv_flow.LF||
'	 UNIQUE ("JOB_REF")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  ALTER TABLE "FOT_VISIT_LOG" ADD FOREIGN ';
wwv_flow_imp.g_varchar2_table(13) := 'KEY ("JOB_ID")'||wwv_flow.LF||
'	  REFERENCES "FOT_JOB" ("JOB_ID") ENABLE; ';
wwv_flow_imp_shared.create_install_script(
 p_id=>wwv_flow_imp.id(26564006298295965879)
,p_install_id=>wwv_flow_imp.id(26563616379216572672)
,p_name=>'Installation_Script'
,p_sequence=>10
,p_script_type=>'INSTALL'
,p_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261223034412Z')
,p_updated_on=>wwv_flow_imp.dz('20261223034412Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(26564006394801965880)
,p_script_id=>wwv_flow_imp.id(26564006298295965879)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'FOT_JOB'
,p_created_on=>wwv_flow_imp.dz('20261223034412Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223034412Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(26564006567105965882)
,p_script_id=>wwv_flow_imp.id(26564006298295965879)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'FOT_VISIT_LOG'
,p_created_on=>wwv_flow_imp.dz('20261223034412Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223034412Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
