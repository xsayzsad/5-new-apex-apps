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
,p_default_application_id=>51874
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
end;
/
 
prompt APPLICATION 51874 - Earthquake data
--
-- Application Export:
--   Application:     51874
--   Name:            Earthquake data
--   Date and Time:   07:18 Thursday December 24, 2026
--   Exported By:     JSAYURUSADEEPA@GMAIL.COM
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                      6
--       Items:                    3
--       Processes:                4
--       Regions:                  8
--       Buttons:                  1
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:              4
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   1
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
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
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Earthquake data')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'SCENARIO-3')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'8B71911C4D841CF262CD8111250467113C28057C43960ECA866400F0693D9D85'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(26047628933287036272)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Scenario 3'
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
,p_substitution_value_01=>'Earthquake data'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261224071319Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461396083129
,p_version_scn=>'15874545192516'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_ai_remote_server_id=>26044245329306941911
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(26047629830137036273)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(26047630665029036278)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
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
prompt --workspace/remote_servers/earthquake_usgs_gov
begin
wwv_imp_workspace.create_remote_server(
 p_id=>26050499229723058907
,p_name=>'earthquake-usgs-gov'
,p_static_id=>'earthquake-usgs-gov'
,p_base_url=>nvl(wwv_flow_application_install.get_remote_server_base_url('earthquake-usgs-gov'),'https://earthquake.usgs.gov/')
,p_https_host=>nvl(wwv_flow_application_install.get_remote_server_https_host('earthquake-usgs-gov'),'')
,p_server_type=>'WEB_SERVICE'
,p_ords_timezone=>nvl(wwv_flow_application_install.get_remote_server_ords_tz('earthquake-usgs-gov'),'')
,p_prompt_on_install=>false
,p_created_on=>wwv_flow_imp.dz('20261221083515Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083515Z')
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
 p_id=>wwv_flow_imp.id(26047624532781036264)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047624858339036265)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047625163406036266)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047625472315036266)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047625754115036267)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047626041598036267)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047626332236036268)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047626623835036268)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047626995840036269)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047627269029036269)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047627537813036269)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047627849323036270)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047628170590036270)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(26047628461490036271)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/web_sources/usgs_earthquakes
