prompt --workspace/credentials/credentials_for_kb_ai_service
begin
--   Manifest
--     CREDENTIAL: Credentials for kb ai service
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>39615
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_imp_workspace.create_credential(
 p_id=>26838893604314900415
,p_name=>'Credentials for kb ai service'
,p_static_id=>'credentials-for-kb-ai-service'
,p_authentication_type=>'HTTP_HEADER'
,p_valid_for_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'https://generativelanguage.googleapis.com/v1',
''))
,p_prompt_on_install=>true
,p_created_on=>wwv_flow_imp.dz('20261224043317Z')
,p_updated_on=>wwv_flow_imp.dz('20261224043317Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
