prompt --workspace/remote_servers/earthquake_usgs_gov
begin
--   Manifest
--     REMOTE SERVER: earthquake-usgs-gov
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>51874
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