begin
wwv_flow_imp_shared.create_web_source_module(
 p_id=>wwv_flow_imp.id(26057815906566182672)
,p_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_remote_server_id=>26050499229723058907
,p_url_path_prefix=>'earthquakes/feed/v1.0/summary/all_day.geojson'
,p_sync_table_owner=>'WKSP_PL'
,p_sync_table_name=>'GEO_QUAKE_CACHE'
,p_sync_type=>'APPEND'
,p_sync_max_http_requests=>1000
,p_version_scn=>'SH256:W_r_X7Vei91a4Z065IMUnmKSMaB5kS8zRdIE-L4TgwY'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145011Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile(
 p_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'USGS Earthquakes'
,p_format=>'JSON'
,p_has_header_row=>false
,p_row_selector=>'features'
,p_use_raw_json_selectors=>false
,p_is_single_row=>false
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261223144807Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057807819278182663)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'GEOMETRY'
,p_static_id=>'geometry'
,p_sequence=>3
,p_column_type=>'DATA'
,p_data_type=>'DOCUMENT_FRAGMENT'
,p_selector=>'geometry'
,p_remote_data_type=>'object'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057807237715182661)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'ID'
,p_static_id=>'id'
,p_sequence=>1
,p_is_primary_key=>true
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'id'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261223144508Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26720513233237949368)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'LAT'
,p_static_id=>'lat'
,p_sequence=>49
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'geometry.coordinates[1]'
,p_created_on=>wwv_flow_imp.dz('20261223144807Z')
,p_updated_on=>wwv_flow_imp.dz('20261223144807Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26718790815773572024)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'LON'
,p_static_id=>'lon'
,p_sequence=>39
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'geometry.coordinates[0]'
,p_created_on=>wwv_flow_imp.dz('20261223144727Z')
,p_updated_on=>wwv_flow_imp.dz('20261223144727Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057812931254182668)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_ALERT'
,p_static_id=>'properties-alert'
,p_sequence=>20
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.alert'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057808450563182663)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_CDI'
,p_static_id=>'properties-cdi'
,p_sequence=>5
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.cdi'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057811448924182667)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_CODE'
,p_static_id=>'properties-code'
,p_sequence=>15
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.code'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057814194482182669)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_DETAIL'
,p_static_id=>'properties-detail'
,p_sequence=>24
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.detail'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057811742611182667)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_DMIN'
,p_static_id=>'properties-dmin'
,p_sequence=>16
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.dmin'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057812023306182667)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_FELT'
,p_static_id=>'properties-felt'
,p_sequence=>17
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.felt'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057808781889182664)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_GAP'
,p_static_id=>'properties-gap'
,p_sequence=>6
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.gap'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057809028846182664)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_IDS'
,p_static_id=>'properties-ids'
,p_sequence=>7
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.ids'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057809306745182664)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'MAG'
,p_static_id=>'properties-mag'
,p_sequence=>8
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.mag'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221094621Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057814754319182670)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_MAGTYPE'
,p_static_id=>'properties-magtype'
,p_sequence=>26
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.magType'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057809662746182665)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_MMI'
,p_static_id=>'properties-mmi'
,p_sequence=>9
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.mmi'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057809951790182665)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_NET'
,p_static_id=>'properties-net'
,p_sequence=>10
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.net'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057810221301182665)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_NST'
,p_static_id=>'properties-nst'
,p_sequence=>11
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.nst'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057813212854182668)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PLACE'
,p_static_id=>'properties-place'
,p_sequence=>21
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.place'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221094621Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057810555179182666)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_RMS'
,p_static_id=>'properties-rms'
,p_sequence=>12
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.rms'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057810805635182666)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_SIG'
,p_static_id=>'properties-sig'
,p_sequence=>13
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.sig'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057815097166182670)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_SOURCES'
,p_static_id=>'properties-sources'
,p_sequence=>27
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.sources'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057814422572182670)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_STATUS'
,p_static_id=>'properties-status'
,p_sequence=>25
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.status'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057812328048182667)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'TIME'
,p_static_id=>'properties-time'
,p_sequence=>18
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.time'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221094621Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057813528968182669)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'TITLE'
,p_static_id=>'properties-title'
,p_sequence=>22
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.title'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221094621Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057815342744182670)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_TSUNAMI'
,p_static_id=>'properties-tsunami'
,p_sequence=>28
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.tsunami'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057812644879182668)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_TYPE'
,p_static_id=>'properties-type'
,p_sequence=>19
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.type'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057813835976182669)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_TYPES'
,p_static_id=>'properties-types'
,p_sequence=>23
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.types'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057808182466182663)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_TZ'
,p_static_id=>'properties-tz'
,p_sequence=>4
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.tz'
,p_remote_data_type=>'null'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057815644964182671)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_UPDATED'
,p_static_id=>'properties-updated'
,p_sequence=>29
,p_column_type=>'DATA'
,p_data_type=>'NUMBER'
,p_selector=>'properties.updated'
,p_remote_data_type=>'number'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057811183334182666)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'PROPERTIES_URL'
,p_static_id=>'properties-url'
,p_sequence=>14
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'properties.url'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_data_profile_col(
 p_id=>wwv_flow_imp.id(26057807514008182662)
,p_data_profile_id=>wwv_flow_imp.id(26057807069878182660)
,p_name=>'TYPE'
,p_static_id=>'type'
,p_sequence=>2
,p_column_type=>'DATA'
,p_data_type=>'VARCHAR2'
,p_max_length=>4000
,p_selector=>'type'
,p_remote_data_type=>'string'
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(26057816139256182673)
,p_web_src_module_id=>wwv_flow_imp.id(26057815906566182672)
,p_static_id=>'get'
,p_operation=>'GET'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
,p_created_on=>wwv_flow_imp.dz('20261221085553Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085553Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26047630665029036278)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26047643648579036331)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26047644273874036332)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26047643648579036331)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26047644782623036333)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(26047643648579036331)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26047629830137036273)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:UTnn7zDpVIAiNl_fw7h9SuBx4EHm-Tp4QMXfokHNWPg'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261223150931Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26047641049083036325)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26733674956532077828)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Quake List'
,p_static_id=>'quake-list'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261223150931Z')
,p_updated_on=>wwv_flow_imp.dz('20261223150931Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26059620097616562211)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
,p_created_on=>wwv_flow_imp.dz('20261221085655Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085655Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26058151783671208177)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes-2'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-map-marker'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'6'
,p_created_on=>wwv_flow_imp.dz('20261221090008Z')
,p_updated_on=>wwv_flow_imp.dz('20261221090008Z')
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
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D69701CC7757E3D8B3DB03816F70294788214404AB15C212D90E0A572F9FA11D1614038E2119189135529954376EC7255F22347C571C58A';
wwv_flow_imp.g_varchar2_table(2) := '2CDBE5A8149592483200920248C552922AC58C44D1162996245B204091B24993E00162715138F7DEF67BBD0B1A80B0C0EECCEC31333D356FB667BAFBF5EBEF7D7CDD333D182A2037898006042481348027AB02480249166842401248137CB2B22490E480';
wwv_flow_imp.g_varchar2_table(3) := '2604248134C1272B4B02490E684240358134B52A2B9B06014920D3B832371D9104CA0DEEA6695512C834AECC4D4724817283BB695A9504328D2B73D31149A0DCE06E9A56B34FA014A01BFAA35D2583875A6B7D077FBFDE7760F7FDBE037B9A7D075A3F3B';
wwv_flow_imp.g_varchar2_table(4) := 'B0B7E5212B08F5D527FA8C7D470C080BC22405E8B25E24A704E2006C786F4BE3E0FE9683BE032D4F0FECDFF3AE6FFF9E502CE818E7617E0B22D14BC06DEF0387B780F3FF630A7B855940A8AFF13E63DF1103C28230216C1218FDEB206246D8118690C32D';
wwv_flow_imp.g_varchar2_table(5) := 'AB04BAD5DA5A3D70A075D7E0BE3DDFF4ED6FFDF1E0FE3DB7A30ABBC0813D0F9C3DC6003622167614B92F8C803D81D19F1266841D6118C7B2E51F293A5F6F6DAD58B86A66AE668D401C80313B6F669C7F8333F86B00FE1900F0A0C85D1B028821FF0C07F6';
wwv_flow_imp.g_varchar2_table(6) := '374C51BE6177F0660E803C83AC6C1927107FF451FBC0FE963F19DCD7729131F82F006846917B4610E05B9139AF6254BA30B0AFF5CB847D469A99A534A3041A7EA4F52EDFD4E81906EC5960EC9E59EDCA64661168608C3FE79B1C3D4DD3864C36953102DD';
wwv_flow_imp.g_varchar2_table(7) := 'DADFBA211AE567597C5E93C93E48DD4910C088BF4971C6CEDCDADB726F92229A2F678440837B5BB729C04FA37577A1E8B44B35AA10E0AC5E51D85B437B5B77AAAABF4425DD094491872BFC356C17277778947B3E20E08929FC7F331189742550FFA30FB9';
wwv_flow_imp.g_varchar2_table(8) := '31F27422626E14B9E717026E8C4447C9477A9AA52B816C53CEA7D1B80D2872CF4F04EE4DF84837EB7423D0E0BED64368D54114B9E737020713BED2C54A5D08844F3F0B39E3DFD1C522A924E308A0AF9ED46B28D385400E478C224F79C67B2E1BD00B810A';
wwv_flow_imp.g_varchar2_table(9) := 'DB94E3113D94692650FCB1397B5C0F6332A443AA5D000106F01771DF2D9099C625CD041A3AD0FA796CAF0145EE064280035B9FF09D26AB3513887390D1078CB9E9E13B4D04BA72E8900B57D53F6B4CF8A4D5E43BBA01D282842602B922939BB1714D3AB0';
wwv_flow_imp.g_varchar2_table(10) := 'BEDC73878052E0E44D5A9AD7E47C1B6744202DEDCBBA394640AB0F351188039704CA3101B436AFD587AA09C401F04E10B68189378B744D5310504DA0A143AD5E04B81245EEC646C03BFEC86ED57E544D205B30A6BA5163E36D3EEBC361A5566DAF541328';
wwv_flow_imp.g_varchar2_table(11) := 'A470F9CA865AD4F3AC9E165FAA2610C46C9240794604D5E668F0A56A02D96C50A8DA605931AF10B02BBC40AD41AA09C4637208530B7ABED58B31A6FA8F395513485164044A4A048365680906AA09C463EA596B147C07FC7E20318ABD6AEDD4120CD41388';
wwv_flow_imp.g_varchar2_table(12) := 'C5226A0D3642BD6B9353E0F3078450DA0836E7C246D504CA85B1D96AF3EAE424DC0E85A0D2EB1542E93E2454B6DA37523B9240F3BCF5AB8949180B85C15351016B9AB608F15456C24748A82B9837AFB8E54F25816651E0FAD4144C84C3505CEA81755BB7';
wwv_flow_imp.g_varchar2_table(13) := '83526013B2AE791B94783C308E7954665615CB2715CB23900060281080D160088A4A4AA171C70EB0D97FF36884D2F76CDB018545C5A2CC702098A8257F248190033464F54FFBC155E886C6EDDBC1E670E0D5B97B81D301F7EEDC89650AE1E6F4B4885473';
wwv_flow_imp.g_varchar2_table(14) := '4BE871663C1D962750847310C31263D0B8751B14B85C49BD68C3BC862DCDC09802D726A781EA262D6C910CCB13886ED1A348A2558DEBC1595AB2A4DB5D6565B0BCA101C913831B3867028B6F9626D068302886229A34D73434A64C855A245B7169A9B85B';
wwv_flow_imp.g_varchar2_table(15) := 'A3BBB3942B9AB0A0650944C30FCD7B1863B0F68126600ABD60999A87A96CFDA79A0018839B537EA0080616DD2C4B201F4E9AC9F12B366C4869E89ACF0F97A71468D88BF098785A3D3FDF2AE7962450201A85611CBE1C4E17145756C1D4F0882A29AAAA02';
wwv_flow_imp.g_varchar2_table(16) := 'BBC301F408201C8B59853373FA694902DDC2E84328848201387FEA4DE83D7552959CFFC92908E3136AD235A393D239909C356939020531FAD013E5CA55ABE1B7F6FF812E42BA68BDCC8A51C872049A798ABCFA8BBBC1DBF2255D64F5AEDF151160048745';
wwv_flow_imp.g_varchar2_table(17) := '91B0D0C152048AE1F39E511C7294023B789A9A7573B3677333AE99D9C532876E4A0DA24831889DBA9849CF6C88442BE969B2CBA98B4E52C2F009F5F2A626A0218C9645E89A55C452049A71AE77C7838BFA37466F22761D855FFECB3F0BF175BD04746DB1';
wwv_flow_imp.g_varchar2_table(18) := '4AB5DB778AECF17048FC5AE560190251E4990847C0595C0CC51B3725F56FE85A1F9CFDF3C7A0B7A30DFA4EFF54484FC70FC5B5D0F5EB49EB953CB0191CEE22180F459296316386650844E4E1C061E522D1874763D0FB9D27C03F3E0E1B76ED86CD5FFD1A';
wwv_flow_imp.g_varchar2_table(19) := '6C7EFCAB224DD7CE3FF5045099644458B97D8758239B8E188744C9FA92EA75CB10682A121698D424861A7132EFE0BFD00BA31881D6346F81B2B56B4101068A6213E9D5786DE4EA15087C7811926D35DB7688AC498C742261818362813E8A2EFA2351F1EB';
wwv_flow_imp.g_varchar2_table(20) := '5A64D174BAAF4F947157558BDFD987F2DF8E0F7B7E24D8ECEBB3D3AE75F1FF90889E74CFBE6EE6B4650814C0E1A9B0B46C515F3A3CF1FC6820F0B172D3BFF8505C2BC035309158E0C07059C359540492400B8063E44B747B4D8B9EEE8AC53F65EDBE27FE';
wwv_flow_imp.g_varchar2_table(21) := 'B1D95B1F7C80B3257EA7CB3477F29D3F8F031A83A27B167FEDC35D5E81048A61FD3BD54D9DB04404220291175D1595F493540A6A6AE0BE87F7C128CE75BAFFF3DFE1E689D7E0060AA547FAAEC27DB8F461AB5C5C4721E613E12216595CB50481E8B50DC0';
wwv_flow_imp.g_varchar2_table(22) := 'ADB0A2028F8BEFB57B1E86FB0F7D19021393D077EE1C5C430962FAFE3FFC63F0EEDEB37865CC756104C21F88C47E13C1E8DCAC62290239CACA96F6A3C2A01AD7B63EFDD271D8F1D40F60E7F79F8607DB8E42F5435F04C0BCA51438CBE2C3240D994B9535';
wwv_flow_imp.g_varchar2_table(23) := '747EC2784B10881E22527F9D4B0C615466B63856AE04FBDDCB813952FF78853311E566A2DE6C7D664C5B8240771C978D7949224AE1BAED9D66CD9CB0048114C6840F83B76F8BDF4C1E82A3A3427DA2499136F3C162048A3B37930E9D2190CD220CB20481';
wwv_flow_imp.g_varchar2_table(24) := '0A12CEF4DFCE3C810289360A9825A0054BF47228F1B7EC81C4F092C908E41F1911EA8716789A2D324C76303D81E8BB3EF42219F96D7A24BD0834DDDB037E14AA9BAA4C8D0C8BA2F48E34FDD5AB3831F1217D0219080CFA501491C77BD7DD5055B70C0293';
wwv_flow_imp.g_varchar2_table(25) := 'E3104D448854BA71EEFB4FC1B91F7C3795A2A24C646808427E3F542D5B06D4269188082C324D7A302581E819307D0C6A2C1486CABA65B0F2530F40455D9D70E1444FB7F84DE5C0F15E3C96C6ADFFC4B9F7855A6A8BDAACC4B689C05727274DBB36664A02';
wwv_flow_imp.g_varchar2_table(26) := 'F5A1C3C6C3489EDA5A58DBB41998C2A0C41BFF9AFF4877DCC9C2D33A1F86DFFF99D05852BB4CB4496D5778BDE26FE8C9269169B283E90834E80F08879557558BCFD30192877C5650E882628F07FADF7B0732120E3052F5BFF72E94E2524681D3414D02B5';
wwv_flow_imp.g_varchar2_table(27) := '5DDFB4053C9555C226B22D9E619EA3A90844EFE10C20815C6E37D46F6906C536B77B15B57510C4E814BC7259770F062E5F8230DE79952786CA9906E83379EB9AB782D35508645B301A9DC932C5EF5C840DDC259AF7F44D4E6170E1B076D303409FA59BDF';
wwv_flow_imp.g_varchar2_table(28) := '1D4FC2B9631918C666747A70D89CDF2ED952BF71A3B02D6EE3FC12C63D370D81A6C211A008E429AF80A2AA85DFD929C43CBBDD0ED75E3F01A0E3EB163C1A83AB275E03D25D585EBE201B4A702E4443A81F23D0B4895EBACF228116C455B78BA1587C6828';
wwv_flow_imp.g_varchar2_table(29) := 'A9AE4AAA933180BAD56BE0A39B3760FCCC5B49CBA59B31FED62998181C84BAFA758B56F554D788FC10124E244C70300D818209A794E0E47931BFD4343480ADA0007E71A45D9F288491ECC38E36117D6AD62D4EA092AA38B98309B22F66A751F24C43A099';
wwv_flow_imp.g_varchar2_table(30) := 'F76F1C38595D0C7C1B0E612B1A1A45149A387B66B1A229E58D9FF9298C0FFAE0EEC6F5609BF569E0852A3BDD45E272144927122638988640E9F8A2AA7E2D381C4EB8D4790470669B4ED5B96591081F1EEE107758556BEAE7E62D724613FE45B20D956549';
wwv_flow_imp.g_varchar2_table(31) := '02D1ADF5F2F5EB81FE5070F29DB3AA1D46116CACFF06ACD8B0FE638F0C542B3558454B12887C5489936997CB05BDCFFD1BC4F0D9105D4B47625353D0F3DC3350E87643F98A55E954355559C554BD49A3331C27B2CE42374C0E0FC1C527BF9DDE508643D7';
wwv_flow_imp.g_varchar2_table(32) := 'C527BE05D3B76F83034948BAD2681AF066309DE2795DD60804D21DC048300817DF3C0963B74781DE1CECEFFE39F88E77A6DCCE40D751E83FD72DEA8E8D8E0A5DA4336505262A683902052726E083375E8789B131A8C035ABC6320F381405E8132EFE0B1F';
wwv_flow_imp.g_varchar2_table(33) := '2CE95A7A47A8F76887A843754907E9229D617C12BEA4022C2027D108821177FA9C6FEFC937C03F3D0DB58585B0BCA808E875D795C5787BCD39BCF7AD6FCE7D5F08AFCDBE4B8BE0C3C2F7BEFD4F38DC7158555C2CEA920ED2453A7BDEF87F31AC2D858D1C';
wwv_flow_imp.g_varchar2_table(34) := 'C29642280FF3C7FAFBE1FC4FDE8448380C44182FAECECF98E9C6078B4482C0E438BCFD577F0937DB5E00DFB19720EC9F86F0F49448D3B5B7BFFE15B1185B87E42B2CB0CD5407D2453AC3A8BB9786466CEB4EA6C9139618C2067F79092EBE7D06A8B36B4B';
wwv_flow_imp.g_varchar2_table(35) := '4BA0CCE1F8985B890424FEF131B870BC0B7ADA7F28DE2EA4370C294DD70213E3822C35B3C837A38874926E05A316B5358CABF33379F37FE510361F913C3EBFD9DD0D577ABAC59C651D92A708A34D3273290ADD575E064484FA92121CA2142194A6BA9447';
wwv_flow_imp.g_varchar2_table(36) := '6520C946BAA99C1DE75497B15D9A682F54540E610BA19267D7A2A1105C3E7D1A6E602470DB6CB0CE530A4EFC5DCA4CBA2B232214E3B2042DBE9250DA8DC4A3BCA5EA531B44226AF3FAA54B70F9CC198886C24B55336CBE6258CB9318DEFDFA09387BFC18';
wwv_flow_imp.g_varchar2_table(37) := 'BCFBDFAFC2F0C02D71A7558F918726CB49AAE87E992210B5598E43E5F0AD7EB4E5156113D9A67B633956681A0289A88151A218A514174CAB9C4EA0A187EE92140A232A80F6A01E12155581DA5C8177776B4A8A816C29415D641B49114637353AF3B18E7A';
wwv_flow_imp.g_varchar2_table(38) := '0271369D4F1D2AC7673AF4AF9E64353AEDAE2237D0D0A3C546D241A245071187741091C836129A706BD1A977DD580CFC6A75AA261053F28B406A0190F500B4F8523581A251F5AC05B9E515025A7CA99A40A044F36A08CB2B8F18CD180DBE544D20474C0E';
wwv_flow_imp.g_varchar2_table(39) := '6146E349327BB5F8523581228CAB9E7825EB48DE5CB798215A7CA99A40CC619343984988A6C597AA0974CD513E82F80550E46E6C0402095FAAEA856A026D7AF6D93067A0FE856255E6CA4A7A23403E245FAAD5AB9A40D4202E0A9EA45F29C64540AB0F35';
wwv_flow_imp.g_varchar2_table(40) := '112806200904C6DEB4FA5013810205C56F237C721E842018740F247CA8DA7C4D045AFDFCF3010EFC47AA5B375D456375887C473ED462B52602C51BE6A97F44305E411EF30601EDBED34CA0DAF6E3348CC9BBB1BC2145CA869C4DF82EE50A0B15D44C2052';
wwv_flow_imp.g_varchar2_table(41) := 'CA39C82804C6DAF4F2992E04F2F60F77217C3750E46E0C046E267CA6D95A5D08C44E9E8C20A3FF4CB33552415610E031FE18F94C8FC67421101952DBD1F523C6F9F7282D257F11201FD51E3EF6AA5E16EA462032A8BAB8F2EB0CD83B94969216025929CC';
wwv_flow_imp.g_varchar2_table(42) := 'F0C12FF948CFC6742510C3F5B168D4F62534F02314B9E717023E1EB33F4C3ED2D32C5D094481D54CEB000002124944415486D51D39729545F9A701F8553A97921708F4018B7EDE7BF8B04F6F6B742710195873E4D8CFC3B6D826007602E4965B0438BC1E';
wwv_flow_imp.g_varchar2_table(43) := 'B645377ADB5EEECE8421192110197AF78B2F8FD484E00B987E0645EEB941E0C99A30FB1CF92253CD678C406430EBEC8C7ADBBB1EC3E10C0542744D4A5610F073600F23F65F231F64B2C58C1268C6706FFBB1676C36B60680FD2D2EE05D07B9650A811BC0';
wwv_flow_imp.g_varchar2_table(44) := 'E1EF10EB75B5ED9D4733D5C86CBD5921103558F562E74D6F7BE73F7843CA6A00F67B28AF01862614B96B4000AB461963AF2A8CFD4E4D88ADF27674FD3D618DD7B3B2678D4033BDA1908A447A19E50BF6102B673CB69333F638E6BF80D283124191FBC208';
wwv_flow_imp.g_varchar2_table(45) := '10363D18655EE4005F5162EC41C5192AAF69EBDC55DDD6F93F842D6479CB3A8166F7AFA2B373ACA6E3F8A9DAB6CEEF79DBBB0EA17C02C58EA094323BAB8302DB5ABCFDFC2430D80A8C7D0E1FC1EFB282505F41F439FA49C280B0204C081B944F783BBA0E';
wwv_flow_imp.g_varchar2_table(46) := 'D6B6777DB7FA70E79BD5FFF1CAC46C4CB39DCE298192759640A979BE73C0FBC2D1CB5EBCFDF4B6759DF6B675FE981EC15B41A8AFF13EBFDC4D181016844932BC72793D2F09944B4064DBE9212009941E5EB2F43C042481E601224FD3434012283DBCCC53';
wwv_flow_imp.g_varchar2_table(47) := '5AA79E4802E904A455D5480259D5F33AF55B12482720ADAA4612C8AA9ED7A9DF92403A01695535924056F5BC4EFD9604D20948EBA899DB5349A0B978C8B3341190044A1330597C2E02BF060000FFFFF56F343200000006494441540300884802995BE360';
wwv_flow_imp.g_varchar2_table(48) := 'A00000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26047631906220036282)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D7B6C1CC779FFEE45DEF178C7A75E7C53122989B6142992EDD8F50BA8DB3A0802B46E8B1668DC262950B445810269D1FC11B481DB06289A';
wwv_flow_imp.g_varchar2_table(2) := 'B4EE0368D3DA8E1D176E12205692BA8E1B47B6E2D8B12D47B6F5B0645926F5A6244B24458A47F248DE919DDFDEEDDCF078CBDBBDDBBBDBBBFD24CEEE37DF7C33F3CD6FE6B73B3BBBB7EBFDE8777E63990363E0D631E025FEC708B8180126808B3B9F9B4E';
wwv_flow_imp.g_varchar2_table(3) := 'C404E051E06A049800AEEE7E6EBC8B09C09DCF08F01488C780CB11E03380CB0780DB9BCF0470FB087079FB99002E1F006E6F3E13C08D2380DB2C1160024828587023024C0037F63AB75922C0049050B0E0460498006EEC756EB344800920A160C10D0864';
wwv_flow_imp.g_varchar2_table(4) := 'B79109908D08C75D850013C055DDCD8DCD468009908D08C75D850013C055DDCD8DCD468009908D08C75D85808B08E0AA7EE5C69A44800960122836AB4D049800B5D9AFDC2A930830014C02C566B5890013A036FB955B651201268049A0AADA8C9D374480';
wwv_flow_imp.g_varchar2_table(5) := '0960080D27B8010126801B7A99DB68880013C0101A4E7003024C0037F432B7D11001268021349C500B08E46B0313201F429C5ED30830016ABA7BB971F9106002E44388D36B1A0126404D772F372E1F024C807C08717A4D2350C304A8E97EE3C6D9840013';
wwv_flow_imp.g_varchar2_table(6) := 'C02620B998EA448009509DFDC65EDB840013C02620B998EA448009509DFDC65EDB840013C026201D550C3B631A01268069A8D8B016116002D462AF729B4C23C004300D151BD622024C805AEC556E9369049800A6A162C36A40C0AA8F4C00AB88D964BFB8';
wwv_flow_imp.g_varchar2_table(7) := 'B4442337A7B500D9A662B9188B0830012C026687F98218FC1F8AC11F4B24080132747694CD6558438009600DAFA2ADE79349FA706A9AD4A33E64E8905674055C802504980096E02ACE78561CF171B44F2C2F690585C2614240043AA4CD25928872281302';
wwv_flow_imp.g_varchar2_table(8) := '4C8032013D2306FFC8748C92CBCB5A8DA186300DDD7BBF16204389B491E969025110E7507A046A8800A507ABD01A628B091A1673FE257DF0871B69E8BEFBC91F0A6A017248E8507E8A0431026110E7505A049800A5C59770717B2E1693B58423511ABA3F';
wwv_flow_imp.g_varchar2_table(9) := '35F8752588009D4E0210E5AC385B20AF6EC3FBD220C004280DAE5AA9DAD15C1CF9B18722180AD1F67BEF257F7D3DA22B82BFBE9E86EEBD8FEA83214D8F3C2001F69A8237254180095012588930D33FA71CC5FD81000DDD735FCEC1AFBB8033C18EBBEFA6';
wwv_flow_imp.g_varchar2_table(10) := '80DFAFA9E262C508656811DE9404012640496025BA3433A3ADF1A378AFC74B3BEE1203BB318CE89AA13E1AA5ED77DF43C80343DC27B83C3B0B9143091060029400D4B1F83C4DCC2FC89207EFB8831ADA5A653C9FD0D0DA4ADB441EDDEEBA56DEBC1E5DBD';
wwv_flow_imp.g_varchar2_table(11) := '674DC10830010A862E7746ACE38F2A47ECFE9DBBA8A9A323B7F11ADAA8C8D377CB4E697169668E3025920A166C418009600B8CA942B07A733E36938A886DDBA60E5A3F3020A4C2FE366C1BA4764104E45E165715281BD7168873B0070126803D386AA55C';
wwv_flow_imp.g_varchar2_table(12) := '9D9BA3F9A5D49DDC603048FDFB6ED3F4C56CFA3EBE8FB07A84327006B83A3B0791834D0830016C021237BB3057D78B1BB8E34EF20552AB39BAAE90BDAF2E405B6FBB4366BD168FF39D628946F10213A0780CB5C71B2E88551FBDA8BE1D43962E7AF57C46';
wwv_flow_imp.g_varchar2_table(13) := 'FB707B1BF50C6E93C91762B384E99654B85828B6E94C80621114F9B14C89273A8548B8D3BB61DB7688B6864D43B7907EA718D3AC2B3C15B2055F2640913062D5475DF2DCBC772F8945FC224BCD91DDEBA12D7BF7C984B1F9795E159268142E30010AC74E';
wwv_flow_imp.g_varchar2_table(14) := 'CBA92E796EEAED25ACE16B0925D8602AB4B1A75796CC67010945C10213A060E888A61616E5539BFE40803AC59A7F11C599CADAB97327A12E18DF5CCCD48F3807EB083001AC63A6E5C07A3C963DB588D8F4DFBA937C7575422AED9FBFBE9EFA6EB9555672';
wwv_flow_imp.g_varchar2_table(15) := '79861F93906014205431010A68AD8D5926B2E6E01FBEFB0E1DDAFF6C59C2F09177654B6693499A5CC83C7621135830850013C0144C2B8DB004797536BE5259C1185F0B140E3E13A000EC6E88232E7EC35B40D69264C10F67F82C5018B44C800270BB3E97';
wwv_flow_imp.g_varchar2_table(16) := '7932F3F63FFB223DB0FFB98A84DBBFF017D27B3C812A232C98468009601AAA94E1B45879C18D28C4829128453E7117C48A84C89DBF40A1689356377E438C7B125A8437A611600298862A65A81E69B77EEAD3E4F15500C2942B5ADD9B1FFC643A463436EF';
wwv_flow_imp.g_varchar2_table(17) := '9CEB12E994C385CAF59EC381C9E51EE6DA587B479AC7E3A175BF92197CD05522ACFFA507C9E3F16855DF985FA444FACD139A823779116002E4852863A01EFD7BEFBE877C4DA9E947C6A2FC92AFAD8D7AEE4C4DC3F09B818978E6FAA4FCDE545F8D4C000B';
wwv_flow_imp.g_varchar2_table(18) := '7DA6AEB4743EF8290B394B6BAAFA322556A84A5B5B6D95CE0430D99FB8C0D49FF86C686DA7D08E219339579A25272668F4E927E9E4DF7C997EF6D987B50079F4E9A708692BADCDC51AC45DE850B45933C68DB1044F83342CCC6C980066501236FADC5F88';
wwv_flow_imp.g_varchar2_table(19) := 'D475FBEDD8590EB1B70FD3EB7FFAC7F4FEF7F7D36571E778EEE62421407EFFFBCF6A69B0B15CB0C8D0A9F874B386CF02A2A9B6FE31014CC2A912A075CF5E93B93266633F7C8EDEFCCA2334AFFC7026939A9290069BF1179E4F292C6CDB149F545F2D14E1';
wwv_flow_imp.g_varchar2_table(20) := '4A532680896EC794427F61ADD7EBA3F0C7769BC8953159B878818E3DF90DA968DFBC85F6FCD66FD39D5FF8732D406E133ADDE0D8934FD0E2E5CB7AD4D43EBC7B0F89E520C2BFE9C504E1613DC81CD6468009B0363E5AEAF4C2A2B6C766E3AE5DE4B1F0D4';
wwv_flow_imp.g_varchar2_table(21) := 'E7727289DEFB87BFA7A56402D9A94B9067F0571FA250673779D2FF216F13BACE5D296225138B74E2D1AFD2B2C8AB6532B1F18642B431FD94E892B80688891B7626B2B9DE8409606208E02EAB6EB6DEE29B1EE2A74FD1C485F35AF6FA7098BA7FF1014DCE';
wwv_flow_imp.g_varchar2_table(22) := 'B5E979E001820DD2C6468669FECC3044D361C3DECC5B28549F4D17E042432680894E9F4B26A55564D0DAEF7D17AE5F9379DBB70E68C77CA9C812704668DB3220B50BD73279A5720D21B27D874CC52B546484054304AA8800866D2879029640F54AEABA7A';
wwv_flow_imp.g_varchar2_table(23) := '74D1D47E616A4ADA051B2352361282D14699B4307943CA6684BAAE6E69164FA4BE4223152CE44480099013968C128F3F2CA72F291BDBD79127B8FAD5E619EBD552A8A3532AE3B169291B09F19B3199A4E695CA3504AF9862859A5B340B3CB0C717C21A14';
wwv_flow_imp.g_varchar2_table(24) := '6B6E98006BC243A41EFD9B941FA4E7C92693437DFD521E1F1E1654321E9620DAD8F087D23EA8E495CA3C424B6FE647F37389D485779E2CAE4E6602E4E97E752E1DEDB136FD41D17856A73BFD66B7F84C8C2E1C380075CE70E1A517696176464BEB1217DB';
wwv_flow_imp.g_varchar2_table(25) := 'BE96D4D15C5398DC44BA330498B7B08A64B2F89A336302E4E952F5D3A5E16EEB0440F15BFFE08FC85F1F8448A3C78ED007E24EF0DCE845ED6C80A37E7CF4129DFEC17E1A3D7A4CB381EDC01FFE89265BDD34F664AE03D48B77ABE5B8C59E0990A7A77113';
wwv_flow_imp.g_varchar2_table(26) := '4C3709B4B5E9A2A53DCE02BB7EEFF332CFF899117AF73BDFA637FEF16B5A78E73BDFA2B1911199BEEB73BF4FBE56E57B023225BF1068C9F8985CE60BE17C883101F2209414379574135FA841172DEF5B1FFC247DE24B5F96EBFCB90AC03D00D8B4FEF283';
wwv_flow_imp.g_varchar2_table(27) := 'B9924DE97C0D191F55DF4D6576A11113204FA72F2B04F0A63F6097278B6172E3DE7D74D73FFF1BEDF8B55FA78EDD7BA83E12A18696564D1E7AE837B534D818166022C127EE08EB668925E30B6EDDC6ED7BAFDB01C8D77EF528AA1E5DF3E5334AC7D4A6F3';
wwv_flow_imp.g_varchar2_table(28) := 'E1CFD2D05FFD35DDF3CDFFA6BB9EF8A626777CE6770B9EF6A8757995B3141E8950D3585E8D00136035262B342A013CC1E08A342746BCEA1940397B39D15727F8C404C8D30B2A01D4A36B9E6C154BF628D334D5F78A395464C5A5CECE04C883B0873CD262';
wwv_flow_imp.g_varchar2_table(29) := '39FDF923A970A290FE813C5CE3130050583B3001D6C68794F144CB73CEFF3ED7723CE3A337C3DD3CAD746F3213204FDF7B29338A96E2CE7FEFCE924252AFCADE3CED746BB2D7AD0D37DB6E9F328896E69CFF2AF225E51BC5AAEF66DBEB363B26409E1EF7';
wwv_flow_imp.g_varchar2_table(30) := '7BABEB0C905448EA57C89BA799AE4D7630019CD1272A01162D3E9F5F891624262765B57E2F77AF04C34060840C80D1D5EACDD4F8471FE96AC7EEE31F5D95BEF18D300985A1C004308486E8D2CC2CE16DD0BAC9DCD52BBAE8D8FD8CE2E3CDC545AD0D8E75';
wwv_flow_imp.g_varchar2_table(31) := 'D6018E31010C3AE1E2CC0C8DCFAF7CCF66EC8AB5579518145D52B54A0054843680C89039AC468009B01A13EDA8A97EFB573799B6F8AE1E3D5FAE7DF2C60D3AF6A52F6A01722E9B4274B97C040946C5D9AC90F26A3D0F1320AB8771B4C480D1D51B941F9A';
wwv_flow_imp.g_varchar2_table(32) := '4F5FB3EF1AE0C61BAFD1B5F74F6A01B25E9FB62F62131BBB2E73AF577C1F136733268184460A4C00090551F6B467634F2FF5DE763B35B7AF93560BE7CE4AB91821A9DCB052E562CA9C1F1996D99BD7ADA33EE13BDAA02B4102B4518FF39E8809901E0518';
wwv_flow_imp.g_varchar2_table(33) := '18EAB467535F1FF5EEDB47584A8FB6B7A7AD88A64F9E90B2D3849B8A6FD1B6759AEF6803DAA2FB8A36A2AD7ADCED7B268018011810181842D4FE3A376FA19E8F675E80DBA8FC1472E2C471CDC6891BD5B7487BE6A791680B9320778FB99E0098F3AB83BF';
wwv_flow_imp.g_varchar2_table(34) := '7BEB0075EDDEBD02ADB042802B478FAC48734C44DCB0F8E878EA47F538F43764FDA61824E812C4D6FD459BF99AC0E553A0EBF1F88AA5CE9EC16DD4B16B973E46E4DEEBF753A4B9598B2FCCCED242FA5D9F9AC2211BF8B490BEAE686A6E21F89CED5AE7EE';
wwv_flow_imp.g_varchar2_table(35) := 'DD0482EB7A5C1300033DEE847DB97DF096BB42A7D4879B449767338F0E776FDB4E9B6EBDD5D0BD968D9B64DAD43B6F4BD929C2E43B87A52B2D9B364A395B00C1BB0707A51A18A837FB64824B045712008F085C8C659EECDCD8DB4B1DB7DCB26697B72A4B';
wwv_flow_imp.g_varchar2_table(36) := '8A977EFA93356D2B9178FEA51FCB6ADB7AFAA49C4BE8B87527A9AB43170416C024976DADEB5C4980EBF1794AA4DF9913696AA2DEBDFB28DFBFFA6884C291A866362E9642130E7A2E08D39FA9F45D6A4CD5FC0D21CDCFB536581D6A8CA6DA032CD42F60AE';
wwv_flow_imp.g_varchar2_table(37) := '95AFD6D25C4900F5465777FAA312663A76BDF26AC4B1570E9AC952169BF1D75F93F5B45B787B5DD750E6AC87EB0159888B04D711001F8ED0BFF6180C0629B2D178BE9C3D0E5A9469D0D9175F20122B2FD936E58EE32B32E70EBC28AB55A76A5269203475';
wwv_flow_imp.g_varchar2_table(38) := '745030FD1609603297C87C07C1204BCDA91D4480F2603BA57CEEA85D39A29BA93D106EA0A8586181EDCCC4044DBFF506C48A86E943AF137C8113D1D636F28782104D87F6CE2E693BB9B02065B708AE2380FEB13B74706B47A6F3113713366CD922CDCE3E';
wwv_flow_imp.g_varchar2_table(39) := 'F70329574A38FBBD6765D51DCA3ABF54E6119A3B32DF2F50B1C993AD66925D4700F57581B8B0B5DA932D628E5D579FBAC8BCF6FE495A3877CE6A11B6D9C73F3C4DD7D3CFFF602A13EDB24EE860FA42184E255CF81E15D711005F7C416723E4BA5904FD5A';
wwv_flow_imp.g_varchar2_table(40) := 'C1E3F550E760E63B5E97FEE77B6B9997346DF4F9E764F99D626D1FBE498549C1E3F3494B5C07C8884B04D71100EFE32FB66FDBFAFAC9170868C59C15F70416AF667E86A829CBB0591C1DA5B3AFBEA2D514A8ABA3D6DE7E4DB6BAF1FA3243C08D6F92CBB4';
wwv_flow_imp.g_varchar2_table(41) := 'DE2A722EB6F705FCA43F57B3BCB444679E7ABC38340AC87DFAB17F274A4F593AB66E25AFDF5740299C850950E0185837304881BA3A2DF7C5B70ED1DCC9939A5C8ECDECB1A3744504D4151067A2F55B072072280001264001A0218BAF2E407DCA4DB4538F';
wwv_flow_imp.g_varchar2_table(42) := '7F9DCA725F6099E8D49399334EFFAE5DE2E8EF874B1C0A4080095000687A96D6FE7E795F00B7E8D69000000687494441548F474CBE5AFA6784260F1EA089F3A995A7487333B5F4F6E9EEF0BE000498000580A666E9DBB347468F3FF1182D4DE7FF16B0CC';
wwv_flow_imp.g_varchar2_table(43) := '6051484E4ED2F1A7BE2173F5EFC9FC68472A59B0840013C0125CAB8D432D2D84A74991321F9BA6D3FFFA28C4928453FFF435421D287C535F1F855A9A215675A8B4F34C001B7AA0AE3EF3F8C1A5C33FA71B2F1FB0A1D495454CFCE80579E18B94405D3D76';
wwv_flow_imp.g_varchar2_table(44) := '1C8A448009500480CB4BCB74FEF061BA70FA8315A51C7DECEB94B8766D85AE98C8E2952B74F489C75614813A51377C5891C0114B0830012CC195314E2E2CD2E99FBD4A57959F47EAAF234FCCCFD3F1BFFB5B5AB6E1E1B2E5F83C1D136525138B5AE57A1D';
wwv_flow_imp.g_varchar2_table(45) := '88A06EF8005F10E7601D01268075CC28313B47270EBE4C93D7332FA16AABAFA7EDCD4D14F0A620C5AAD0F0BF3C5A40E94A16B1E479FAD1AFD28D8B173425CA461DA84B53880D7C802FF04944F9CF2202A9DEB298C9CDE6B3E313744CCCF1E766621286CE';
wwv_flow_imp.g_varchar2_table(46) := '8606EA0A3710DEC7DFD718268FF88FC4F3AFBF46D7F67F176241E1EA77BF4D177F7E48E645D9A80375A14E3D01BE683EDDB8A1AB786F12810A12C0A4870E329BBC344AEFE1D99FF4D4C6EBF1507FA491DA83990BD206BF9F3A949F241E7BE6699A29E055';
wwv_flow_imp.g_varchar2_table(47) := '2AB1B70FD37BDF7A46B61E65A26C5D813A51377C806E51F874FC2707696A7414510E261160029804EAEAA9F7E983B7DEA4E5F4F337988E0C4423140D04569580C1D924EE146B09C2FE8D47FE92C67FF8BF949C9AD2546B6DB0D63FF6FC73F4E6571E9166';
wwv_flow_imp.g_varchar2_table(48) := '286B5D3028E3BA80BAB7462272DA05DF4E1D7A93AE7E704A37E17D1E0498007900C22ACB99B70ED179E5599F90CF4718FC41B137CADE1D0E535DFA7A0036EF3EFE1F74F0739FA1030F7D5A0BC79FF92FA8B50059D71FFCFCC374E489FFD4F4D8A08C1E51';
wwv_flow_imp.g_varchar2_table(49) := '16E45C21E44FF9029FF4F4F3274E68AB53F05DD7F13E3702DEDC6AD60281A498567CF0EA4FE9FAA54B886A413BEA8A233FCE009AC26083D59AADC2AE414C890C4CF2AAC3222FCAD0A7394619E00BEC22CAD9082B44F03D2956AB8CF2B19EF8E5B8468360';
wwv_flow_imp.g_varchar2_table(50) := '2116A3132FBF4C53E363D204D31075DE2D130C040C4C9C29307F0771103730956AD8C0167930A81197896B0820C966713DB24EB91E81EF5821425BD6C8EAEA243E03E4E8FE99B1717A4F2C73CECDCE68A91EB1AAD32D567930283585C58D4E9C21B14CFA';
wwv_flow_imp.g_varchar2_table(51) := 'B1D616FA98081B941FAF43D6F5B001C990C762359A7987589182AF5A446CB04284B6CC8AD52B11E5BF2C0498005980E037B6DA4ACF62EAC6138EACFD9130B58A75FE2C53C746E1EB66713680EF707251B4E5F82B07696C6404510E0A025E4576AD383F75';
wwv_flow_imp.g_varchar2_table(52) := '93C6C5E038F6A3FFA333478F4A1C70013A28E6F1EADC5A263A5C80CF987EA10DBAAB23478FD0F1175FA4F13367086DD6F56EDEBB9A0087F63F4B08475EFA310D8BC13137939AF26040E00274A0294AF56BACF4C0CEC901AB5468837A213E1B9BA6E123EF';
wwv_flow_imp.g_varchar2_table(53) := '12DA8CB62338B90DA5F6CD7504D0A70546C0E288D92BEEE6E20214775D8DEC8AD57BC575855E862AEB3ABBF66803CE04B87EC9D7F67CE976F9E4A472BC4E72A61CBEB4D6D5ADAAA6411CE5B17AD2D7D8483BC4856A730E9B55998A5444C58D32ACF02040';
wwv_flow_imp.g_varchar2_table(54) := '2EB2B8BCD97151BD4D9CD1B0C7F40844CFCE940B9B6C9B62E34ECBEF3A02748AD51C7DC545DF639A80D513DC712D5707617A82151F04C8E5A817831E67025C2083E87AFBF53DB029871F4EAAC375047012F8EC4BE511600254BE0FD8830A22C004A820F8';
wwv_flow_imp.g_varchar2_table(55) := '5C75E511600254BE0FD8830A2250460254B0955C352360800013C0001856BB030126803BFA995B69800013C0001856BB030126803BFA995B69800013C000185BD55C986311600238B66BD8B17220C0042807CA5C876311600238B66BD8B17220C0042807';
wwv_flow_imp.g_varchar2_table(56) := 'CA5C876311600238B66B6AC331A7B78209E0F41E62FF4A8A0013A0A4F072E14E478009E0F41E62FF4A8A0013A0A4F072E14E478009E0F41E62FF4A8A4009095052BFB97046C016049800B6C0C885542B024C806AED39F6DB16049800B6C0C885542B024C';
wwv_flow_imp.g_varchar2_table(57) := '806AED39F6DB16049800B6C098550847AB06012640D574153B5A0A049800A54095CBAC1A04980055D355EC68291060029402552EB36A106002544D575587A3D5E62513A0DA7A8CFDB515012680AD707261D5860013A0DA7A8CFDB515012680AD707261D5';
wwv_flow_imp.g_varchar2_table(58) := '860013A0DA7A8CFDB515011B0960AB5F5C182350160498006581992B712A024C00A7F60CFB55160498006581992B712A024C00A7F60CFB551604980076C0CC65542D024C80AAED3A76DC0E04980076A0C865542D024C80AAED3A76DC0E04980076A0C865';
wwv_flow_imp.g_varchar2_table(59) := '542D024C80AAED3A67385EED5EFC3F000000FFFF6084F42C00000006494441540300FC7D5439A729292A0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26047632204882036282)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC7D7B741CD599E777BB5BDD7A5B6FC9965FF293870D3686181B0864E69CD999D91C02589A249649C8FC333BCBE64C4E2633CCB0094B48369B';
wwv_flow_imp.g_varchar2_table(2) := 'B361669233994C9693591EB60C44924376920D04020E0E21C4360F631B30C60F616C3D6C4BB6DE5277DFF9BE92EA76496A49DD52F5ADAAAE4FAADBF7D67D7EDFEFABFBABFBA8AE0E00FF31028C806F116002F0ADE959714600800980AF0246C0C7083001';
wwv_flow_imp.g_varchar2_table(3) := 'F8D8F8ACBABF1120ED99000805768C804F116002F0A9E1596D46801060022014D831023E458009C0A78667B5FD8D80A93D13808904FB8C800F116002F0A1D1596546C0448009C044827D46C087083001F8D0E8ACB2BF11B06ACF04604583C38C80CF1060';
wwv_flow_imp.g_varchar2_table(4) := '02F099C1595D46C08A001380150D0E33023E438009C067066775FD8DC064ED99002623C2E78C808F106002F091B15955466032024C009311E17346C047083001F8C8D8ACAABF1148A63D13403254388E11F009024C003E3134ABC9082443800920192A1C';
wwv_flow_imp.g_varchar2_table(5) := 'C708F8040126009F189AD5F43702D369CF04301D321CCF08F8000126804946965FFC9348F73D779474DED35073E10B9F59D27377435DE7F66DABCF35365CD5F1D96DD774EDB8EBBAAEED0D9BD8B91003B40DD9886C453623DB910DC9966453B2ED2473FB';
wwv_flow_imp.g_varchar2_table(6) := 'FED49704D0F1E94FAFECD85E7F5747E3B6AF7734D63F83EE0D741FA1939D170B86464643DD72549E8B8E44DB86E3F28414E25800E4110888B7E23270302EE401762EC4006D4336225B91CDC8766443B225D9946C4B364647B6269B3F635C03742D6CBF6B';
wwv_flow_imp.g_varchar2_table(7) := '851FD9C01704D0B9BD6143C78EFAAF753436FCBAA3B1BE0F42B1E320A015403C00009F42B701DD22747CF80301B235D91C6D8FD7005D0B22F0015D1BED3BEAF7B66FAFFF6AC78E3BAFCD162866D2232B09E0484343B873FBB63FEDD8B1ED07ED8DDBDAA4';
wwv_flow_imp.g_varchar2_table(8) := '906F80848700E4C7118C02747C3002C9102810126E1502BE0132F82612C209BC8EBEDBDE58FF87744D252BE0F5B8AC2280CE1D0DABD058DFAA081BC3F69F83147F29402CF1BA91587EC710A8C3A9C45F098017E89AEADC5EFF3FE91A734C9A0C34EC7902';
wwv_flow_imp.g_varchar2_table(9) := 'E86C6828EC6CDCF6E738C4DF27A57C1F8DF5F788532D3A3E18013B11A89502EEA76BACA3B1FEE5CEED0DF7D0B56767034ED4E56902E8686CB85386E5EF24887F0309373B0120B7E94B046EC169E5A3F1B0DCDBB17DDB7F723302B3C9E6490238B7A3FE36';
wwv_flow_imp.g_varchar2_table(10) := 'ECFCAFE29C7E0F2A78353A3E1801ED08E068731308F12C5D8B744D6A17C086063D450034E4EADC51FF6440C24BD8F96FB4417FAE8211B0010179235D931D8DF53BE91AB5A1426D55788600708EBF1587FB6F49099FD1860E37C408A487C00E1989BF490F';
wwv_flow_imp.g_varchar2_table(11) := '89A557CCB9DC9E2000ECFC9F03E3AE0FBE7C58C3B9CB835B4E1B012956C685FCAD71CDA65DD8DE02A9D4E66A029000A213B75EB0F33F0E0061747C30025E40204CD76C6763FD37DC2EAC6B09801EBC40005B68EBC5ED20B27C8C403204F006F6D58EEDF5';
wwv_flow_imp.g_varchar2_table(12) := '8FD3B59C2CDD0D71AE240079DB6DA1CAB06C4580EE42C70723E05D04047CAE222C9BE99A76A312AE2480CEDA8A27903D3FE946C0582646600E08DC8ED7F4A3732837E722A916741D01E0E2C9B751F8CFA2E38311C82604768C5FDBAED2C95504D0DE58FF';
wwv_flow_imp.g_varchar2_table(13) := '255C3CB9CF5508B1308C805D0848B8CFB8C6EDAACF867A5C43001D8D77DD2400FEC1069DB80A46C0B508E035FE70E7671B5CF3D8BA2B08C058251582B6FA5C218F6BAF1E162C1B1008CA807CD4B8E633A44D3AD5BAA2C35544E44320C5CA7404E7BC8C80';
wwv_flow_imp.g_varchar2_table(14) := '871158655CF32E50C0710268BFFBCE7520E12B2EC082456004F42180D77C7B63C37A7D0D266FC9710210F1E03751B4203A3E18013F211014201D7F52D05102C06D91AD68F14FA1E38311F023029FB27B41305D101D25001CFA7F275D81393F23904D08C4';
wwv_flow_imp.g_varchar2_table(15) := '839246C08EA9E4180174ECD876076A4D2300F4F86004FC898090706BE78E863F764A7BC7084082F892534A73BB8C809B108883FC3BA7E4718400CE6EBF6B19321FBDA2DB29BDB95D46C03508505F68BFBBA16EBE02CDA5BC2304100C04BE80C20A747C30';
wwv_flow_imp.g_varchar2_table(16) := '028C008010527E1E1CF8D34E001200773FE01EE03F468011482020E17346DF48C468096927808EC6BB36A366CBD0F1C10830020904EAC6FB46224643483B010811A0D57F0DAA71138C80B710C0BE31E7DD80B96A1A986BC139979342BB927396950B3202';
wwv_flow_imp.g_varchar2_table(17) := '3A1190A0BD6F682580AECF7C661180BC4627A6DC1623E021043E76B1A161814E79B512800CC4FE0895E3D57F04810F46200902622447FE4992F88C45E9250021F9D77C32664AAE381B1010026E8334FFE6935D2B01A0A01BD0F1C1083002D323A0B58F68';
wwv_flow_imp.g_varchar2_table(18) := '2300F9E083D416CFFFA7373CA7300284C0FAF1BE42E18C3BEA94196F841AE83A76843A7F1E85D931028CC0B408E45F78EFED35D3A6DA9CA08D00A488F3FCDF66E37175D98940548894A701F345401B0100E8530AF88F11F030022200594900CB81FF1801';
wwv_flow_imp.g_varchar2_table(19) := '46607604245C317B267B72681C01408D3D22732D8C40B62320B4DD2C3512806402C8F6EB96F5B30981D4FA8A1D8D69218007C7B600CBED1098EB60047C804099AEAD402D04706FDBEB0568B4103A3E18014660760472CE1D3C983B7BB6F9E7D04200A178';
wwv_flow_imp.g_varchar2_table(20) := '80DFFB3F7F5B710D3E4220AF3C18D6A1AE1602188E092DCAE8008CDB60047420305B9FB14B062D04109482470076598CEBF10502BAFA8C16021889C678FEEF8BCB9695B40B015D7D460B0104804700765D185C8F3F10D0D567023AE00C44223C05D00134';
wwv_flow_imp.g_varchar2_table(21) := 'B7913508CCD467EC54520B0104E3C08B80765ACDA6BA625202399BAAE36A6C44202041CB4D530B018CD8080C57650F023D232370B4E792E1286C4FAD5C8B5D088CCA91EC2100BB40E17AEC41803A7C5BDF00C47104408EC2974646EDA99C6BF114025A46';
wwv_flow_imp.g_varchar2_table(22) := '009E4224CB85A5CE7FBAAF1F24FE9BAA5298E228CD8C63DF9D08D82D151380DD88BAB8BEEEE111A08E6E8A98575000E4E8DC2401CA43E7ECFC810013803FEC0C178787A1ADBF5F699B975F00577DFC36C39924408994A71B8982C2ECB21F012680ECB731';
wwv_flow_imp.g_varchar2_table(23) := '5CC0CEFF61FF80D234AFA010AEBAF53608E5E51A8E8820BFB048A5B721515CC4322A8203598B001340D69A764CB1CBA3A370C6D2F90B8A8AE1AADBC63AFF580E3048E0CA5B6F052B097C8865A8AC99877DE711C88404814C54CA75BA0381C1686CC29C9F';
wwv_flow_imp.g_varchar2_table(24) := '3A3F75F450243245C0502402945658BC40A5D17AC1502CA6CE39907D083001649F4D0D8D46E37138D1DB676CF551445E7E3E5CF1F18F43303CFD3359A14804D6DE720BE4E68E7D159DB608A90EAA8BEA60977D083001649F4D8D4E4F1D372AE38676C150';
wwv_flow_imp.g_varchar2_table(25) := '08AEB8E9160845A6DEF98D0C968F50240257DC7C0B50198AA6CE7FD2422414C72E7B106002C81E5B1A9A48FC3C85FBFC6AE82E045CB9652B848B0A3125B523525C0C6B37DF08806501FF06711A40D3010CF2E11002996A96092053C83A54EFB98101E8C5';
wwv_flow_imp.g_varchar2_table(26) := '853FB3F9D51BAF8382CA4AF33465BFA8BA1A565D93783D3D2D089E1B184CB93C67F406024C00DEB0534A5252C7EF1A1A5679172D5F0E65E854449A81F2952BA066E93255AA736808FA46A3EA9C03DE4720E07D15580342202A25D033FD1426475B7AB5D7';
wwv_flow_imp.g_varchar2_table(27) := '24EEE0143717B764C346F5B420956FEBEFE76F10121059E29800B2C4906D38EF8F8E2FFA054400D66EDD0A81D0FCBF504675ACB911EBC23A092A5A14B43E574071EC328B40266B6702C824BA9AEAA627FD68F86F36B762C3060817A6BEE867969BCECF5D';
wwv_flow_imp.g_varchar2_table(28) := '500C2BAEB95625D39786C8A9080E7816012600CF9A6E4CF011DCEF3F6B599C2BAF5908E575756389367ED27A40F9C245AA461A05D068404570C09308300178D26C09A1697B8E1ED8A198604E0ED45D7F3D0533E2965FB709A80DAA9CDE2444D30E0AB3F3';
wwv_flow_imp.g_varchar2_table(29) := '2E024C00DEB51DD0307C209A5895AF5BB77EC627FDE6AB6A281286BAABD6A96AFAB06DDA1E54111CB01D814C57C80490698433543F3DF063DD972F2A29C9C8D07FB2F8652B5680F5FB02561926E7E573F723C004E07E1B2595F002EEF7D3FCDF4C5C715D';
wwv_flow_imp.g_varchar2_table(30) := 'E686FE661BE4D3C3812B702A406172F4C46137BF3F80A0F0A46302F0A0D968CEDF3138A424A7077E724B16A8F34C07F2CA4A273C20D43E386879C158A65BE7FAED448009C04E3435D5454FFB997BFED4646F770F1CDBB74FABEBBF7C899A361C8D446844';
wwv_flow_imp.g_varchar2_table(31) := '629CF0876D08E8A888094007CA36B6119512E8915C6B95BD977AA0BBAB53ABEBEDE9B18A003422A191C984483E713D024C00AE37D14401BB70E8EFC68E169571E3D56313A5E533B723C004E0760B4D92EFA265C16DF1F51F83F58D773BEA165F7F8392F0';
wwv_flow_imp.g_varchar2_table(32) := '3C2E4CAA130E78020126004F98694C485A6DA73BAD7186CBF1ABFFCBBD50BDEDCF1C75ABFFE25E30DF1B406B01FC5C00D8F2A7AB1226005D48DBD0CEF9A1C4CAFFD2CD3742B0ACCC865AE75745B0BC1C96DCF03155C9791E05282CBC106002F082955046';
wwv_flow_imp.g_varchar2_table(33) := '7AE26F20967841E7E23FFD24C6BAE3B0CA425F4AA291803B246329664380096036845C926EBDB32E58B808F2AFBEC625920114ACDF004555554A9EF396918A8AE4802B11600270A559260A455FBCE91E49FCC6F2CADBEF0010E09E3F9465D5ED772A79AC';
wwv_flow_imp.g_varchar2_table(34) := '0B952A92032923A0332313804EB4E7D8160DABCDA239B9B9507AEB1F801D7FA31F9D017276D455FA893F846078EC75E244585699EDA89FEBC80C024C0099C1D5D65A2F8F8CAAFA966CDE022277F6D77BAB029302179FFB051CFCD27F835FDD753BFCFA8B';
wwv_flow_imp.g_varchar2_table(35) := '7F69380A53DCC55F3E3B2977EAA781BC3C5C0C4C6C093201A48E9D933999009C443FC5B6AD5B6BE59BE6F6A51F393C0C1FFCD3C3F0FAFFF90174B79D06FA3560B3790A53DCEB3FFC17238FB44C37CC3CA9F81516D92E8F24BEA69C4A59CEE30C024C00CE';
wwv_flow_imp.g_varchar2_table(36) := 'E09E72ABFDD1E8849770165DBB31E5B2D68C871EB81F4EEEFBB5352A6998F250DEA489B344166DB84EE5188EC7807703141C290774676402D08D789AED5987FF95ABD742A0A828CD1A00DA7FFC1474BD7F4C95AB5A7B256CFA6C236CF9F2570C47618A33';
wwv_flow_imp.g_varchar2_table(37) := '33741D7B0F3A5A7E6C9EA6EC07E99D042B56AAFC56D95524075C85001380ABCC315518EB5CBAFA86C41C7B6ACEE431C3A74EC291A777ABC4655BB6C2AAFFFC4988E056A2C0AD047214A6384A33331E79B2094670AA609EA7EAD7581E0DB64E5D522DCFF9';
wwv_flow_imp.g_varchar2_table(38) := 'F422C004A017EFB45A8B4A09F4B35C66A152CB10DB8C9BCD3FF78B9F81C47A285FC99265B0080980C2C91CA52D58B2D4488ACB38B43FFBFF8D703A1FA51B37A9EC56F252911C7015024C00AE32C744610671FE6FC6082120B26295799AB27FE9D4299577';
wwv_flow_imp.g_varchar2_table(39) := 'E1FAAB8D7BBE8A9814A0D1C0A2F58977FEF59C4E949D9475DAD3C8CA55208450E9F4C62075C2811911702231E044A3DC666A08583B4FD9B2E50001915A414BAE9EB63675965B5EA1C2D305AC797A4E9F9E2EDBB4F122148292C54B54BA550715C901D720';
wwv_flow_imp.g_varchar2_table(40) := 'C004E01A534C15C4DA798A8900A666993526DFD2E9E3E35381990A59B3E49796CE9475DAB492E589DF25188C26BEBF00FCE73A0498005C67928440D6CE53B4745922218D50D9CAC4AA7CEFC9D987F4974E9E50B597AE5AADC2E9040A2DB25A492C9D3A38';
wwv_flow_imp.g_varchar2_table(41) := 'AF1E049800F4E03CA756866271552E7F7C714E45A41828AA5BA172B61DD80FD1C1E97FE23B3A38006DFB0FA8FCC5962D3D159942207FE9D84222656502201466774EE56002700AF959DAA58E2381DEFE3F96317749625E3D1693DA67F9AD9F80707E8191';
wwv_flow_imp.g_varchar2_table(42) := '393A3C04EF3FD30AA3494860746000DE7B660FC446C6DE3910292C82F2DBFEC02897EE47EE2800D2A80000100049444154E20401D0C340A94C3DD26D83F3DB830013803D38DA5E0B751C6BA5A1AA1AEB69CAE120CEE337DCFB4595BFFBDC39D8FFAFDF87';
wwv_flow_imp.g_varchar2_table(43) := 'D3CF3F075D6FBD61B893BF7C0EF6FFF05FE012A6991937FED597E7F4D011950F959793A7DC645D5402071C478009C071132417C07AD70C457201D2DF0000F3AF78CB4D70E5A7125FD7A5F88FDE3E04EFFFEA05C39D3B7C88A294BBAAFED3506879AE5F25';
wwv_flow_imp.g_varchar2_table(44) := 'A41810E1F0849CF4EDC009117CE21A0498005C638A8982580920770E8FFF4EAC0DA0F6F37F0E5B1FFA1614CCF01AB1828A0A23CFA2ED3B26174FFBBCA02C310A88C6135399B42BF24101275564027012FD19DAB6F69970C1D81C7E86EC2925E5AF5B0F9B';
wwv_flow_imp.g_varchar2_table(45) := 'BFF703D8FCB77F0FEBB7DF0DCB6FBE05EA708D607DE3DDB0F9BEFB8D34CA935265B3640AE7E7AB1C563253911C7005024C00AE30C35421ACC3E67051F1D40C738C09209914DDB815AAEBFF0C567DF96F6125CEF5E9CDC2459BB7007DA77F8ED54E299653';
wwv_flow_imp.g_varchar2_table(46) := '9C90D9AACB948C1CE128024C008EC23F7DE3D6BB66A4A870FA8C2E4D89142464660270A991502C260004C18D879500720A139DC98DB22693C92A3313403284C6E29CFE640270DA0229B53F8F2D8094EAB73F53201854959ADF4654111C700D024C00AE31';
wwv_flow_imp.g_varchar2_table(47) := 'C54441844874FAE8D0F44FEF4D2CE59E337AB0C8944688842E661CFBEE408009C01D76982285B5CB8CF60F4C49777BC4E840BF1231605546C572C00D083001B8C10A4964085AEE9AA3831E24000B69597549A2AA6FA3DCA03813801BAC90448690E5B619';
wwv_flow_imp.g_varchar2_table(48) := '4BF2EC7E9222AE8AA22F169902E504F83233B1709BCF96719B45C6E509593ACD8865383D9EEC7A6F6420316AE111807BCDC504E052DB842C5380FEF3175C2AE53462C5E330D8D3A31243822F330586CB026C199719C414A7CBF233DBF1780CA25D5D6692';
wwv_flow_imp.g_varchar2_table(49) := 'EBFD68672790CCA6A09DFC63A12614CA774B8009C02D96189783BE3673AAAF0F7A26FD3ACF48C7B9F11CEEF786DBCF4E109274219D48B709097CE238024C008E9B60A2006D7DFD70C9F25B8066EAD0D9899DCA8C9F8FDFFFE61B406E3E75242B9B4C56D2';
wwv_flow_imp.g_varchar2_table(50) := '89744B969FE39C438009C039ECA7B47C1A3B3FDD2DCD846028640661F09CBD0470F9957DF0EA430F18AEF7D5DFAA76EC080C5864B5EA40BA918E76B4C175D8830013803D38CEBB161A225307312BAA5EBC04EAD6AD374FA1FB83E32A6C47E0D23BEFA86A';
wwv_flow_imp.g_varchar2_table(51) := '7A8E1E56613B025659EBD65F03A48B592FE9E8771230B17083CF04E0B015685E7CB2B76FC2B0BFAAB61696DDF03128B0BCD2BBF3DD7741DAF88A6DEBFB06ADAF029F2F1C12A72FD6DF212C2C2F3774A9AAAD5555130990CEA4BB8AE480230830013802FB';
wwv_flow_imp.g_varchar2_table(52) := '58A3D4014E61E7B7FE865E556D2D2CBF6133D02E606E71318472728CCCF1E8280C9FFCC008BBF963E8C47190B1B1DF0208A2EC11D48174219DCA6B162AD14967D29D3050911CD08E00138076C8C71AA40B9F3A007584B11800EA20D45184F914A00028A9';
wwv_flow_imp.g_varchar2_table(53) := 'A83493A1F7DDC4B05D45BA2C6095B1B4B24A49473AADBC718BA1A31949BA1306848519C7BE5E049800F4E2AD5A3B8D5B7DD401CC888AEA1A58851D843A8A19477E5145057986EB7EE788E1DBFD813C635B95DD4713322EB0C84E0D906EA46339EA4AE7E4';
wwv_flow_imp.g_varchar2_table(54) := '0803C282C27E706ED39109C0018B9C1D189830E72FABAA863AECFCC97EFBAFD0F272CDAEA3991901D876078E4BE8B02C2816E0FC7F0ABC38BA5981BA9654264636B4457876C07B5F799EA29B07239800341BEDE2F030589FF2A3BB240D8D03C1E4A6C82F';
wwv_flow_imp.g_varchar2_table(55) := '2F831C9C4B939883977B60D8E6DD00AAD7AE11C0D0F163607E07201CC985BCD2E4BF2D18405D576FB90948776A9F5CD7D010740F8F50909D4604925F751A05F05353A3F1389CE94FDCE9F20B0A61F5D69B21104ABC3D27191E95969F053B8FFBF7C9F2CC';
wwv_flow_imp.g_varchar2_table(56) := '27CEAE118055B6CA597EC988745E7DE356C8430C4CD9CFE0C8883032CFD9CF3C024C0099C758B5D03E3808E6F61BAD90AFBDE92608CED2F9A97059ED62F20CD7F6F25EC04A8CB05D1FB68C0090454EBDF49212C92AB38A9C14088673E00A0383B1079EE8';
wwv_flow_imp.g_varchar2_table(57) := '3D881D83633F4D36296B569CBA510926004D5619C6ADB18B9621EEB2B5574038C5977D165456402437CF90B4FFE245187CE7A811B6EB03FBEEBCAB1AC4B9FF50DF65A39E70240FF271EA629CCCF241182C452CCC6C841161659EB39F59049800328BAFAA';
wwv_flow_imp.g_varchar2_table(58) := 'FD02CEFDCD93DCBC3CA858B5CA3C4DC9AF5A92180574FD765F4A657466EAB24C4D6A962D4DABE98A95AB8048830AD108E9828528298E5DE6106002C81CB6136AEE1B8DAAF39ABA3A1081F4A02F5DBC44953FB5F74590B868A6221C0E902CA7686A322E87';
wwv_flow_imp.g_varchar2_table(59) := '55D6F1A8193D5A0F5858B75CE5E91F1D55610E641681F4AEC2CCCA92B5B547A584419C02980A16E1B69F194ED5CFC315F5A29212233BADB45F7CF10523EC868F0BBF7A5EADFE172E5800B9250BD216CB8AC90062956DBF259036209A0A300168007A309A';
wwv_flow_imp.g_varchar2_table(60) := 'B8FB53737925A5E4A5ED6AD7AC55658EFFF42700B8EFAE221C0AC8581C0C59C6DB5F7CC595E3A1F4BCDC9212B0FE0DDAF8BD076BBD1C9E880013C0443C327266BD9B85C311A027E2E6D250F1A25AC81DFFD1CDDEAE4EE8FDFDAB73A9C6D632BDAFFD16FA';
wwv_flow_imp.g_varchar2_table(61) := 'CE8FBDAD28AFA00016A08C7369807643AC5F1DB6623697FAB84C6A083001A486D3BC72D1F6965941242FD70CA6ED13712C5EBD46953BB1A74585E71310F3286C9561318D50E651596E5EBE92C48A998AE480ED083001D80EE9D40AADDB6C813417FF26D7';
wwv_flow_imp.g_varchar2_table(62) := '56BA6C39E484C34674D7F1F76D79A38F553EA3E2143FFA0EEC87F327C6BEA198130E03C99662D1A4D9429617A0D06E40D24C1E8C74B3C84C006EB64E12D968C5BCD6B28578F4478FE05A403C49CECC46499CA31FF9D10F5523B5ABD7CE796AA32AE18076';
wwv_flow_imp.g_varchar2_table(63) := '049800B4433EFF062B56AD51A3804B67CF4037AEC2CFBFD6F46AB8F8FCB3D0DBD969140A4772A172E50A23CC1FDE4220E02D71595A428016CC96AF5B4741C31DDEF938C40713DF31302233F811EFEF87234D4FA816EA50968065F8AE1238E07A0498005C';
wwv_flow_imp.g_varchar2_table(64) := '6FA2E402962EAB83FCC2222371B8AF17CEEC7ADC08EBF8687BE2D1C4BE7F7131942C5BA6A3594FB6E176A19900DC6EA169E413B8DA5EB771A34A3DF68B9FC3A0E5651C2AC1E6C0C0DB87E0F8F3CFA95AEBAEDBA4C21CF01E024C00DEB39992B8B0B212CA';
wwv_flow_imp.g_varchar2_table(65) := '172E52E76F7EF7E18C4E05E238F47FE31F1F56ED55D6D6427E59993AE780F7106002D06033BC5967AC95CAA54B55DDFDE7CF43DBA33F52E7A9065295EFD4BF3D028397BA55B5E596EF27A8480E780A0126000DE69AEB3EFB6CA2F59E6B8763BFFFFD846C';
wwv_flow_imp.g_varchar2_table(66) := 'C75FF825F41F7A7342DC6C27A9C8D777F0009CD8FBE284AADE3FB01F488609917CA210F0428009C00B564A2263C7B16370F4D557202EA73E03F0C63F7C0762172E242935B7A8685727BC81D38BC9A563B198214317CA32398DCFBD8100138037EC949032';
wwv_flow_imp.g_varchar2_table(67) := '2EE1F4810370EAF0DB2A2E27108055C545403E450EF55E8643DF7A08E4A41F18A5B4749D1C1A86B7BEF97518C6F93F95A536AC6D51DC0994A5EDF583806C44A7EC3C84001380878C151B1985F75ED907ED6DA795D4B9C120ACC6CE5F80FBF0CB0A0B54FC';
wwv_flow_imp.g_varchar2_table(68) := '859327E083EF7F579DCF2980738363FFF41DE8FEB04D15A736A82D6A93DA3613CE9D3A65C816B3BCF7C04C63DFBD08300168B04DAA8B6C3389121D1884232FBD083D5D63DFBCA3BC45393913EEFCD431AB2D5F363AF59B7DD099C21786A693AFBDF569F8';
wwv_flow_imp.g_varchar2_table(69) := '70FF6BD494E16AF2F280DAA01373244032D0393992ED9DBD2F01C94AE77E765ED19D09C003961AB870110EBDF8020CF6F72969CB226158515408417A2040C5025027B576CA43BB1E879E5FBF64C9912C88B7FA49D1DDD8DEE1DDBB542CD56925174AA0B6';
wwv_flow_imp.g_varchar2_table(70) := '49069285CEC9F5D3F403CB0E7427760B289E9D3B11600270A75D9454973EFA080EBFBC17462DF3F98578275E529018EEABCCE3011AA64702C1F1338003DFFB4738F4D5BF83B3D8A13B5A7F0CE4BA8FBDA7D22F6298E2C89DDDBD130EDD7F1F1CFCFEF754';
wwv_flow_imp.g_varchar2_table(71) := '3AD54575AA88490192856432A349D6C3381220D9CD38F6DD890013803BED6248D5F1EE3BF0EE6BBF0329137768EA88559661BE9171D207DD99971715404824CCDB79F4081C6D791ADE6EDA6938FA2AB1598CC266FCD1961F43E7BB89B70E531D755817D5';
wwv_flow_imp.g_varchar2_table(72) := '69E64FE6934C249B99463293EC9DEF2588C64C63DF3D0824AE10F7C894759224BA6F6AAA495CE93FF1FBD7E0D4D14447A40E48ABEF25E1704A95D002DD9A0545908F8B8329154892291F1718A98E08FA4992A744916C2423C96A269E3C72D8D8B5209DCC';
wwv_flow_imp.g_varchar2_table(73) := 'B86CF7BDA41F1380066B4DB7C896ACE9180EF5DFDBF732749D39A392C3B8CD47ABEEE6029C4A9825400B75546E79612154E5E642312E1A16222190A334B33885298E1CE5A1BC5466F58262B5B568E69DCD2719A94D92D9CC4BBB16C750A718EE629871EC';
wwv_flow_imp.g_varchar2_table(74) := 'BB030126000D7648750430D2D707475E7C112E5D38AFA4CAC3BB2F75C454EFC2AAA025B0209C030BF3F3A00E170D57E2962139EAE866160A531C39CA4379A98C999EAE4FB2D248806437CBF6A04EB48BC13B042622EEF0990034D8219511C0E573ED7018';
wwv_flow_imp.g_varchar2_table(75) := 'B7F90607FA9544D431A9238526ADF4AB0C360552912FDDA6685441B2D3EE81599676316837A3B7A3C38C62DF610498001C34407478180671BBECD4FEFDF0CEABAFC0A8E507312A2211E38E1DC870E7CFA4FA24FB0A1C7594A32E663BB44370F495DF00E9';
wwv_flow_imp.g_varchar2_table(76) := '4CBA1306669AB42C769A715EF3BD262F1380068B59A70097B0C3BFB6A715C81DFCF9CFE010DEF53B2C4FDA91388B70B85E5B9078432EC565D259E5CB443B8B5117EB3621B5413A93EE84016141EE720F3F3B40D8E8744C001AD0B6AE8ACFD41CCD9969D8';
wwv_flow_imp.g_varchar2_table(77) := '5C890B7633E5B3232D6019F707348C32689B9074A3DD8954E4D721532A72647B1E26000D16A695F1994880B6DB6AF3F3610DAEBA535E0D22E18E40623B713E0B7EE9C84ABAAD451D17E10887749EAE2C3D7B50883B16D3A573BC7D083001D887E5B435D1';
wwv_flow_imp.g_varchar2_table(78) := '82D855250B60655191727437A4B86BCB4A8156F92B7223D396CF4442614E08AE2E2D8175E8A86366A28DE9EAA4110EE94CBA13068485159BAB4B1740A6173EA7936D3EF15E2CAB85007204C4BC088E9D32D390963A9DE9A8D31131D8D946BA7551279B69';
wwv_flow_imp.g_varchar2_table(79) := '64926E7D73C94F181016262EE4CFA59E6C2B130C844774E8A48500E24C003A6CC96D641102F1E1612D374D3D04A049992CB23FABE27304E220B388003429E3F36B86D5771001BB9B0E878251BBEB4C569F9611802E659229C8718C80171188892C1A0184';
wwv_flow_imp.g_varchar2_table(80) := '42717DBF5BE5456BB3CC8CC024042241993D8B8025FD390393F4E3534680119801015D7D46CB144034378F8080E119F4E52446C0B308D82E38F615A3CFD85EF1D40AB51080D1AC8476C3E70F4680119819018D7D451F010013C0CC56E75446600C0129E0';
wwv_flow_imp.g_varchar2_table(81) := '1468FA6302D0043437C308A48C8094DA46CBFA0840C0BB2903C01919018F209009318510D9370290717813F88F116004664540675FD136020849C90430ABE939032300A0B3AF0474015EBE76FD316C6BEA4FD962241F8C0023A0101818EF2B2A2293016D';
wwv_flow_imp.g_varchar2_table(82) := '04201E7C903AFFFB995486EB6604742290A1B6DE1EEF2B19AA7E62B5DA08809A9520791A4040B06304A647406B1FD14A0002602FF01F23C008CC8080DE9BA456020881FC196A2ED1F1C10830025311908158CEFF9B1A9DB918AD0450DEB4E70C803804FC';
wwv_flow_imp.g_varchar2_table(83) := 'C708781C81CC882F0E553EF5D4D9CCD49DBC56AD04608820E4B386CF1F8C002330110107FA867602C0AD0026800AE9BF1A000005BB494441548966E73346C04040CAF8334640E3877602A8C92F7B05F53B8D8E0F4680114820D056FDD1C50389533D21ED';
wwv_flow_imp.g_varchar2_table(84) := '04201E796414043C06FCC7087814818C882DE051B177AF96F7005AE5D74E00D4782C1E7F147DDE0D4010F860041081684C88FF8BBEF6C3110258B47B0F4E01C42FB56BCB0D3202EE44E0E78B7636B739219A2304408AC685FC36F9EC1801BF231017F05D';
wwv_flow_imp.g_varchar2_table(85) := '70E8CF310258B8AB652F80780EF88F11F01002F68B2A9E1BEB0BF6D79C4A8D8E1180219C88DE67F8FCC108F814015C08FB1B2755779400AA77FDE42D54FEA7E8F86004FC88C04F6B9A9ADF7652714709801417427C05FD3E747C30027E42A01FA2C1BF76';
wwv_flow_imp.g_varchar2_table(86) := '5A61C709A06A57F3711C067DCD6920B87D46603604EC4D975FA97EFAE90FECAD33FDDA1C270012B97A44FC3308F80D85D93102D98F8078A5BAA9F5876ED0D31504209A9B6302C41710109E0A20087C64350238F40F7CDE2D1ABA8200080C9A0A8090F760';
wwv_flow_imp.g_varchar2_table(87) := '388E8E0F46201B11C06B5BDCED86A1BF09AE6B088004AADED5DA8A2381FF4E61768C809B10B0431609F0D7D54DCD3FB1A32EBBEA7015019052554DCDDF9612E8BB0274CA8E11C80A048494DFAB696A71EC89BFE940741D0190A0D585657F01129EA7303B';
wwv_flow_imp.g_varchar2_table(88) := '46200B10F849E59AF55F76A31EAE2400FACA70AC70F80E046C0F3A3E18012F23F0D358C1F00E9DAFFA4E072C57120029B0E8917F1FA86A6AA91700DFA473768C805308CCB55D9CF3FF2FBC86EFA46B79AE7564BA9C6B098014C7CE2F11C0AF8100DA3689';
wwv_flow_imp.g_varchar2_table(89) := '511C3B46C003088C80841D38E7BF9FAE6137CBEB6A023081ABDED5F2840CC89BF0FC3D747C30026E46E0ED005EABD5BB5B9ADC2CA4299B27088084ADD9D9FADA404EE1061C0D7C1DCF47D1F1C108B8098151BCEB7FA3AAA06C53E5CE56EDEFF69B2B109E';
wwv_flow_imp.g_varchar2_table(90) := '210052B0EEB1C7867034F06020185C2784F8778A63C70864128114EAC6A93EB4E0F57815DEF51FA005EC14CAB8268BA708C044ADF289A78F55ED6ABE1D207E3380A0B70C03FF3102BA11C0F9FD5E11939BAA9B5A1AF07A3CAEBB7D3BDAF32401988A5737';
wwv_flow_imp.g_varchar2_table(91) := 'ED79A5BAA9F96609F12D0072274E0F86CD34F619818C20206018AF339CDFC76FAE6A6AF944D553AD6F64A41D4D957A9A004C8C6A9AF6FCAEBAA9F573B158CE629C87FD0D08E9F8D72C4DD9D8CF1A044EA026F7C5F01AC369E88E6ABCF9E0B9E78FAC2000';
wwv_flow_imp.g_varchar2_table(92) := 'D30A8B9E7CF23CCEC31EAEDED5BA0AA4FC638CFF8104F921FA7C30026923605C3B42FE2B08F147D54D2D2BD1FD6FBAC6D2AEC8C505B28A00AC3857EF6E7D0E0D766F4D53EB5210B10D52C2D700C4CB00D08F8E0F46201902786DE03522E00121C546BA76';
wwv_flow_imp.g_varchar2_table(93) := 'F066F25FAB773567ED63E9594B0056EBD2BB076B76B77C13D70B6E45522804195F8953856DB86EF010E6A37712BE89BED65F65C5F6F8700E01B235D91C6D2F1F32AE856870155D1BC635B2ABE51B55BB9B29DD390935B5EC0B02988C65F5EE3D27AA77B7';
wwv_flow_imp.g_varchar2_table(94) := 'ECA96E6AFD1FD54D2D77A0DB88AE169DA82AEBCF0DE7444B458E58180A87964602628590724D1CC4D51097D706447C53408AEBD9B91003B40DD9886C453623DB910DC9966453B22DD9181DD99A6C8EB6C76B80AE0517BC9E6BF275AAE3DC97043013B0E2';
wwv_flow_imp.g_varchar2_table(95) := '9F7F315CFAD8333D558F35B7973FFAD487253B9B4F56ED6E7D7F6153F3D1EA275B0F55EEDAF37AE5EEE683EC5C8801DA866C44B6AA429B91EDC886644BB229D97626DB5BD3FC126602F08BA5594F462009024C004940E12846C02F083001F8C5D2AC2723';
wwv_flow_imp.g_varchar2_table(96) := '900401268024A07094BF11F093F64C007EB236EBCA084C4280096012207CCA08F8090126003F599B7565042621C0043009103EF537027ED39E09C06F16677D19010B024C00163038C808F80D012600BF599CF565042C08300158C0E0A0BF11F0A3F64C00';
wwv_flow_imp.g_varchar2_table(97) := '7EB43AEBCC088C23C004300E047B8C801F116002F0A3D5596746601C0126807120D8F337027ED59E09C0AF9667BD19014480090041E08311F02B024C007EB53CEBCD0820024C0008021FFE46C0CFDA3301F8D9FAACBBEF116002F0FD25C000F819012600';
wwv_flow_imp.g_varchar2_table(98) := '3F5B9F75F73D024C00BEBF04FC0D80DFB5FF0F000000FFFFE9F311C000000006494441540300186DF1C4F26E9A380000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26047632557681036282)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF40000022E494441547801EC544D6FD340107D896D62C7A9435A058534AD38503E94961E41A5E25770E39F202490B87043E2372010870A41254E80385002DCC80984684E';
wwv_flow_imp.g_varchar2_table(2) := 'A4B59D10D206C9F147CDEEA64E54556D765D55952AAFFC763CB32F332F638FD3E69DDBE149228D135E8980A40349078ED4018B8C300531B1AFD802DAA464F9FA12A66F2CA11586C48B77C512D0F37C9C9D5F84ACA9905415858545FCF37DC459C202E87F';
wwv_flow_imp.g_varchar2_table(3) := 'B58200BDB60DF3C777865EBB05CB0FE2D487B0802DD7C3B57B0F70F1E1A33D58B87B1FDB9E272C4258806B4C40BB721561BF8FF5278F19E83D8D397AEEF805E873975911FF4F1BD9734506BFD301D229E87397D899C826DC0165AAC8F22BE7CBD02AB3C8';
wwv_flow_imp.g_varchar2_table(4) := 'CE5C80522A0D629353CC8A6CC202765C67983FBF7C0BC6CDE5A11FC4980421019DBE8BBF8DC6A860B78B80200A741BEBA09CC8E7B1DC02E8EC67ABF3905D7798D76DFE86BBD11CF83B2164C7815EAD827207C1F13BB7807E6112F94A05B94201DBB54FFB';
wwv_flow_imp.g_varchar2_table(5) := '326F7D5E43AE588451998163E4F79D1F14E016204D0C46CC284FE3E7F3A708C9D7304A1A92AEFC7AF10C067931694CC91BD470815B406A375D8A8E5B2603F3D5CA6E04D87CB9025DD540CF583015B19977E8C62D806609C9736ED6BF41B32DD8ABAF617E';
wwv_flow_imp.g_varchar2_table(6) := '7807F3FD5BB4DEAC423537B151AF8372289717DC02BA968DC6DA47E45A363459424991802F35E06B8DDCCB2C96B54DC6A15C702E6E01B3818732C199F4E827BA2C8322AA959124C6A1DC2836CE8EB28D631ED3792220E9C0E9EFC0B8E1F90F0000FFFF8F';
wwv_flow_imp.g_varchar2_table(7) := 'E3A64D0000000649444154030098AD0830F136D6B20000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26047631679063036281)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD07745C4B7ADFF975001AE8460641229060E6E3CB695E1E4923693C3B92D62B87D5AE1CB45AAFD696BC3AEB73EC23EFB1D66B2BAF952C1D';
wwv_flow_imp.g_varchar2_table(2) := '1FC9B2248F27678D6634D28C34D284372F912FCC9B979803483EE60892001AE8ECFA408204C9BE756F373ADCF0C37B8DBE5DF555D5F7FDAA89FBBF5575EBC6CFFEA3FFB9C20B067C07F80EF01DE03BC077205ADF81B8F0030108400002108040C4088820';
wwv_flow_imp.g_varchar2_table(3) := '0022D7E5040C0108400002104000F01D80000420000108448E8006CC088052E0050108400002108818010440C43A9C70210001084020EA04AEC58F00B8C681DF108000042000814811400044AABB09160210800004A24E60297E04C01209DE2100010840';
wwv_flow_imp.g_varchar2_table(4) := '000211228000885067132A0420000108449DC0CDF8110037597004010840000210880C01044064BA9A40210001084020EA0496C78F00584E8363084000021080404408200022D2D1840901084000025127706BFC08805B79F00902108000042010090208';
wwv_flow_imp.g_varchar2_table(5) := '8048743341420002108040D409DC1E3F02E076227C860004200001084480000220029D4C88108000042010750277C68F00B893092910800004200081D013400084BE8B09100210800004A24EA05AFC08806A544883000420000108849C000220E41D4C78';
wwv_flow_imp.g_varchar2_table(6) := '1080000420107502D5E3470054E7422A04200001084020D4041000A1EE5E82830004200081A813708A1F01E0448674084000021080408809200042DCB9840601084000025127E01C3F02C0990D3910800004200081D012400084B66B090C0210800004A2';
wwv_flow_imp.g_varchar2_table(7) := '4EC0163F02C046873C084000021080404809200042DAB1840501084000025127608F1F0160E7432E0420000108402094041000A1EC5682820004200081A813708B1F01E046887C084000021080400809200042D8A9840401084000025127E01E3F02C09D';
wwv_flow_imp.g_varchar2_table(8) := '111610800004200081D011400084AE4B09080210800004A24EC04BFC08002F94B081000420000108848C000220641D4A381080000420107502DEE2470078E384150420000108402054041000A1EA4E82810004200081A813F01A3F02C02B29EC20000108';
wwv_flow_imp.g_varchar2_table(9) := '40000221228000085167120A0420000108449D80F7F81100DE596109010840000210080D01044068BA9240200001084020EA046A891F01500B2D6C210001084000022121800008494712060420000108449D406DF123006AE38535042000010840201404';
wwv_flow_imp.g_varchar2_table(10) := '1000A1E84682800004200081A813A8357E0440ADC4B0870004200001088480000220049D48081080000420107502B5C78F00A89D19252000010840000281278000087C1712000420000108449D403DF12300EAA1461908400002108040C009200002DE81';
wwv_flow_imp.g_varchar2_table(11) := 'B80F01084000025127505FFC0880FAB8510A021080000420106802088040771FCE430002108040D409D41B3F02A05E7294830004200001080498000220C09D87EB1080000420107502F5C78F00A89F1D252100010840000281258000086CD7E138042000';
wwv_flow_imp.g_varchar2_table(12) := '0108449DC04AE24700AC841E6521000108400002012580000868C7E1360420000108449DC0CAE24700AC8C1FA521000108400002812480000864B7E1340420000108449DC04AE34700AC9420E521000108400002012480000860A7E1320420000108449D';
wwv_flow_imp.g_varchar2_table(13) := 'C0CAE34700AC9C2135400002108000040247000110B82EC3610840000210883A8146C48F00680445EA80000420000108048C000220601D86BB10800004201075028D891F01D0188ED4020108400002100814010440A0BA0B67210001084020EA041A153F';
wwv_flow_imp.g_varchar2_table(14) := '02A05124A9070210800004201020020880007516AE420002108040D409342E7E0440E3585213042000010840203004100081E92A1C850004200081A8136864FC088046D2A42E084000021080404008200002D251B80901084000025127D0D8F811008DE5';
wwv_flow_imp.g_varchar2_table(15) := '496D108000042000814010400004A29B70120210800004A24EA0D1F123001A4D94FA2000010840000201208000084027E1220420000108449D40E3E34700349E2935420002108000047C4F0001E0FB2EC2410840000210883A8166C48F00680655EA8400';
wwv_flow_imp.g_varchar2_table(16) := '0420000108F89C0002C0E71D847B1080000420107502CD891F01D01CAED40A010840000210F035010480AFBB07E7200001084020EA049A153F02A05964A917021080000420E0630208001F770EAE410002108040D409342F7E0440F3D852330420000108';
wwv_flow_imp.g_varchar2_table(17) := '40C0B7041000BEED1A1C830004200081A8136866FC088066D2A56E084000021080804F0920007CDA31B80501084000025127D0DCF81100CDE54BED108000042000015F124000F8B25B700A0210800004A24EA0D9F123009A4D98FA210001084000023E24';
wwv_flow_imp.g_varchar2_table(18) := '8000F061A7E0120420000108449D40F3E34700349F312D400002108000047C470001E0BB2EC1210840000210883A8156C48F00680565DA80000420000108F88C0002C0671D823B1080000420107502AD891F01D01ACEB402010840000210F015010480AF';
wwv_flow_imp.g_varchar2_table(19) := 'BA0367200001084020EA045A153F02A055A46907021080000420E0230208001F7506AE400002108040D409B42E7E0440EB58D312042000010840C037041000BEE90A1C810004200081A8136865FC088056D2A62D084000021080804F0820007CD211B801';
wwv_flow_imp.g_varchar2_table(20) := '01084000025127D0DAF81100ADE54D6B108000042000015F104000F8A21B70020210800004A24EA0D5F123005A4D9CF6200001084000023E208000F04127E0020420000108449D40EBE34700B49E392D42000210800004DA4E0001D0F62EC00108400002';
wwv_flow_imp.g_varchar2_table(21) := '10883A8176C48F00680775DA84000420000108B4990002A0CD1D40F31080000420107502ED891F01D01EEEB40A010840000210682B0104405BF1D3380420000108449D40BBE24700B48B3CED42000210800004DA480001D046F8340D01084000025127D0';
wwv_flow_imp.g_varchar2_table(22) := 'BEF81100ED634FCB10800004200081B6114000B40D3D0D430002108040D409B4337E04403BE9D336042000010840A04D0410006D024FB31080000420107502ED8D1F01D05EFEB40E010840000210680B0104405BB0D32804FC41A0E20F37F002029124D0';
wwv_flow_imp.g_varchar2_table(23) := 'EEA01100EDEE01DA87408B09942B15393BBF2087AFCEC821F33ABFB0208572B9C55ED01C0420D06E02088076F700ED43A08504E68B25D97FE5AA9C999F97D96251B2E6752A3BBF280434AF85AED01404224EA0FDE12300DADF077800819610B89CCFCBD1';
wwv_flow_imp.g_varchar2_table(24) := 'D959C957B9DAD7B4A99959519B96384323108040DB092000DADE05380081E613982914E4C45CB6EAC97FA9F562A52C3A1A70255F584AE21D02106812013F548B00F0432FE003049A48E0522E67AEFCE7A464E6FEDD9AD1B500C766E7643A977733251F02';
wwv_flow_imp.g_varchar2_table(25) := '100838010440C03B10F7216023706121B77855AF0BFF6C76CBF32A529113D9AC9C9B5F589ECC310420D03002FEA80801E08F7EC00B08349480DEDEA7ABFB4F9A13B9972BFFDB1B57C1707A7E7EF16E81DBF3F80C010884830002201CFD481410B885C069';
wwv_flow_imp.g_varchar2_table(26) := '73E2D7F9FC5B12EBF8A0770B9C9CCBD65192221080801301BFA42300FCD213F801810610D02B773DF19F3743FF0DA86EB18A0BB9DCE202C2C50FFC82000442430001109AAE241008889C31F3F6E717BCCDDD27BBD3D2994878C276D1880015169E8C3182';
wwv_flow_imp.g_varchar2_table(27) := '00042C04FC938500F04F5FE00904EA26A073FE7A9B9FD793FFD0AA11D9FEBDDF27F77CCFF7C9F0D8B8A776B56E448027541841201004100081E8269C848033011DF63F939D17BD4A77B6BA9933604EFE1B1F7F423299B4A4860665F2A187656864F54D03';
wwv_flow_imp.g_varchar2_table(28) := 'CB918A80D3A62D8B095910808085809FB210007EEA0D7C81408D04F4CA5FAFCACF791CF61F1C1D95ADCFBC57925DA91B2D757677C9E6A79F91A1D1B11B69B6036D4B1707DA6CC8830004FC4F0001E0FF3EC243085425A057FE27E6E63C5FF9EB50FFA6C7';
wwv_flow_imp.g_varchar2_table(29) := '9F9478E2CE7FF69AB6F191476464DDBAAA6DDD9EA80F133A6EDABE3D9DCF1080808D80BFF2EEFC4BE02FFFF0060210A84240AFFC75C1DF258F3BF6E9C95F87FD9349E7457FC9AE2E997CE02159353E51A5C53B93B46D1D7DB83387140840200804100041';
wwv_flow_imp.g_varchar2_table(30) := 'E8257C84C06D04741E5EE7E36F4BAEFA7164ED5AD9F8C41392A872E57F7B8164AA53363EFEB88C781401EA838E06DC5E0F9F2100813B09F82D0501E0B71EC11F08B810B894CB896EF1EB62B698BD6A62ADAC7FF43149C4BDFF538F1BDB49331DB066FDFA';
wwv_flow_imp.g_varchar2_table(31) := 'C53ADC7EE99A00AFFEB8D5453E0420D03A02DEFF2AB4CE275A8200041C085C7BAADFBCE87EFD0E26379275287FD3638F8B972BFF1B85AE1F243B3B65DDFD0FCAD0B8FB7480AE45D0A980D942F17A69DE2000813B09F82F0501E0BF3EC12308542570B550';
wwv_flow_imp.g_varchar2_table(32) := '90E373594F27FFB10D1B648319CA8FC56355EBF29298E8EC902D8F3F216B26DD47025490E8530411015EC86203017F104000F8A31FF002025602B952494E9A93BF3EAED76A683247C6C765E2A18725115FF93F6F1510EB1E7C48D6ACDF606AB6FF5FAC94';
wwv_flow_imp.g_varchar2_table(33) := 'E574362BEAABDD925C08448F801F235EF95F083F46854F100811013DE94FCDCC4ABE5C768D6A70F56AD9F8F8930D39F92F3596E848CAFAFBEF97010F9B05658D50D191807A9E40B8D41EEF1080406B0820005AC39956205017013D91BE3B3BE7E9E4DFDB';
wwv_flow_imp.g_varchar2_table(34) := 'D72F1B1F7B42F4AABDAEC62C85629D9DB2C94C07F4663216AB6B59F34604E8B6C4BA36E05A0ABF21107502FE8C1F01E0CF7EC12B082C12D061FFD9A2FBE2BA442A251B9F78523A529D8BE59AF14BEBDEF0E863D2954EBB567F399FF77CA7826B65184000';
wwv_flow_imp.g_varchar2_table(35) := '024D218000680A562A85C0CA09E8AD75D3E644EA5653BC232577BDE731E9EEED71335D717E7AD5B06C7EE041492412AE759D9E9F17BD65D1D5100308849C805FC38BFBD531FC824094095CC917C4CB7EFBB1584CB63CFC90F4AE59D3325C3DE3E3B2F1A1';
wwv_flow_imp.g_varchar2_table(36) := '87256EDA766BF4C4DCBCCC174B6E66E44300026D2080006803749A84808D802EFA3B9D9D179DFFB7D969DE2673221E5CBB560F5BFA1A5EBF5E26B7DFEDDA66452A72626E4E342657630C20104A02FE0D0A01E0DFBEC1B30812D093FED1D939C995DDAF9A';
wwv_flow_imp.g_varchar2_table(37) := '27B66C95551B36B68DD2EABBEF96F18D9B5CDBD73B034ECC658D147035C500021068210104400B61D314046C04F4013FBAAF7ED6C3A23FBDD77FFCBEFB45EADFE74756FAA34DAF7DF0214FBB05EA2646E7E61756DA24E5211038027E761801E0E7DEC1B7';
wwv_flow_imp.g_varchar2_table(38) := '4811B8B890137DB88E5BD07DAB56C97A33F41F8FEB29D8CDBAB9F97ACBA16E37DC3F3CECDA90AE695021E06A88010420D0120208809660A61108D8092C944A9E16FD653219D9F2E87B24D1D565AFB085B989445CB63CF6B8A4FBFB5D5B3D35372F1AABAB';
wwv_flow_imp.g_varchar2_table(39) := '2106100805017F078100F077FFE05D0408E802B9E366DE5FE7FF6DE1762492B2E989A7A4C388009B5D3BF292E9B4E882C48E54CADABCAE6D383997B5DA90090108B4860002A0359C6905028E04746E5C17CA391A68462C66AEFC1F95F480FB55B69AB7E3';
wwv_flow_imp.g_varchar2_table(40) := '9531D3001B1F798F6BD3BAB191AE757035C400020127E077F711007EEF21FC0B3501DD28E79287CD7EC6EFDA2EBD13ADBFDDAF56F8036BD6C8D846F73B135400E86E81B5D68F3D0420D038020880C6B1A42608D444401FEE733ABB206E7BE6F79AB9F589';
wwv_flow_imp.g_varchar2_table(41) := '6DDBC40C02D4547F3B8C7551E0C4FD0F48A6B7CFDABCEE0F70C6C4AED31F56433221105802FE771C01E0FF3EC2C31012D0F97E9DF72F56EC4FF84B747488AEB28F279381A19030BE6E7AF43D9234BEDB9C5E5C0F90653D808D117910682601044033E952';
wwv_flow_imp.g_varchar2_table(42) := '37041C08E8BCBFCE853B645F4B3697FC9BEFB947BAFAEC57D3D78CFDF53B3D34281B1E78C8AEF0ED800000100049444154D529DDF298A900574C18049040105C460004A197F0315404660A0539BF90738D69CD860D32B8798BAB9D5F0D86262765F5F8B8';
wwv_flow_imp.g_varchar2_table(43) := 'AB7B27B935D095110610680601044033A85227041C08E89CF7F1B9ACE81CB883C962726F4F8FACBDEF81C5E3A0FE32031832F9C87B24D36FBF7341A741743A24A871E23704EE24108C947830DCC44B088483C0F98505D707E3E87CFFBA471F3373E8C199';
wwv_flow_imp.g_varchar2_table(44) := 'F777EA9D4467874CDE77BF243B3B9D4C16D3F536C80B1E4645168DF905010834840002A02118A90402EE0474BEFBC242DED57072DB5DD23B3CE46A171483BE356B64C2C393034F65E7797470503A153FAD0482928900084A4FE167A009E8AD7EA7CD09CE';
wwv_flow_imp.g_varchar2_table(45) := '6DE87FD5F884ACDEBA2DD0B156737E64F316195C335A2DEB469AB2D1E705E81D123712398000049A460001D034B4540C816B04F4297F7AF2D7DBDEAEA554FFDDD5D5256BEFBD576289F0FDB34CC444363EF2A874F5D8EF68D08705E934497542A4422008';
wwv_flow_imp.g_varchar2_table(46) := '0482E363F8FED204873D9E4684C0957C5E2EE45C56FDC762B2F1E14725D5DB1B5A2A1DDD5DB2F19EBB25964858633C379F935CA964B52113021058390104C0CA195203041C09E8AAFFF3F30B8EF94B1963EB3748EFD8E8D2C7D0BEF79A298EB1B5EBACF1';
wwv_flow_imp.g_varchar2_table(47) := 'E954C0C9C5E912AB199910F025812039850008526FE16BE008E870B6AE70B739DEDDD32313DBB74BCC6614923CDD2A7874FBDD92741905D0BD12660B8590444D1810F0270104803FFB05AF424060C10C637B5AF5BF759B24D2E91044EC2D848E4C5AD6DF';
wwv_flow_imp.g_varchar2_table(48) := '7B9FABB1AE9B2856740585AB290610F0098160B9810008567FE16D4008E8AA7F5DD1AEC3D936974756AF96FEF5EB6D26A1CC5BB5798B0C0DAFB2C6366F04D4699E15606544260456420001B0127A94858003015DCD7E256F1FC28EC7138BBBFDC5E211FC';
wwv_flow_imp.g_varchar2_table(49) := '6768E63BD6DE6DA6023A3A1C085E4BBE94CBB337C03514FC0E0081A0B918C1BF3C41EB22FC0D1A01BDFAF7B4F06F729D740ED8B7C90D5AECB5F8DB6D463FC6376D722DA2EB2894A9AB21061080404D04100035E1C21802EE04CECE2F88DBC2BFDE4C8F8C';
wwv_flow_imp.g_varchar2_table(50) := '6DBF5BA2FEB37AEB5D924AA5AC18A6F379D11115AB119910683B81E0398000085E9FE1B18F09E4CB65F77BFE8DFFEBEEBF3F520BFF4CC855FFD767056CB8F7FEAA79CB134F67E7855180E5443886C0CA09200056CE901A20B04840D7AB5F5858703D518D';
wwv_flow_imp.g_varchar2_table(51) := 'AC19959ED1F0DFF3BF08C5C3AFFEC94959B3CABE205085D5791E16E4812626ED2210C476110041EC357CF62581B942512EE6EC0FFB89494CF4EA3F920BFF1C7A4DF70618BBE75E4976D817049EF320AE1C9A20190210A842000150050A4910A887C0D979';
wwv_flow_imp.g_varchar2_table(52) := 'F761EA894D9BA4A3CFBE1F7E3D6D07BD4CA7190158B765AB350C9D02501160352213026D2110CC461100C1EC37BCF61981B96251E68AF6FDEB33FD0332B4759BCF3CF78F3BFD93EB2595CE581DE2B6402B1E322150130104404DB83086407502A7B2F3E2';
wwv_flow_imp.g_varchar2_table(53) := 'B6E94FEFE81A4974754BA95CE1751B83B2F91C4FA56468ED5A91584C9C7EF4D90AD37997072B3915261D024D2210D46A110041ED39FCF60D81CBF9BC64CD08809B4367F6EF97B7BFF265D9FD377F2DBBBF6E5EFACE4B94C73B86C35B5FFD0B397D60BF88';
wwv_flow_imp.g_varchar2_table(54) := 'CBF6BF3A0AA042C08D37F91080809D0002C0CE875C085809E8BCF4C51A56A7974A2599CFCEC9FC9C79E93BAF451E39C341D958615FCF2C1981A07B2DE85D17D7937883401B0904B769044070FB0ECF7D4040B7FB759BFBF7819BA17341470172464C852E';
wwv_flow_imp.g_varchar2_table(55) := '300282400B0920005A089BA6C2474057A5BBCDFD872FEAF647A4CC2FD430F2D27E8FF120AC04821C170220C8BD87EF6D25A057FF0B5C85B6AD0F74EDC56CA1D8B6F669180241278000087A0FE27F5B08E83CB45EFDB7A5711A5D24A07D7031C71D018B30';
wwv_flow_imp.g_varchar2_table(56) := 'F8D52602C16E160110ECFEC3FB3611B89A2F785AF9DF26F722D3AC3E24883B0222D3DD04DA600208800603A5BAF013D0D5E71716165C03EDCE64A46FF51A5E2B60D0D5D36BE5AC7761E88240AB119910681281A0578B00087A0FE27FCB09CC160AB2502E';
wwv_flow_imp.g_varchar2_table(57) := '5BDBDDF23FFC903CF3B1CFC8E37FF8215E2B60F0CC873E261B3EF0412BEB4B661A401F16643522130210B8830002E00E242440C04EE0C242CEFAC4BFA4B9F21FFD9EEF1389C7EC1591EB4A20D6D921EB3EF823D269D922584FFED32E0F61726D080308D4';
wwv_flow_imp.g_varchar2_table(58) := '4C20F8051000C1EF4322682101BDF75CE79D6D4DAEDEB255525BB6D94CC8AB8140E7F8B8AC79E0016B894B661440A703AC4664420002B7104000DC82830F10B013709B6F8E77982BD61FFC80E895ABBD2672BD12887576CAC4F7BFDF6ABE380A90B73F8A';
wwv_flow_imp.g_varchar2_table(59) := 'D95A019910A8914018CC110061E84562680901BDE7DF4D006456AF91CC7DF7B7C49F283592DE7EB70CAEDF680D59A7667481A6D5884C0840E0060104C00D141C40C04E60A6509062C5B2F82F1693F5DFF7FD121F18B057446ECD04E2998C4C7ECFF75ACB';
wwv_flow_imp.g_varchar2_table(60) := 'A9409BF7F050266B256442C0138170182100C2D18F44D10202BAF39FAD999EE15532F4D8133613F2EA25108FCBD0FB7E40BAFBECE2CAAD8FEA6D9E72100823010440187B95981A4E60BE589279976D7FC71E78503AD7AF6F78DB54788D40BCAF5FC69FB0';
wwv_flow_imp.g_varchar2_table(61) := '0B2C1DA5D1F500D74AF01B02CD2110965AE36109843820D04C02BAE5AC6D95792C9994D5EFFD9E66BA10F9BA63C9848CBEFF03560E0BA5B2CCF17C002B233221B0440001B0448277083810D0AD66F5C1330ED98BC923DCFAB7C8A1D9BF526BD7C9D8F6BB';
wwv_flow_imp.g_varchar2_table(62) := '1D9BA94845DCFACAB1301910F044203C460880F0F425913489C05CB128FAE0195BF5933FF8B724DED3633321AF0104E25DDDB2EE47FEB6B5A659D35F2ADAAC46644200028200E04B000117026E0BCB06D64E4AEFFDF68D6A5C9A20DB2B819848CF030F49';
wwv_flow_imp.g_varchar2_table(63) := 'D7C08038FDE8540DA3004E74485F29813095470084A93789A5E104F4EA5F5FB68AC79F7C5212ABD7D84CC86B208178A647369911175B95D3B9BCEBA88DAD3C79108802010440147A9918EB26305B288A6D38B97B7048861F7FB2EEFA29580781784C56BF';
wwv_flow_imp.g_varchar2_table(64) := 'FF03D2D1D1E95858EFD8C8972C7B3638962403023602E1CA430084AB3F89A6C104AEBA6C2F3BF6E04392DAB2B5C1AD529D1B81E4AAD532F6C8A35633B76736580B9309810810400044A09309B13E027AE53FEF7215B9EAB1C7EBABBCDDA54C5C15334C5E';
wwv_flow_imp.g_varchar2_table(65) := 'C917445C1E6DDC6E57ABB69F88CB98CB3480EE09E0B678B36ADD2442C08140D892110061EB51E26918013D81E86D654E156626D6497AE326A76CDFA4972F5F96DC3B6FCBB94F7C54A67EFDD764DFAFFC82BCF30BFF56BEFB8BFF565EFFF73FBF78BCFFD7';
wwv_flow_imp.g_varchar2_table(66) := '7E498EFCD6AFCB852F7C4E16DE7E53CAD3D3BEF1DFC991F4B6BBA4A3ABCB295B7246E4648B45C77C32201075020880A87F0388BF2A015D49AE0BC9AA665E4F1CDABC5992A363D73FF9ECAD5C91C2C91372FAB39F965DBFFEABB2D39CF8DFFED29FCAD4AB';
wwv_flow_imp.g_varchar2_table(67) := '2FCB8937BE2B67F7EC92E9FDFBE4F281FD7276F72E39FEFA77E4F0CE97E4CD4F7F525EFAA57F2FBB7EE3D7E4CC9F7E5E0A278EFB2CB09BEEC4D319197DD8791AA058298B8AB89B253882C04A0884AF2C02207C7D4A440D2050AC5424EBB2F5EFF03DF736';
wwv_flow_imp.g_varchar2_table(68) := 'A0A5C657513C7B464E7FE1B3F2CABFFB79D9FDF9CFC83973922FCE673D375431B16B995D9FFA84BCF6ABBFB428044A17CE7B2EDF2A43DD1970E4E147ACCDCD141801B0022233D204100091EE7E827722A0578E3A0AE0949F4C26A5D76F8BFFCC5CFE8CB9';
wwv_flow_imp.g_varchar2_table(69) := 'BA7FF5577E51769B2BFF0533F4EFE4BFD7F4ECB9B3B228047EF917E4F20BCF792DD632BBC5FD176231C7F6741A80670338E221A3060261348D8731286282C04A09E8ED7FB63A46EEBB5F3A4656DB4C5A9A57595890D37FFE67F2AA99CBCF9E3AD9F0B667';
wwv_flow_imp.g_varchar2_table(70) := 'CD54C01B7FF07B72E6CB5F948A8FE6D593C323D2B3C6791AA62215A6011AFE6DA0C2B010400084A52789A361041657FF174BD6FA86EF7B40E2BDBD569B566596E7E664EA531F97DD1FFF8854CC2840B3DA2DE572B2EB631F91231FFD6FA282A359EDD452';
wwv_flow_imp.g_varchar2_table(71) := '6F2C91908967DE6B2DA262CE369A632D4C2604160984F31702209CFD4A542B20A0278C42A56CADA1CF27F3FF1573523EFAB94FCB91AFFE85D5DF46664EFDE557E4E8A73FD1C82AEBAFCB8CFE0F3FFA1E89C59CFF94E9748E8ABAFA1BA12404C249C0F95F';
wwv_flow_imp.g_varchar2_table(72) := '4D38E3252A08B812D00D646C578C839B364BE7F0B06B3D4D372857E4DCB7BE21535FF9F3A637757B035346709CFDF2976E4F6ECBE7AEF51B24DD93716CBB54A9883E26D8D1800C08B810086B360220AC3D4B5C7513C8BACC71AFDAB64D7427BABA1B6850';
wwv_flow_imp.g_varchar2_table(73) := 'C1B9BDBB65D7473EE4B9B6F4C8886C7CEFF7C8433FFE0FE4F17FFEB3F2D4BFFAB9C5971E6B9AE6751B1B2F15EA9D027B3EFB29997DF3BB5ECC9B6A134F75C9C8FD0F5ADB982B16ACF96442208A04E2510C9A9821E04440878A0BE6CADA295FD307EFBE57';
wwv_flow_imp.g_varchar2_table(74) := 'C40C3D4B1B7F4A972EC9AE0F7FC8D382BC1E7352BFF747FFAE3CF8133F29638F3F29E9F1B592EC4E9B10628B2F3DD634CD7BC8D8DCFBA37F4732AB465CA3D335017B3EFE512967BDDF62E85A693D06F198AC7AFC096BC9ACCB9A0E6B6132234E20BCE123';
wwv_flow_imp.g_varchar2_table(75) := '00C2DBB7445607013D51E8CA71A7A25D43C3D2BD698B5376CBD22FBEFAB2CC1C9D726D6FFCC187E47E7352EFDFBC65F164EF56402541FFE6ADF2C0FFF693A265DDECAF1E3D2217BEF97537B3A6E7F7DCF780E88240A786F456C09CCBBE0E4E6549874058';
wwv_flow_imp.g_varchar2_table(76) := '092000C2DAB3C4551781D9827DA87868CB1633FCEF7E755C57E31E0B15CF9F93433AEF6FE6B66D45363DF58C6CF8C1BFE5E9C47F7B3D2A04B4ECA6A79EBE3DEB8ECFFBBFFC4529B579EBE0E4E0900C4EAEBFC3B7A584A219D5717BACF3922DEF10584E20';
wwv_flow_imp.g_varchar2_table(77) := 'CCC7088030F72EB1D54440AF12DD4E12C366F83F96EAACA9DE461B4FBFF15DC9BADCEBBFEEE18765D4C3C9DBCDB7512322D63DF4B0D52C67A623CE7FABCDA300319131CB83997454875D01ADDD48660409200022D8E9845C9D800E11E72CF7D127623119';
wwv_flow_imp.g_varchar2_table(78) := '70391956AFB971A9E5995939F5C2F3D60AFB57AF9675DFFF7EAB4D2D99EB7EE0FDD2EBB2E9D1A91D3B6AA9B229B6438F3D21F178C2B1EE6CB12815C75C3220508D40B8D31000E1EE5FA2AB81806E1B6BBBFD6F68CB5649F6F6D55063E34D0B674EC99593';
wwv_flow_imp.g_varchar2_table(79) := '27AC15AF7FDABE318EB5B043E686679E71C8B9967CC5F85570F1EB9A65F37E776EDC24A91EE7CD997484A7681178CDF38C9A21E04F0208007FF60B5EB581808E00D89A1DD8BA55E2998CCDA4E97933870E4AFEB2F3A37A33E64ABD67D3E686FBD1BB698B';
wwv_flow_imp.g_varchar2_table(80) := 'A44DDD4E1597F379B9FCDDD79DB25B921E8BC5A57FE3466B5B050480950F99B71208FB270440D87B98F83C1358705925DEBD664C62A994E7FA9A617875EA90B5DAD1BBEEB2E6AF24D35677C5B0BB3A757825D5AFBC6C4CA47FF316113355230E3F6E7DEC';
wwv_flow_imp.g_varchar2_table(81) := '508C6408849200022094DD4A50B512D0A1FF42D93E439C1E1FAFB5DA86DBE71772D63AFBD7ADB3E6AF24B37FADBD6E7D72E04AEA6F44D9CCE4A4C413CEEB00164AF62D9E1BE10375848540F8E3400084BF8F89D00301BD32D42D636DA69DABDAFFF4BFC2';
wwv_flow_imp.g_varchar2_table(82) := 'FCBCCD45E91C1CB4E6AF24333564AF3B37737525D537A46C66F35649580540490A4C0334843595049F000220F87D48040D20902D96C42600925DDD12EFEE6E404BF55751313EE65C0440BC2B5D7F032E25DDEACECF2F88FAE8524D53B33B86574932E63C';
wwv_flow_imp.g_varchar2_table(83) := '02903353150880A67641682A8F4220088028F43231BA12C82EDE22E63C0530B4759BC4BBBA5CEB69A6412C1E3394ED70CC0000100049444154D3DB316B139526DEE8E65677B95C12DB6E7C56C71B94194FA524B3CAF9414D7A27408E698006D1A69AA013';
wwv_flow_imp.g_varchar2_table(84) := '88073D00FC87C04A09E8FCFF82B932B4D533B07193C452ED1500128F4BCA4584945D46086C31BAE5955CEAEED23B24626EB53439DFB4DF3BB1D6DA48CE0815AB019910906820400044A39F89D24240AFFBF5CAD0622299B1712300DABB03A0FAD7E1320D';
wwv_flow_imp.g_varchar2_table(85) := '919BBEA4664D792D5CB2D7DDD5E63D129682EED960BF1530C708C0122ADE234E000110F12F00E18BE808806DFE3F1E8B49F7DAB5BE40D5E132023073C2BE49D04A82983979DC5ABC6BC0BE48505AF493D63B013A9DC59A9BD86B919B34E3630251710D01';
wwv_flow_imp.g_varchar2_table(86) := '10959E264E47026E270433AA2C1D83438EE55B99D16346226CED9D3F70C096BDA2BC0B07F65BCBF7B96CC2632DDCC0CCAE8D9B2566A64B9CAA2C95DD56333895241D02E122800008577F124D1D04DC5685A7578DB47D01E052587D5BB7594F6E57CF9D95';
wwv_flow_imp.g_varchar2_table(87) := 'EC91C66FC8333B754866CE9D5F72E38EF7B8B9E21E78D0FED0A03B0A352921393C2C89CE9463ED65A958EFF8702C4846440844274C044074FA9A481D08B809805E33A71C33273887E22D4DEE5C3729C35BEFB2B639F5E28BD6FC5A33F57A79EAC517ACC5';
wwv_flow_imp.g_varchar2_table(88) := 'FA47C7A473CB36AB4DAB32631D1D92191A12A71F9DF2E199004E74488F12010440947A9B58AB127015006BD749BCA7A76AD95627C6070664EC8927ADCD5E3D7F4E8E3FFB0DAB4D2D99C7BFF94D99BD70C1B9482C26634F3E25A27325E28F9FBEF1094747';
wwv_flow_imp.g_varchar2_table(89) := '74D1E782CB5D1F8E85C9083D812805880088526F136B55026E6B00323E5900B8E4FCD0E34F4A97E5C13C6A77FC8D37E4CCCE1D7AB8A2D7991D2FCA89B7DEB0D6D1D9DF2F6B3EF823569B5667F6E9A88D8322A9180590E74E80567709EDF9900002C0879D';
wwv_flow_imp.g_varchar2_table(90) := '824BAD23305F2C49C1E564D03DB1AE750E7968A9637C5CB67CF0875D2DA776BE2447BFF97533E36DCE78AED6B71A544CA923DFF8BA4CBDBCF3D68CDB3F99ABFF2DEFFF8024CCC8C4ED59EDFC9C310220D9557D1D80C6A67B01D44EA59D11D1766B0844AB';
wwv_flow_imp.g_varchar2_table(91) := '150440B4FA9B686F2350AC94A5A89784B7A52F7D4CC4E39274D9035FDAF033F2BDEF935E3335E1D6F4A9B7DE945D9FF898CCD5B0305017FCBDF3F18FCAE9B7DF74AB5EF4AE84B1BFF763AE76AD36E85ABF5E921D1D8ECDE68CE8D3B5008E066440200204';
wwv_flow_imp.g_varchar2_table(92) := '100011E864427426A0F7FF17CACED782999E5E892792CE15B42927313C2C77FDEDFF49BCFCCC9C3F2F6F7DE98BB2F7539F9073AFBD22F3A74E48713E6BAEF12B8B2F3DCE9E3C61F25E96BD9FFEB8BCFD675FB2CFF95F6F34DE9992BB7FEC7F9598CBDE04';
wwv_flow_imp.g_varchar2_table(93) := 'D7CD5BFA96181CB60A80A2E97304404BBB24108D45CD490440D47A9C786F21A027023D0DDE92B8EC43775F9F8819E6161FFEF4BFEFFD72F7DFF97BE2F567FAEC1939F4C2F3F2C6673F23AFFE97FF2C3B7FE7B7175F7AFCE6E73E63F25E90E933673D5517';
wwv_flow_imp.g_varchar2_table(94) := '8BC5E4AE0FFE90F47FEFF77BB26FB5512C999084E5CE8DA219F969B54FB40701BF1188FBCD21FC81402B09B89D083AD26973FEF7E73F93584752C67FFC1FC9C6362CC09B78FC4999F8897F22E2A395FF72DB4FB2C37937403300B0B803E46D45F8186902';
wwv_flow_imp.g_varchar2_table(95) := 'D10BDE9F7FD9A2D70F44DC2602BA2B9CADE98EFE7E9178CC66D2D63CDD9F60D3FFFE53B2FE7D3FD0123F62B1988C3FFA1EB9EB5FFE9C48C2DF7F3E9296E726E8A88F8A809640A31108F89480BFFF05FB141A6E858740D9CC82DBA2E9D4DBEDCC49CF66D3';
wwv_flow_imp.g_varchar2_table(96) := 'EEBC5867876CF9999FBD361F9F4834CD9D8439A16E3773FEF7FCFCBF13151E4D6BA84115ABBFB6AA5404D8F2C98B168128468B008862AF13F30D02BA08F0C6872A073A8F1CEF4E57C9F157929E9027FEC13F96477EF65F48AAD10FE53102A87BF5A83CFC';
wwv_flow_imp.g_varchar2_table(97) := 'D3FF974C9829078907E3CF46473A23B61FB7BEB795250F026120108C7FC961204D0CBE24A08B006D8E25F524E2F3A1EEE5FE0F9AA980277FF5D765EB0FFD88243ABB9667D575DCD9DB27DB7EF87F94277FE3B765E07BDF57571DED2AD461462C6C6D2300';
wwv_flow_imp.g_varchar2_table(98) := '6C74A29617CD781100D1EC77A2BE4EC0ED56B064DAFF57FFD743B9F1A61B05ADFFA73F23EFFD8DDF926D1FF8A0A4FB0724614E86B184FBF480DA245229E91D1B97BB3EF8C3F2E42FFE8A4CFED43F9384AE85B8D142300EE296BB003402048052E0156502';
wwv_flow_imp.g_varchar2_table(99) := '088028F73EB18BDB42B0440005C052B776ACDF20933FF3B3F2F4873F214FFDF2FF2FF7FEF83F9489279F92D5F73D20839BB648D7C888A4C7276470CB5659F3C083B2F6A967E4DE7FF813F2CC6FFEAE3CF19FFF48D6FDB37F2E9D1B372D5517B8F764C665';
wwv_flow_imp.g_varchar2_table(100) := '0AC0ADF30317310ED74B20AAE5100051ED79E25E2460A6B717DF9D7EE995B3535E60D263225D9BB7C8E8DFFF5FE4EEFFE7FF95077EF9D7E4D1DFFE5D79EF1F7D589EFEFD3F94477FF377E4FE5FFC55D9FEAFFF8D8CFEDDBF2F9DEBD60526349BA3099DBE';
wwv_flow_imp.g_varchar2_table(101) := 'B118945D16805A8A9205815010400084A21B09A259046296ED649BD526F5368640C28CDED846011800680CE7E0D712DD081000D1EDFBC847EEBC01F04D34F100DC0170D35B8E9613D0937F2CE6FC27AE627906C4F27A388640580938FFEB086BC4C40581';
wwv_flow_imp.g_varchar2_table(102) := '6504DCCE01F1AEEE65D61C068940E7E898D83671F2220083142FBED64720CAA5100051EE7D62772510EF4AB9DA60E04F02B10EDD0A38E6E89CDB1D208E05C980404808200042D29184D10402B198C43B110012D09F84DEFA68D9C699458001EDD886BA1D';
wwv_flow_imp.g_varchar2_table(103) := 'EDCA1000D1EE7FA2B71070BE76B41422CB370462A92E11EB1A00E10702912680008874F713BC8D403CD9212C14B311F2775EBCB35312A60F9DBC640D801399E8A4473D520440D4BF01C4EF4C405708EACBD9821C1F13A854CAAEDE21025C116110620208';
wwv_flow_imp.g_varchar2_table(104) := '8010772EA1B9138859C6F9CBA5A2C402F2E01BF748A36751C9E7A562FAD016B9A5FB6DC5C80B0501824000F01D882C01B73FFE1573F5AFAFC8020A78E0E585055111E714865BFF3B95231D0261218000084B4F12475308E85564532AA6D2A613A814CC08';
wwv_flow_imp.g_varchar2_table(105) := '80658C3F8602687A1FF8B9017C134100F02D883481984BF4E58579170BB2FD4AA070E99271CD5901C42466F2F91F02D1258000886EDF13B90702E5790480074CBE34295EB92CB6C73D5AB608F0653C38D54802D4A50410004A81576409B85D03220082FB';
wwv_flow_imp.g_varchar2_table(106) := 'D52865E7A4303BE318408C110047366444830002201AFD4C944E045C26824B8C003891F37D7A712E6BF53166CD2533CC0488ED1A0104C0350EFC8E2801B77F00E5DC4244C9043FECD2DC5CF083200208349180DBDFBF26364DD510683F81B8CB080002A0';
wwv_flow_imp.g_varchar2_table(107) := 'FD7D54AF07A57CCE5A3411670CC00A28B49904B6440001B04482F7481248B80880A2CB307224A1052468B7E91BB7BE0F4898B80981BA092000EA4647C13010703B0914B3F679E43030086B0C0597BE73EBFBB072897A5CC47F930002E0260B8E224820E9';
wwv_flow_imp.g_varchar2_table(108) := 'B2D56F716E56CA33B3112413FC90DDC45BC2F2A4C0E0474F04107027800070678445880974C4EDF3C0F94B174DF4CE9BC9984CFEF7298182116F36D7922E7D6F2B4B5E5009E0F772020880E534388E1C81B8CB1A80D95327442A0880C07D314C97E55D04';
wwv_flow_imp.g_varchar2_table(109) := '409C7D0002D7AD38DC5802F1C656476D10081681A4CB30F0C2E5AB522E16831514DE4A393B27C579E75B3863E6E41F8F012A6A0488F7560208805B79F0296204742158DC320A502814449F2A17312C810FB778FE9C144BCEC22D6E4EFE714BBF071E0001';
wwv_flow_imp.g_varchar2_table(110) := '40C0030104800748988497C08C9EE02D43FCB97249F267CF8417404823CBBD7B4CCAA592637425D3E797F379C77C32C24880986E278000B89D089F2343206B86F62FE6EC9BC5288CDCB9B3FAC62B4004E64F9E90A24BDF5E58C8890AC0008585AB106828';
wwv_flow_imp.g_varchar2_table(111) := '010440437152595008E81FFEC333B3922F975D5DCE99E1E48ACBC9C4B5120C5A4A60EEE449299BAB7C5BA3DAF7C766E764B6E03C55602B4F5EB008E0ED9D04100077322125E404AEE40B72622EEB7A8258C2306BAE262BA6CCD267DEFD4F60CE88362F5E';
wwv_flow_imp.g_varchar2_table(112) := 'EA54808A80AB662AC88B3D36100813010440987A93585C09E8B0BF9EFCF5EACFD5F8BAC1E50307448A85EB9F78F33B818A19D599AD61DD46B1525E14848C04F8BD6757E21F65AB11400054A3425A2809E855DE919939D13FF8B504A81BCA548A0C13D7C2';
wwv_flow_imp.g_varchar2_table(113) := 'AC9DB6E59919C9D7D85F05231A8ECCCEB226A09D1D47DB2D2780006839721A6C0701BDBA3B6986FD6B3DF9ABAF457332A91442B862BC5C11BD5AD618C3F42A5D9E9692E50E00A75875CD808E0EA95074B2213D9804F0BA3A010440752EA48688800EFBEB';
wwv_flow_imp.g_varchar2_table(114) := '3C6F2DC3FECBC3D71343E1D4A9E549813E5ED8BD4BA6FEC3AFCA6B3FFD7FC8AB3FF34FE5B039CE1DD81FE898963B9F3B7A442A2E0B0097DB2F3FD6EFC8F1D9ACCC19D1B73C9D630884910002208CBD4A4C3708E8D59C9EFCEBB9F25FAAA4620EAE3D13C0';
wwv_flow_imp.g_varchar2_table(115) := '1C04FCFFF9DDEFC8CBBFF0FFC9D46BAFC8958B1764E6C23939628E5FFD955F90DCBEBD018FEE9AFB0BC7DF954A1D2300D74A8B142B653932C374C0128FE0BF1381130104801319D2034F40AFFC4F9A617FBDAA5B49307A31397FFAB484611DC0892FFC89';
wwv_flow_imp.g_varchar2_table(116) := '14CB776E90939B9B9333DFF81BA994DC6F8B5C09CB56945D3875D2C471678CB5B4AD7707301D500B316C8348000110C45EC36757023A843B65AEE2BC9CFC63F1B87426128E759A9972993B69AE2AE7E71D6D0291512ECBF4D42147572F9F3C21A5C5A71F';
wwv_flow_imp.g_varchar2_table(117) := '3A9A042263CE88359BA31DE98CC4CC7F361BCDD3EFCEBBB3734C07288C00BF70DD990002C0990D390125A0C3FEC7CD3CAE5EC5B985D0DD95968D8F3F29135BB64ACCF260A073EFEC9272C00540A558B2CE8DCF9C3821E585608B9CB2117D5933B5E1D4EF';
wwv_flow_imp.g_varchar2_table(118) := 'DAC763776D97ED0F3C20DD998C93D98D74FD0E1D9D99E3EE801B44380813010440987A93586469D85FF7F077C3D1D1DD2D9B1F7D44568D8DC9D0E4A474F5F6381699CFE7A470F2B8637E2032CCDCB6EDCA77F16E87804F012CECDF2B0B963DFE33A6CF87';
wwv_flow_imp.g_varchar2_table(119) := 'C6C7A56FD366D9F8D0C392EAEA72ED3A5D1370726E7EF1BBE56A8C81CF08E08E8D0002C04687BC4011D0ED7D8F98AB351DBA75733C954AC9DD4F3C2599356B441F0A97CC6424DD3FE0584CEF04C81D3BE6984F863F08CCBCF5A62C5876F5CB0CF44BB2B3';
wwv_flow_imp.g_varchar2_table(120) := '53241E935ED3F7773DFD8C747498CF2EEEABA0D4EF960A4C1753B2211018020880C074158EDA08E8C95FAFD2F46ACD66A779DDE9B46C357FF8BB8706F5E3B5573C2E7D43C3D78E1D7ECF1C3E24E5D959875C92FD40607AEF2EEB16CF7D03839288DDF4B4';
wwv_flow_imp.g_varchar2_table(121) := '7B6040B63DF9A4E877E2666AF523FD6EBD6BA696744F89EA16A4FA8D00FED8092000EC7CC80D0001BD2AD33FCC7A95E6E6AE2E00DBFAF81392195C76F2BF5EE81641703D6DF9DB8577DE964A766E7912C73E2250999F972B67CE583DD213FEED063D2323';
wwv_flow_imp.g_varchar2_table(122) := 'B2E99147A533D57D7BD61D9FF53B767C6E4EE68B2BBBCBE08E8A4980401B082000DA009D261B474017FC79BDCFBFCBCCFF6E7FC25CED0D0D557520D5D3239D1D1D55F33471DE9CFC8B172EE8212F1F12284C1D968505E7C73B77F6F68ABEAAB9DEB37AB5';
wwv_flow_imp.g_varchar2_table(123) := '6C7FFA69D1A9A16AF9CBD3748A49EF30D13B4D96A773EC3702F8E34620EE66403E04FC4A40FF009F9A9B17FD83ECE663AA3B2D5B9E7EAFA407071C4D1389A4F4F6F539E6E74B65C91E9972CC27A38D042A22D93DBBA45876DEC7A0A7B74FE229E7457FDD';
wwv_flow_imp.g_varchar2_table(124) := 'E6BBB1F5A96724DDD3EB1A884E07E83E014C07B8A2C2C0C704E23EF60DD720E0484087FD8FCCCC8A0EC93A1A5DCF486532A257FE99FA13CB2F00001000494441547EE793BB9A26E231E9B1AC03D03FFA33E62AB332BFA0E6BCFC44A05291CBBBDF11DDB3';
wwv_flow_imp.g_varchar2_table(125) := 'C1C9AD1E33F2134B269CB217D3334383B2F951331D9076BF4570A154121D7DD277E1C7770470C89D0002C09D11163E23A0C3FE3AE7AFF768BBB9A6F77A6F7DE229E9327FD8DD6C35BFD7CC07C7E2CEFF2C2EBEF396946767D494978F0854F239993E72C4';
wwv_flow_imp.g_varchar2_table(126) := 'D1A3782C261923001C0D9665A48787E5EEA79F96AE546A596AF54315853A1DC04840753EA4FA9B80F35F3A7FFB8D771125A057FE27E7B29EAEFC75C1DF1633ECAFB77E79C5D56546001296DBC2662E5D92F2F425AFD561D722028533A765269B756CADD3';
wwv_flow_imp.g_varchar2_table(127) := '4CEFA47B7A1CF36FCFE83253419BCD744077AFFB7440C14C3BE874804E49DD5E0F9FDB458076BD10400078A1848D2F08E8C9FF88C7FBFCBBCD7CEF3D4F3D2D69CBE63ED5824A7476888E1A54CBD3B442B922F91301DF10480309D3AB2232BF7B97E4CD90';
wwv_flow_imp.g_varchar2_table(128) := 'BC53582973224F76763A65574DEF31A3465B1E7954BA32EEC241A7A28E982929A603AAA224D1A70410003EED18DCBA9540CEFC71D72B7F1D72BD35E7CE4F99DE5ED9F2F813D2D56F9FF3BFB3E4B5949E81816B07557EEB1CF3EC61E7FDF4AB1421A9D904';
wwv_flow_imp.g_varchar2_table(129) := '2A65B9BAEB2D6B2B7D666A4762B5FFB9D3E9802D4F98EF52B7FB2D823A25757C764EF4BB6A7586CCA613A0016F046AFF17E1AD5EAC20D03002E6024F8E9B61FFAC11016E95A6D219D96A86FDD3759EFCB57EDD232026313DACFABA3C75484ADC0E58954D';
wwv_flow_imp.g_varchar2_table(130) := '3B122BF9BC4C1F38E0D8742C16931E33AF6FE952C7B29A911918902D6634A9BBCF5D50EA77F4F4FCBC753322AD931704FC4020EE0727F001024E04F4E47F626ECED313D932BDFDB2FDE9672495493B55E7293D6D46103A930947DB8B870F4BD1CC393B1A';
wwv_flow_imp.g_varchar2_table(131) := '90D1520285A34764F6EA55C736131D1DD23564DFE5D1B1F0F58C8C11015B1F7E54BAFBDC45C0957C41744D807E77AF17E7ADA50468CC2B0104805752D8B585C0597335752997776D3B6DE6FC373DFEB874F5B92FDA72AB4CE77C3383D5370BD2B2BA1661';
wwv_flow_imp.g_varchar2_table(132) := 'F6ED37F59057BB0998B3ECE59D2FC942D9F9FE7F7D0050A2C6F9FF6A61750F0FC9E6471F93EE6E7781396D46252E5A3625AA563F69106835010440AB89D39E670297CD1FD1B31EEEB94F657AE5AEEF7B9FA45730ECBFDCA9983959F40CAF5A9E74C7F1A5';
wwv_flow_imp.g_varchar2_table(133) := 'DDBBA47489BB01EE00D3E204BDFDEFCCCB2F5987DC0746564B22D618C7328303B2ED191D65725F18782A3B2FFA1D6E4CCBD4E2950076DE092000BCB3C2B28504742195CEFBBB35D96DE6FCEF7AFA69E9EC74DEC2D7AD8E3BF2CDC9A27F7CFC8EE4E50917';
wwv_flow_imp.g_varchar2_table(134) := '0E1F92D2A993CB93386E0301DDFE77FAA2B3108B273B647074B4A19E75F5F5C9B6F7BCC7F5EE005D307ADA8880826574A2A18E5119046A248000A81118E6CD27604675E5BC193ED547F0DA5A8B2793B2E1C107A5BBC65BFD6C752EE5E91FF91ECBED5FFA';
wwv_flow_imp.g_varchar2_table(135) := 'C8D999B7DE5832E7BD1D04CA15997D7987D84EB03D03FDD2B9C2F9FF6AA1E9DD01EBCD772F1EB7FF09D56DAA752440BFD3D5EA21ADD104A8AF1602F66F6F2D35610B81061198291444E750DDAADBFCC823D23736E66656577E3C1E93556BD73A96D55BBE';
wwv_flow_imp.g_varchar2_table(136) := '2EEE31D300172F3ADA90D15C0295425ECEBCF6AAB591A135A312B32CE8B41676C91C30230B1B1F7AC4C54A16A70174DD88AB21061068310104408B81D39C3B81B366D8D4EDEA7FEDF6BB6568629D7B652BB0185CBB4EE289A4630DE70E4F49916900473E';
wwv_flow_imp.g_varchar2_table(137) := 'CDCEC84F1D92CBE7CF3936938CC5A5CF9CA41D0D1A9031BC7EBD8C6EDEE25AD3F98505EB3A05D70A30F04400A3DA0820006AE385759309E8A229BD97DAD6CCF0E8988C6DDF2EF5DED72D1E7F3AFBFB24DDD3E368BD90CF49966900473E4DCD30F3EA575F';
wwv_flow_imp.g_varchar2_table(138) := 'DE29B6EF4AFFD0A074F5F636D58D584C64DDBDF7C9E0987DCD88DE1AA8DFEDA63A43E510A8910002A0466098378F800EABEBA2295B0BC9EE8C4CDEFF80B8CDBDDAEAA8256F6862C26A7E69DF5E295D386FB521B3F1042AF9BC9CFFEEEBD68A072727C5F6';
wwv_flow_imp.g_varchar2_table(139) := '60276BE11A32E3668A61F2A18724914C5A4B9D996714C00A68C59954502B010440ADC4B06F1A814BB99CE8A2295B03139B374B671316FD39B5D9BF7AB57476A69CB2E5C2D1235238CEB3011C0135296371F5BF6533A644B2437A47ED57E58D74ADABBB5B';
wwv_flow_imp.g_varchar2_table(140) := 'D66EDD66AD52172B7AD9D3C25A099910682001044003615255FD04F4212AE71772D60ABA32195965E65CAD460DCEEC1A18903EDD4656AAFFCCCDCFCBD5EFBC523D93D4E61030C3FF575E7B5972E6DDA9813ED36F1DDD5D4ED94D491FD9BA553A52F636CF';
wwv_flow_imp.g_varchar2_table(141) := '2D2C58EF5A688A6311A994306B278000A89D19259A40603A9777FDC33879EFFD924C7536A175E72A75AA6170748DA3812E56BC3C35C5A6408E841A9F513127D1B3AFBD6A5D54373C36D6EC25227704963053006BB7DF7547FAF204460196D3E0B8DD0410';
wwv_flow_imp.g_varchar2_table(142) := '00EDEE01DA5F2470B550587C77FAD53730287D2EF3F14E65579ADEB37A54241613A79F8B278E4BD14C0538E593DE5802F9A9C372E1F419C74A3BD3E9A6AFFE776A7CD5DA49E977D97760D6E5BBEE5437E93602E4D5430001500F35CA3494805E15E91480';
wwv_flow_imp.g_varchar2_table(143) := '53A5B1584CC6CDF06AC2F91CEC54B421E91DE68432B06A95635DD9B9AC4CBFF4BC48C9793F7AC7C2ADCC88275AD95A53DAAA148B72D9B02E569C59F7AF1A918E26AFFE770A2E6E46A846376E72CA5E4C2F942BAE6B5D160DF9058126134000341930D5BB';
wwv_flow_imp.g_varchar2_table(144) := '13C8164B56A3545FBFF4AE5E63B56966A6D11F3232B9DEB109DDF2F5D4AE5D523C7ECCD1C617199693A62FFCF3E044F9D24539FEED67AD96036BCC888DD5A2B9993D66FA21954A39365230FD3057283AE693513B014AD4470001501F374A3588806E913A';
wwv_flow_imp.g_varchar2_table(145) := '57B40FFF0F0E0D895E5935A8C9BAAAE91B1B974ECB02AF4BE7CFC9DCAB2FD75577CB0A559476CB5A6B4A43575E784EAEE49C9F0ED9D599928C65D166539CBAADD24447870CAF597D5BEACD8FBA6E4477BBBC99C21104DA4320DE9E66691502D70814CB65';
wwv_flow_imp.g_varchar2_table(146) := '71BB1AEAB50CBF5FABA5F9BF939D1DD2B76AD8DAD0692300CA57AE5A6DC8AC9F40796E4E4E1801A0232E4EB50C4E18A1D6DDED94DD92741D311AD05B10F5C0A1C5393395117C39E6105CCB9369B05E02F17A0B520E028D20A0F7FDCF5BE6CE3B1309E91E';
wwv_flow_imp.g_varchar2_table(147) := '186C44532BAE63789D7D6399F3274EC8DCCE1757DC0E155427B0F0FA6B72E9F889EA99D753872737D8D66B5EB76AFE5BF7C88824CD77D7A9255D07A01B5F39E5930E8156104000B482326D381228981100DB155D6670C80CBDA71CCBB732A367D588F40F';
wwv_flow_imp.g_varchar2_table(148) := '3B2F06CCE5F37276C70B52C9DBA7345AE97358DA2ACF65E5ECB7BE2EB6C57F193355941E1EF245C8C9544ABA2CDB48EB77BE6011BEBE0822204EE066FD041000F5B3A364030814CBF681D05E33FC1F4FDAB7586D801B9EAAD06980119715DE67A6A624FF';
wwv_flow_imp.g_varchar2_table(149) := 'F69B9EEAC3C83B81DC9E5D727CD72EC702B1584CC6366C9498A345EB33D23DBDD6466D62C65A904C0834880002A04120A9A63E02D63F82E68F7AAABF5F241EABAFF22694D2A7CB25BB9C777B5BC866E5E2B3DF10B1EB9A267816DE2A75E39FE9179FB3DE';
wwv_flow_imp.g_varchar2_table(150) := '3AD73B342C436B9BFB74C85A09A77A7AAC459802B0E2F19889D94A08200056428FB22B2650B28C00E8693FD9D1B9E2361A594132999089ADF6DDDE4EEDD923F97D7B1AD96CA4EB2A1C3B2AC776EEB03218596FE6FE4DDF588D5A9C997019B94200B4B843';
wwv_flow_imp.g_varchar2_table(151) := '68EE0E0208803B9090D04A0245DBAD69660420DED1D14A773CB5B56AC30649A7338EB697AF5C96CBE68AD5D1808C9A085C7965A7CC979CF78AE8CE64A47FB4BDF7FE570B486F07AC96BE9496670DC0128ABADF29B83202088095F1A3F40A09E83DD1B62A';
wwv_flow_imp.g_varchar2_table(152) := 'DCAEA26C659B9597EC48CAF03AFB70F3B937DE90E249FB8AF566F917A67A8BA74ECA89977758F7FD1FDDB4593ABAFCB1507439FB64A77DF4AA5871DECD70793D1C43A059041000CD224BBD9E08588741CD0880DB5594A7469A60346CE69B758B60A7AA2F';
wwv_flow_imp.g_varchar2_table(153) := '9E3B2B733B5F72CA26DD2381F9EFBC2A17CF38EFFB9F305344C31B367AACADB56649337A95EAEA766CB460A6BF0A6544802320D70C0C564A0001B0528294AF9B80AE93D3975305715DD31D8F3B65B7353DD5DF27631B9CF77CD73FEC275F7C5E74015B5B';
wwv_flow_imp.g_varchar2_table(154) := '1D0D70E32523A24EBDF0BC358291B56B25614664AC466DCA8C2592D2691999D0D12FAB006E93DF341B1D02F1E8844AA47E2350B1CDFF1B676309F3F534A300E6D097FF8F6CDC20B1982E55ACEEDEB9132764F6AFBE5A3D93545702732FEF945353871DED';
wwv_flow_imp.g_varchar2_table(155) := '3A53DDB2C60CFF3B1AB439434700E28984A3172A00F4E56840869500992B27105F7915D40081681248A65232B26ED231F8A219DE3DFEADAF4BC93284ED5838E219BA7EE2E8D7BF26B62BE4A1F131E93223317E45A5B78B56C45920EA2E9815BF3A8F5F91';
wwv_flow_imp.g_varchar2_table(156) := '2080008844371364B308ACD6C7145BA629CE9C3A2597BEC62840ADFCAF3CF7AC5C30EC6CE586CDF0BF2DBFDD7931F3BD88C59C0540D99CFD5D06C1DA1D828FDBC7B54610400034822275449640BABF5F06869C1F12A443BC47BFFDAC148F1C892CA35A03';
wwv_flow_imp.g_varchar2_table(157) := '2F1C3A28479EFDA675E5FFC8C444DB9FFA576B5CD843C06F0410007EEB11FC091401BDBE1BDDBCC5EAF3D5AB57E5FC57BE6CB521F31A814A3E2F97CCD0FFE58B17AF2538FC5EB379ABE815B64336C9212740788D218000680C476A893081CC9A3532303A';
wwv_flow_imp.g_varchar2_table(158) := 'E648A0221539F2E2F392DFB3DBD1868C6B0472FBF6CAD4F3CF5DFBE0F0BBDF8CB864869D475D1C8A910C0108DC460001701B103E42A05602B16442D66DDE2C12D3F100A9FA932D14E4CC173F5F358FC46B042AD9AC9CFDABAFC85C2E772DA1CA6F5D593F';
wwv_flow_imp.g_varchar2_table(159) := '71EFBD22CEA8859FB01320BE46114000348A24F5449A407A64B5ACB1DC11A0704EBCFDB6CCBFFA8A1EF2AA4260E1ED37E5DDEF7CA74ACECDA4D1C9F5D23332723381230840A06E020880BAD1511002CB08C463327ECF3D92B26CFF9A2D16E5C49F9A5100';
wwv_flow_imp.g_varchar2_table(160) := '5DFEBDAC288722E52B57E4DD3FFD13C9958A8E383ABABA6464E3462EFE1D09452383281B4720DEB8AAA80902D126D0994ECBDA2DF60581C70F1D94B96F7D3DDAA0AA449F7DFD353939355525E766D2BAED774B675FDFCD048E20008115114000AC081F85';
wwv_flow_imp.g_varchar2_table(161) := '21702B81C14D9B25D3D77F6BE2B24FE54A45A6BEF079A9CC2F2C4B8DF6A16EF9FBEE9FFDA9942D0FC7E91B183057FFCE5B2F479B6094A227D64612400034922675459E40C24C014CDE779F19A6765EA576F6DC5999F9ABBF883CAB2500BAE9CF59CBA63F';
wwv_flow_imp.g_varchar2_table(162) := 'F17842D6DDC3C2BF255EBC43A0510410008D22493D10B84EA06FCDA8AC593F79FD53F5B7035FFA8294CE9CAE9E19A154DDF4E7E057BF22A5B2F353F1D68C8F4B667434425408D58900E98D258000682C4F6A838098CB7F5963E6AB9371E77F5E97E7B272';
wwv_flow_imp.g_varchar2_table(163) := 'F40F7E5FCCB8B744F5A76C181CFFF84764E6EA154704898E4E19BDFB1E45EA6843060420501F01E7BF50F5D547290840C010E8CA646462D36673E4FCFFD15DEF447A2AE0F25FFE851CDDBDDB1990C959B7FD2EE9ECED3147FC0F0108349A0002A0D144A9';
wwv_flow_imp.g_varchar2_table(164) := '0F02D709ACDEBA4D32BDCE0B022B5291FD9FF994148E1DBB5E223A6FF9BD7BE4D057FFC20C80380FFDF7A4D3B26AFD46E1070210680E01044073B8522B0424DEDD2513DBB69AE16BE7058197B35939F9E13F964ABE10196295850539F2F10FCB55CBD0BF';
wwv_flow_imp.g_varchar2_table(165) := 'C4623271EF7D92E8EC880C1702B51320B7F10410008D674A8D10B84160607C42568F8DDDF85CEDE088990AB812A1BB022E7DE90B72FCC0816A286EA48D3369FAF800001000494441548E8F4BDFC4C48DCF1C4000028D278000683C536A84C00D02B18EA4';
wwv_flow_imp.g_varchar2_table(166) := 'F4B8AC602F552AF2F6273F2EF983F693E28D4A037C903362E7D0D7FE52C4C46C0BA377D52A895B1651DACA92174602C4D40C02F166544A9D1080C0320289E4B20FD50FF3A5921CFDD87F137D204E758BE0A7EAE647531FF990CCCCCCB806538AF1A7C915';
wwv_flow_imp.g_varchar2_table(167) := '120610582101FE95AD1020C521E04440B7FC3FBE678F1C7EFD3527935BD24FECDD2B97FEE6AFCCD5F12DC9A1F970FEF39F96D3C78E7A8AE7C85B6FCA89DDBBA5A2103D95C028CC0488AD39041000CDE14AAD1127502A95E5D81BDF9553FBF799137AC513';
wwv_flow_imp.g_varchar2_table(168) := '8DB21916DFF7E94F4AFE8029E3A944708C727B76CBFEBFFE9A942D1BFE2C8FA662589C3CB05F8EBDF3B69422B4407239038E21D06C0208806613A6FEC81128168A72F0E59D72EEE811CF27FF2548F3C5A21CF9D4C7A53C33BB9414F8771DFADFFF07BF27';
wwv_flow_imp.g_varchar2_table(169) := 'B985F9DA623122E0ECE14372F03BAF492197AFAD2CD621224028CD228000681659EA8D2481B9E9CBB2FBDBCFCA95B367EA8EFFF8AE77E4FC57BF2C1286E16F13C3A94F7E54CE9D3A59378F2B674ECBBE179F97EC95AB75D741410840E04E0208803B9990';
wwv_flow_imp.g_varchar2_table(170) := '0281BA08CC5EBA24075E79591666567EA2DAF3279F93991D2FD4E5879F0A5DFDC6D7E4E0D7FF7AC52E65AF5C91FD3B5F92ABE7CEADB82E2A081601BC6D1E010440F3D8527384085C387E42F6BCF0BCE4B3730D895A6F0D7CEBBFFE912CEC7EA721F5B5A3';
wwv_flow_imp.g_varchar2_table(171) := '92DC8103F2F6C73E224533ADD188F6F3D9AC11013BE5C2C9538DA88E3A201079020880C87F0500B01202669A5ACEEEDB2B53AFBF269552C95355C3A9948C76774BBFCB2E773A92B0FF437F2C05CBA3723D35D806A3D2E5CBB2E7777E4316E6EDF3FEC958';
wwv_flow_imp.g_varchar2_table(172) := '7C91C56067A7272FCBA5A24C995196D3FBF64BC94C2F782A84518009E07A330920009A4997BA434DA05C28CABB6FBF25C7F6EE958A87D5ED3189C9EAAE2E599B49CB1ADD26389D163D01DA209D3F76544E7CE69352F670EFBCAD9E56E655E617E4D0EFFE';
wwv_flow_imp.g_varchar2_table(173) := 'A65C7419AEEF88C765735FCF228B25265EFCD46728BCBB67979CDCF54EC34617BCB48B0D04C246000110B61E259E9610C8E949EEF5EFC899C387446F59736B341E8BC9644F5AC6D2DD374CF5043891E916CDBB9158E560EAA517E5DC97BF2495060DA557';
wwv_flow_imp.g_varchar2_table(174) := '69A27149A5B29CFEF4C7E4F83BEE53171346007525128B6D2B031D1559DF9371E5B158C0FC3A7DE8A01C7EED35291821663EF27F08091052730920009ACB97DA4348607E76560EED7851A63DAE6CEF3457BA1BCC896DA0CA30B7A6AD325302364C7AC5BB';
wwv_flow_imp.g_varchar2_table(175) := 'FB8B5F90D91D2FD9CCDA9F5711B9FCDCB764EF5FFEA5AB2F236624A4DA1488F2A845045C3E7D4AF6BFF882E82241D746318000046E218000B805071F20602770F5C205D9FDED6FCBEC952B76C3EBB97A85BBA9B7477A3B9C9F6A376A46056CF95A958A80';
wwv_flow_imp.g_varchar2_table(176) := 'B73FFCC7B26086BDF5B31F5F0BFBF6C85BFFF50FCD8888F3237ED5EFB4B9EA5F3E12A269CB5F7D86D5B6BE5E49C5AF8D0E2CCFAB763C377D49F6BFFA8ACCB84C39542B4B9A9F09E05BB30920009A4D98FA4343E0FC49BDDA7C514AF99CA798F4A4BE454F';
wwv_flow_imp.g_varchar2_table(177) := '64E684672B103399EB3269D713DEFCD5ABB2FB8FFF8B144F9C3025FCF57F697A5ADEFA8FBF29859C9D8DAE799830B16ACCB608528699AE0FA8364A50AD5C7E6646F6BDF2B25C0AE082C96AF190068156104000B482326D049A80AEF43FB57FBF4CBDFAB2';
wwv_flow_imp.g_varchar2_table(178) := '94CBDE56FAEB896BA3B9F24F98B97F2FC1EB7A80D17497EBFCF7F489E332F5C98F4AD9479BE294B35939F8BBBF2533972EBA86BABA3B25E9A4FBC391B42265B22E9311CF7708140A72D08880F3070F6A715E012780FBCD27106F7E13B40081E01228158A';
wwv_flow_imp.g_varchar2_table(179) := '8BFBD11FDFBD4BCCD8B6A740C6BABB65434F8FB85DE5DE5E99CE7FAF3173E3B7A7DFFEF95D33DC7DFA4B7F22957C8DDBE37A1423B7B767FBAC3E9CFAECA7E48487A909BDFD51E7FE6DF5DD9E97303E4FF66464DC4C93C4BC10356A6DCAF872ECCD37A4E4';
wwv_flow_imp.g_varchar2_table(180) := 'E1CE8CDBDBE33304A244000110A5DE26D69A0814CC09F6F01BAFCBD943DEAE2875785B6F675BDDDD55533BCB8D5775A5ACEB05966CF7FDF997E5CC178D085858584A727F8FC5A5E26265CEB72E1637B32BF3F372CEF8B0FFAB5FB999E870943157FD3AF4';
wwv_flow_imp.g_varchar2_table(181) := 'EF90ED9AACC261B227ED7ADBE4624546049C999A9223AFBF2E7923E016D3F8153002B8DB0A0208805650A68DC01158989D95BDCF3F27D31EE7DBF5E4BFCE9CA0F42A7725C1EAED7093E68A5787BF6DF5E8A2C0DD9FFFAC4CFDFE7F92E2E953225E36C531';
wwv_flow_imp.g_varchar2_table(182) := '67F762D13E85113373EFB67617F3CC95B5CEF91FFEBDDF95778C0F958A7DD19F2EE65BE761DE7FB16ECB2F1D21D13B04B43E8BD98DAC8BC7DF9583CF3F2FB9D9B91B691C400002370920006EB2E008028B04AE9C3D2BFB76BC24BAE86E31C1E5975EDD6E';
wwv_flow_imp.g_varchar2_table(183) := 'EDEF155DBDEE62EA293B694ED49366EE5BC5805B81233B5E949DFFE6E7E4E4E73E2597771A9F8F1E91E2952B52989EBEF12A5E3FAE987A172C4FE4D3F50D7923104A737337CA2ED5933F7F4EB2870FC9F44B2FC8B18F7F445EFA57FFB71C7D79A79B7B66';
wwv_flow_imp.g_varchar2_table(184) := 'D03EB6B8F1912EEA7335F660D0D391946D86B5D77504B357A665AFF1F9EA45F7F5091E9AC7A4450468A635041000ADE14C2B0120A0C3E3D3A74EC9E1D7BF63AE1A673D79AC0BD4F4AA54EFF5F754C0A3919EE826CCBCB717F3DCCC8CECFD93CFC9777EEB';
wwv_flow_imp.g_varchar2_table(185) := 'D7CD89F95FC8B7FFC93F96E7FECF9FBCF1FAF6F5E36FFDD88F9A29008DB27AADE54241769A13FBB33FF1E337CA2ED5F3FC4FFF94ECF8D7FF525EFF8FBF2907FFFCCF246F448678F81935D3211A8B0753CF262A8CF4D64A5D68E9A550CE089A8346D05D3A';
wwv_flow_imp.g_varchar2_table(186) := '75DAC4EFA5043610880601044034FA99285D08E869F1EC810372C05CD5163CCEABEB70FF3A0FC3F52E4D3B660FA552AECF0B10A71F330FBEB86871F9BB936DB5F4E5E5F4B89A8D4B9A0ED9AF643D84AD7A5D1CA80B2DDD36515AAAA368C4CDC15776CAD9';
wwv_flow_imp.g_varchar2_table(187) := '830711014B507CFB8E63AD228000681569DAF12D81A2993FD70563C776B96F5FAB41C4CCC0B65EF5EB82BF982634F1B5D64C0578BDD26DA21B3557AD7B20E8CAFD9A0BD6584017168E76777B2B6584CCBBA68F0FBFF9A6787D7093B78AB1824030092000';
wwv_flow_imp.g_varchar2_table(188) := '82D96F78DD2002F942498EBEFA8AE84377BC54A9C3CF933D69D1AB5B2FF62BB5D1F500E3E9B4A73B0356DA56A3CAEBFCBC2EFA735BC8D8A8F6F4C14AFAF2525FC588808B5387E5D01B6F48295FE36D945E1AC066C504A8A07504E2AD6B8A9620E02F02F3';
wwv_flow_imp.g_varchar2_table(189) := 'B3B3B2EFB967E5A2C73DFD75D859E79E5B75F25FA2A5EB0BF45902411809D03511CAA85527FF25463A0AA0BB2E2AABA534DBFBA5778FC99E175F94FCFCBCCD8C3C08849A000220D4DD4B704E04AE9E3F2FFB76EC90F9ABDEF7F4DFDCDB2BBAE2DFA9CE66';
wwv_flow_imp.g_varchar2_table(190) := 'A62F8E3C98E9001D565721D2CCB6EAA95B6F83D40D90D666D2D22EFFB46F74F7459D7EF01243F6F2B4EC79F659C95EBCE4C51C9B9610A09156124000B492366DF982C0A5D367E4E0ABAF4A7E76C6933F7A7B9F5E5D7627139EEC9B65A4224037C4D1C56F';
wwv_flow_imp.g_varchar2_table(191) := 'FA409D66B5536BBD7AE2D53511BAE04F7DACB57C23EDF5E14B3AFDE05504E416E665CFCE9D72F9CC9946BA415D10080401044020BA09271B45E0CCE14372E8E51D52CC79DB416F755797E8C9AD5D57B5D5E2D6DBEAB6F6F7C95DE6A5273B5D09AF2761BD';
wwv_flow_imp.g_varchar2_table(192) := '0A8F49AC5A9186A4C54CDD3AB4AF27576D53DBDE6E7C5071A43E35A4910654A23EEA4880F69D97EA4AF905D9BFE325393B35B578E3849732D8348700B5B6960002A0B5BC69AD4D04CAC5921C7FF34D79F7EDB7CD1F79BDE9CFEE885EC9EABCF268BADBF5';
wwv_flow_imp.g_varchar2_table(193) := '013DF69A9A97AB57BB7AABE098F151458A3E3D4F5F7AF2D35182A5974E5D689ADEB6A827719B477A625761A1F3F84BE5F55DCB6B9ABEF4C4AF6D6ADB8DDAE0C7E6533D79315348FB4EA7246246B8988FAEFF1F7DF30D39B96797148B45575B0C20100602';
wwv_flow_imp.g_varchar2_table(194) := '088030F42231580914733939F8DDEFC8A9A9C39E4EFE7AB5BF369D165D591EB3D6EC8F4C152B7AD5AB8240470274CA42170C2EBDF4EA5CD3349E54C2F99FBCD6A3C3F85A8F5EE52F95D7772DAFF5689EB6A5B6FE88DED90BED3B153D7AD786577F4FEEDF';
wwv_flow_imp.g_varchar2_table(195) := '2F478D482CE60BCE1593D3240254DB6A02CE7F0D5AED09ED41A00904B2D9AC1CD8B1532E7BDCD35FF799D72BE6C1546713BC696F957A12D497CD8B52C57D74C456DE8F797AD7C696DE5EF17A87C0C5A34764FFCE1DB230EF6D9AC88F31E31304BC104000';
wwv_flow_imp.g_varchar2_table(196) := '78A1844DE008E8696CE6C20539F0ECB76466DADB3EF03DC9A46CEAEB91762FF66B166CBD22D697ADFE72080580C6AB7DAAD317DD5E1E76640ACC5E34DF9D175F107D2E84F9C8FF2D204013AD278000683D735A6C328152B92C678E1D957DE62A2E6786FF';
wwv_flow_imp.g_varchar2_table(197) := 'BD34A743DC9BFBBC5F257AA9131B7F11489993BFF671DA083D2F9ECDCF5C9503AFBD26A70F1E9472C9FEC4432FF5610301BF114000F8AD47F0E7260173351A77BB64BD692D2573D97F657A5AF6BEF082BCFBFAEBA20FB75996ED78A8B7D6E92237470332';
wwv_flow_imp.g_varchar2_table(198) := '424340D777685FABE0F31254399F9377DF795BF4E990572E4D2F7EC7BC94531B1D4DD19D07F598971B01F2DB410001D00EEAB4E98940A554928A8715DCE58AC8ECE5CB72E4B557659F19F29F33C3B79E1A3046BAB18EBECC21FF4784806EAFAC2240EFF2';
wwv_flow_imp.g_varchar2_table(199) := '88C7BC29CC99F3E764FF8BCFCBB137BE2B735767CCF7D21D963E80A852E28E02775258B48B0002A05DE469D79540D99CD967CE9C96E2CC8C946666A56CDEF5959BBE2C57CE9D9333478EC8915DBB648F39F1EFDDF1925C3C71DCB5CE25035DC9AE2701BD';
wwv_flow_imp.g_varchar2_table(200) := 'FA5F4AE33D5A04F4AE08BD7D524705BC445E2916E5FCD1236634E045D9BD73A71CD9BD47CE99A9A62B67CE4AC108D0F2ECDCB5EFE85C564AF982CC9AEFE38239F65277D46D88BF3D041000EDE14EAB1E0854CC75D6613307BBF7B96FCBFEE79E957DE67D';
wwv_flow_imp.g_varchar2_table(201) := 'CFB79F953DE6F8C04B2F2E5E8D9D3BB05FE6CC1FDAF282F715DBBA8B9EFEE1F73A0CECC1554C024A40BF032A04BD2E0ED4308BD9ACCC9D3E25E7F6EF157D8AE4819D2FC92EFD5E7EFB5B8BDFD17DCF7E53F6FEF55F1981B04B0A051E38A4CC78F9930002';
wwv_flow_imp.g_varchar2_table(202) := 'C09FFD8257D709942B65C9E6F33273FD35572848BE5C9672C58CFB5FB7A9E54D17806DE8ED69DB9EFEB5F88A6D6B08E8DE092A085518D6D3A27E17F53B3977FD3BAADF55FD9E6A7A3DF545AF0C11B78B0002A05DE469B7A50474AE57E77C379B93BF0EFF';
wwv_flow_imp.g_varchar2_table(203) := 'B7B4711AF33D81A53B0474FB60FDAEF8DE611C8440030820001A00912AEA23108BC544EABC92AFA545DDBD6E634FCFE2CE7E51FEE31E8B19DE167071892DFE67310975967E37748B63DDEA5837846A76B0BAF6201E6B762BFEAF1F0FDB4720DEBEA66919';
wwv_flow_imp.g_varchar2_table(204) := '02CD251033A733BDA2DBDAD72BBA8D6D735BF37FED3117173BCCD928615E2E66A1CF5EDC39B0BF5746BA52E61BE446AD7E1CA9445C9271FE040B3F6D23C0B7AF6DE86958FFB4A6128D7FC4AE0EF1EB70FFBD83FDA2577471972BDF28F54432AED4AB47DC';
wwv_flow_imp.g_varchar2_table(205) := '9D4C480727A445387AABE0783A2D770FF4893E20499FB4B898D1C05F29150091FF6E36102855D54C00015033320A3492407F6767439EB61733D76A3AD4AFB7F52D0DF7EB106B237D0D435D7A755B2D8EB83911AD4A75198AD572A39BA682682293960DBD';
wwv_flow_imp.g_varchar2_table(206) := '19194EA51605927ED71A4164B033D590EF7E237CA18E68128847336CA2F60B017DD2DC642623834608E8BCABFE71757B25CCC9AAD35CA9EADEFD7A75A673B67799215B7D8CE6C334D00000088949444154AD6EEAA357B27E89CF6F7EA800D015EF43A94E';
wwv_flow_imp.g_varchar2_table(207) := '492793A2CC354D4553B71901F09BBF7EF147EF14D0470BDF3DD02FFA5DD36315049AAEDF4515506EDF5BB5B9C1BBB787692911F14BFF46D50F0440547BDE47712F8A809E8C6C37C3AD0F0C0D88DBEBBEC1013334DB2FBAAFBB5E9D0DA552924A247C1491';
wwv_flow_imp.g_varchar2_table(208) := 'BF5DD113FE3A23BA746D84325741C01A096F7D163366FA5DD393BF8A802D7DBD8BDFC5FBCD77D2ED7BAB364BBC75FF015315FF43A0AD0410006DC54FE310800004A24A80B8DB4D0001D0EE1EA07D084000021080401B082000DA009D2621000108449D00';
wwv_flow_imp.g_varchar2_table(209) := 'F1B79F0002A0FD7D80071080000420008196134000B41C390D42000210883A01E2F7030104801F7A011F200001084000022D2680006831709A83000420107502C4EF0F0208007FF4035E400002108000045A4A0001D052DC340601084020EA0488DF2F04';
wwv_flow_imp.g_varchar2_table(210) := '10007EE909FC80000420000108B4900002A085B0690A02108040D40910BF7F082000FCD31778020108400002106819010440CB50D31004200081A813207E3F114000F8A937F005021080000420D0220208801681A61908400002512740FCFE228000F057';
wwv_flow_imp.g_varchar2_table(211) := '7FE00D042000010840A0250410002DC14C2310800004A24E80F8FD460001E0B71EC11F084000021080400B0820005A00992620000108449D00F1FB8F0002C07F7D824710800004200081A6134000341D310D40000210883A01E2F7230104801F7B059F20';
wwv_flow_imp.g_varchar2_table(212) := '0001084000024D268000683260AA87000420107502C4EF4F0208007FF60B5E410002108000049A4A0001D054BC540E01084020EA0488DFAF0410007EED19FC8200042000010834910002A08970A91A02108040D40910BF7F092000FCDB37780601084000';
wwv_flow_imp.g_varchar2_table(213) := '0210681A010440D3D0523104200081A813207E3F134000F8B977F00D021080000420D0240208802681A55A08400002512740FCFE268000F077FFE01D042000010840A0290410004DC14AA510800004A24E80F8FD4E0001E0F71EC23F0840000210804013';
wwv_flow_imp.g_varchar2_table(214) := '0820009A00952A21000108449D00F1FB9F0002C0FF7D84871080000420008186134000341C291542000210883A01E20F02010440107A091F210001084000020D268000683050AA83000420107502C41F0C02088060F4135E420002108000041A4A0001D0';
wwv_flow_imp.g_varchar2_table(215) := '509C540601084020EA04883F2804100041E929FC8400042000010834900002A08130A90A02108040D409107F7008200082D357780A0108400002106818010440C350521104200081A81320FE2011400004A9B7F015021080000420D0200208800681A41A';
wwv_flow_imp.g_varchar2_table(216) := '08400002512740FCC122800008567FE12D042000010840A0210410000DC1482510800004A24E80F88346000110B41EC35F08400002108040030820001A00912A20000108449D00F1078F000220787D86C71080000420008115134000AC18211540000210';
wwv_flow_imp.g_varchar2_table(217) := '883A01E20F22010440107B0D9F210001084000022B2480005821408A43000210883A01E20F2601044030FB0DAF210001084000022B22800058113E0A43000210883A01E20F2A010440507B0EBF210001084000022B20800058013C8A42000210883A01E2';
wwv_flow_imp.g_varchar2_table(218) := '0F2E01044070FB0ECF2100010840000275134000D48D8E8210800004A24E80F8834C000110E4DEC377084000021080409D0410007582A31804200081A81320FE6013400004BBFFF01E02108000042050170104405DD8280401084020EA04883FE8041000';
wwv_flow_imp.g_varchar2_table(219) := '41EF41FC87000420000108D44100015007348A40000210883A01E20F3E010440F0FB90082000010840000235134000D48C8C0210800004A24E80F8C340000110865E2406084000021080408D0410003502C31C02108040D409107F38082000C2D18F4401';
wwv_flow_imp.g_varchar2_table(220) := '010840000210A8890002A0265C1843000210883A01E20F0B010440587A92382000010840000235104000D4000B5308400002512740FCE1218000084F5F1209042000010840C03301048067541842000210883A01E20F13010440987A9358200001084000';
wwv_flow_imp.g_varchar2_table(221) := '021E0920003C82C20C02108040D409107FB8082000C2D59F4403010840000210F0440001E009134610800004A24E80F8C346000110B61E251E08400002108080070208000F903081000420107502C41F3E020880F0F52911410002108000045C0920005C';
wwv_flow_imp.g_varchar2_table(222) := '11610001084020EA04883F8C04100061EC556282000420000108B8104000B800221B02108040D409107F38092000C2D9AF4405010840000210B012400058F1900901084020EA04883FAC04100061ED59E282000420000108580820002C70C88200042010';
wwv_flow_imp.g_varchar2_table(223) := '7502C41F5E020880F0F62D91410002108000041C0920001CD1900101084020EA04883FCC04100061EE5D6283000420000108381040003880211902108040D409107FB8092000C2DDBF4407010840000210A84A000150150B8910800004A24E80F8C34E00';
wwv_flow_imp.g_varchar2_table(224) := '0110F61E263E08400002108040150208802A504882000420107502C41F7E020880F0F7311142000210800004EE208000B803090910800004A24E80F8A340000110855E2646084000021080C06D041000B701E12304200081A81320FE6810400044A39F89';
wwv_flow_imp.g_varchar2_table(225) := '12021080000420700B0104C02D38F80001084020EA04883F2A04100051E969E2840004200001082C2380005806834308400002512740FCD1218000884E5F1329042000010840E0060104C00D141C40000210883A01E28F12010440947A9B582100010840';
wwv_flow_imp.g_varchar2_table(226) := '0002D7092000AE83E00D02108040D409107FB4082000A2D5DF440B0108400002105824800058C4C02F08400002512740FC51238000885A8F132F042000010840C01040001808FC0F01084020EA04883F7A041000D1EB7322860004200001080802802F01';
wwv_flow_imp.g_varchar2_table(227) := '04200081C813004014092000A2D8EBC40C01084000029127800088FC570000108040D409107F34092000A2D9EF440D01084000021127800088F81780F0210081A81320FEA812400044B5E7891B0210800004224D000110E9EE2778084020EA04883FBA04';
wwv_flow_imp.g_varchar2_table(228) := '1000D1ED7B228700042000810813400044B8F3091D0210883A01E28F32010440947B9FD8210001084020B204100091ED7A02870004A24E80F8A34DE0BF030000FFFFBD7F9F1700000006494441540300F3AC0BA5B79BF88F0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(26047632805644036283)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(26047634110093036284)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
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
 p_id=>wwv_flow_imp.id(26047642567558036329)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(26047642567558036329)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(26047643276024036330)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(26047642898418036330)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(26047634487963036285)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(26047629349005036272)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261223150932Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26047629551841036273)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26733675843113077861)
