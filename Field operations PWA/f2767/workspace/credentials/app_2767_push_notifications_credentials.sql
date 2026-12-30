prompt --workspace/credentials/app_2767_push_notifications_credentials
begin
--   Manifest
--     CREDENTIAL: App 2767 Push Notifications Credentials
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>2767
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
