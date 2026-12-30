prompt --workspace/remote_servers/openai
begin
--   Manifest
--     REMOTE SERVER: OpenAI
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>125034
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