,p_short_name=>'Quake List'
,p_static_id=>'quake-list'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261223150932Z')
,p_updated_on=>wwv_flow_imp.dz('20261223150932Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26059620921907562249)
,p_short_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261221085656Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085656Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(26058153546830208233)
,p_short_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes-2'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261221090009Z')
,p_updated_on=>wwv_flow_imp.dz('20261221090009Z')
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
 p_id=>wwv_flow_imp.id(26047630280711036274)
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
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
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
 p_id=>wwv_flow_imp.id(26047628677981036271)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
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
 p_id=>wwv_flow_imp.id(26047628933287036272)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083129Z')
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
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261221083129Z')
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
,p_step_title=>'Scenario 3'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26047641902768036327)
,p_plug_name=>'Scenario 3'
,p_static_id=>'scenario-3'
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
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Quake List'
,p_alias=>'QUAKE-LIST'
,p_step_title=>'Quake List'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261223150931Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223151533Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26733675321533077829)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26047629349005036272)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261223150932Z')
,p_updated_on=>wwv_flow_imp.dz('20261223150932Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26247202566574706816)
,p_plug_name=>'List'
,p_static_id=>'new'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  l_context apex_exec.t_context;',
'  l_filters apex_exec.t_filters;',
'  l_title   PLS_INTEGER;',
'  l_mag     PLS_INTEGER;',
'  l_html    CLOB := ''<ul>'';',
'BEGIN',
'  apex_exec.add_filter(',
'    p_filters     => l_filters,',
'    p_filter_type => apex_exec.c_filter_gte,',
'    p_column_name => ''MAG'',',
'    p_value       => 4);',
'',
'  l_context := apex_exec.open_rest_source_query(',
'    p_static_id => ''usgs-earthquakes'',',
'    p_filters   => l_filters,',
'    p_max_rows  => 500);',
'',
'  l_title := apex_exec.get_column_position(l_context, ''TITLE'');',
'  l_mag   := apex_exec.get_column_position(l_context, ''MAG'');',
'',
'  WHILE apex_exec.next_row(l_context) LOOP',
'    l_html := l_html || ''<li>''',
'      || apex_escape.html(apex_exec.get_varchar2(l_context, l_title))',
'      || '' (magnitude '' || apex_exec.get_number(l_context, l_mag) || '')</li>'';',
'  END LOOP;',
'',
'  apex_exec.close(l_context);',
'  RETURN l_html || ''</ul>'';',
'EXCEPTION',
'  WHEN OTHERS THEN',
'    apex_exec.close(l_context);',
'    RAISE;',
'END;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_created_on=>wwv_flow_imp.dz('20261223151246Z')
,p_updated_on=>wwv_flow_imp.dz('20261223151533Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'USGS Earthquakes'
,p_alias=>'USGS-EARTHQUAKES'
,p_step_title=>'USGS Earthquakes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261221085655Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26059620448311562212)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26047629349005036272)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261221085656Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085656Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26059621215340562526)
,p_plug_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(26057815906566182672)
,p_use_local_sync_table=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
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
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261221085658Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(26059621368011562526)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>26059621368011562526
,p_created_on=>wwv_flow_imp.dz('20261221085658Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059623532995562538)
,p_db_column_name=>'GEOMETRY'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Geometry'
,p_allow_highlighting=>'N'
,p_allow_ctrl_breaks=>'N'
,p_allow_aggregations=>'N'
,p_allow_computations=>'N'
,p_allow_charting=>'N'
,p_allow_group_by=>'N'
,p_allow_hide=>'N'
,p_column_type=>'CLOB'
,p_heading_alignment=>'LEFT'
,p_rpt_show_filter_lov=>'N'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059622554642562533)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085658Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085658Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247202250815706813)
,p_db_column_name=>'LAT'
,p_display_order=>89
,p_column_identifier=>'AI'
,p_column_label=>'Lat'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247202123881706812)
,p_db_column_name=>'LON'
,p_display_order=>79
,p_column_identifier=>'AH'
,p_column_label=>'Lon'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247201762474706808)
,p_db_column_name=>'MAG'
,p_display_order=>39
,p_column_identifier=>'AD'
,p_column_label=>'Mag'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247201963357706810)
,p_db_column_name=>'PLACE'
,p_display_order=>59
,p_column_identifier=>'AF'
,p_column_label=>'Place'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059631939941562570)
,p_db_column_name=>'PROPERTIES_ALERT'
,p_display_order=>20
,p_column_identifier=>'T'
,p_column_label=>'Properties Alert'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059624269486562542)
,p_db_column_name=>'PROPERTIES_CDI'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Properties Cdi'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059629566789562562)
,p_db_column_name=>'PROPERTIES_CODE'
,p_display_order=>15
,p_column_identifier=>'O'
,p_column_label=>'Properties Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059633898114562581)
,p_db_column_name=>'PROPERTIES_DETAIL'
,p_display_order=>24
,p_column_identifier=>'X'
,p_column_label=>'Properties Detail'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059629946571562563)
,p_db_column_name=>'PROPERTIES_DMIN'
,p_display_order=>16
,p_column_identifier=>'P'
,p_column_label=>'Properties Dmin'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059630718407562565)
,p_db_column_name=>'PROPERTIES_FELT'
,p_display_order=>17
,p_column_identifier=>'Q'
,p_column_label=>'Properties Felt'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059624693735562544)
,p_db_column_name=>'PROPERTIES_GAP'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Properties Gap'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059625124305562546)
,p_db_column_name=>'PROPERTIES_IDS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Properties Ids'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059635189117562585)
,p_db_column_name=>'PROPERTIES_MAGTYPE'
,p_display_order=>26
,p_column_identifier=>'Z'
,p_column_label=>'Properties Magtype'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059626077757562550)
,p_db_column_name=>'PROPERTIES_MMI'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Properties Mmi'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059626476650562552)
,p_db_column_name=>'PROPERTIES_NET'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Properties Net'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059626838278562553)
,p_db_column_name=>'PROPERTIES_NST'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Properties Nst'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059627760545562555)
,p_db_column_name=>'PROPERTIES_RMS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Properties Rms'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059628104874562557)
,p_db_column_name=>'PROPERTIES_SIG'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Properties Sig'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059635969050562587)
,p_db_column_name=>'PROPERTIES_SOURCES'
,p_display_order=>27
,p_column_identifier=>'AA'
,p_column_label=>'Properties Sources'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059634368024562583)
,p_db_column_name=>'PROPERTIES_STATUS'
,p_display_order=>25
,p_column_identifier=>'Y'
,p_column_label=>'Properties Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059636769933562588)
,p_db_column_name=>'PROPERTIES_TSUNAMI'
,p_display_order=>28
,p_column_identifier=>'AB'
,p_column_label=>'Properties Tsunami'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059631547491562568)
,p_db_column_name=>'PROPERTIES_TYPE'
,p_display_order=>19
,p_column_identifier=>'S'
,p_column_label=>'Properties Type'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059633464647562579)
,p_db_column_name=>'PROPERTIES_TYPES'
,p_display_order=>23
,p_column_identifier=>'W'
,p_column_label=>'Properties Types'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059623806243562540)
,p_db_column_name=>'PROPERTIES_TZ'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Properties Tz'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059637524216562590)
,p_db_column_name=>'PROPERTIES_UPDATED'
,p_display_order=>29
,p_column_identifier=>'AC'
,p_column_label=>'Properties Updated'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059629121337562560)
,p_db_column_name=>'PROPERTIES_URL'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Properties Url'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085659Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085659Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247201895132706809)
,p_db_column_name=>'TIME'
,p_display_order=>49
,p_column_identifier=>'AE'
,p_column_label=>'Time'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26247202096759706811)
,p_db_column_name=>'TITLE'
,p_display_order=>69
,p_column_identifier=>'AG'
,p_column_label=>'Title'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261223145306Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(26059623187506562536)
,p_db_column_name=>'TYPE'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Type'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261221085658Z')
,p_updated_on=>wwv_flow_imp.dz('20261221085658Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(26072439186834828551)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:TYPE:GEOMETRY:PROPERTIES_TZ:PROPERTIES_CDI:PROPERTIES_GAP:PROPERTIES_IDS:PROPERTIES_MMI:PROPERTIES_NET:PROPERTIES_NST:PROPERTIES_RMS:PROPERTIES_SIG:PROPERTIES_URL:PROPERTIES_CODE:PROPERTIES_DMIN:PROPERTIES_FELT:PROPERTIES_TYPE:PROPERTIES_ALERT:PRO'
||'PERTIES_TYPES:PROPERTIES_DETAIL:PROPERTIES_STATUS:PROPERTIES_MAGTYPE:PROPERTIES_SOURCES:PROPERTIES_TSUNAMI:PROPERTIES_UPDATED'
,p_created_on=>wwv_flow_imp.dz('20261221094119Z')
,p_updated_on=>wwv_flow_imp.dz('20261223145306Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'USGS Earthquakes'
,p_alias=>'USGS-EARTHQUAKES1'
,p_step_title=>'USGS Earthquakes'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'19'
,p_created_on=>wwv_flow_imp.dz('20261221090008Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223145537Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26058152182545208180)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26047629349005036272)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261221090009Z')
,p_updated_on=>wwv_flow_imp.dz('20261221090009Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26058174812169208749)
,p_plug_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_lazy_loading=>true
,p_plug_source_type=>'NATIVE_MAP_REGION'
,p_created_on=>wwv_flow_imp.dz('20261221090014Z')
,p_updated_on=>wwv_flow_imp.dz('20261221090348Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_map_region(
 p_id=>wwv_flow_imp.id(26058174933579208749)
,p_region_id=>wwv_flow_imp.id(26058174812169208749)
,p_height=>640
,p_navigation_bar_type=>'FULL'
,p_navigation_bar_position=>'END'
,p_init_position_zoom_type=>'QUERY_RESULTS'
,p_layer_messages_position=>'BELOW'
,p_legend_position=>'END'
,p_features=>'SCALE_BAR:INFINITE_MAP:RECTANGLE_ZOOM'
,p_updated_on=>wwv_flow_imp.dz('20261221090348Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_map_region_layer(
 p_id=>wwv_flow_imp.id(26058175052036208749)
,p_map_region_id=>wwv_flow_imp.id(26058174933579208749)
,p_name=>'USGS Earthquakes'
,p_static_id=>'usgs-earthquakes'
,p_layer_type=>'POINT'
,p_display_sequence=>10
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(26057815906566182672)
,p_use_local_sync_table=>false
,p_geometry_column_data_type=>'LONLAT_COLUMNS'
,p_longitude_column=>'PROPERTIES_CDI'
,p_latitude_column=>'PROPERTIES_CDI'
,p_point_display_type=>'SVG'
,p_point_svg_shape=>'Default'
,p_feature_clustering=>false
,p_tooltip_adv_formatting=>false
,p_info_window_adv_formatting=>false
,p_legend_adv_formatting=>false
,p_allow_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20261221090348Z')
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
,p_step_title=>'Scenario 3 - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261221083129Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26047635066760036286)
,p_plug_name=>'Scenario 3'
,p_static_id=>'scenario-3'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(26047636552170036321)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(26047635066760036286)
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
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26047635863465036320)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(26047635066760036286)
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
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26047636281774036321)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(26047635066760036286)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26047635431977036320)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26047635066760036286)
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
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26047640665010036325)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>26047640665010036325
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26047640248425036324)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>26047640248425036324
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26047636920483036322)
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
,p_internal_uid=>26047636920483036322
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26047637935956036323)
,p_page_process_id=>wwv_flow_imp.id(26047636920483036322)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26047638467166036323)
,p_page_process_id=>wwv_flow_imp.id(26047636920483036322)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26047637405354036322)
,p_page_process_id=>wwv_flow_imp.id(26047636920483036322)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(26047638864720036323)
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
,p_internal_uid=>26047638864720036323
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26047639899335036324)
,p_page_process_id=>wwv_flow_imp.id(26047638864720036323)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(26047639322913036324)
,p_page_process_id=>wwv_flow_imp.id(26047638864720036323)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261221083130Z')
,p_updated_on=>wwv_flow_imp.dz('20261221083130Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
end;
/
prompt --application/deployment/definition
begin
null;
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
