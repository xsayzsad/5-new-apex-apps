prompt --workspace/credentials/openai
begin
--   Manifest
--     CREDENTIAL: OpenAI
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>125034
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
