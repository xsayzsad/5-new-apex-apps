prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
--   Manifest
--     MENU: Breadcrumb
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>18454
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(25991524107496530429)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261221042031Z')
,p_updated_on=>wwv_flow_imp.dz('20261221063329Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25992411633765578970)
,p_short_name=>'Departments'
,p_static_id=>'departments'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261221042836Z')
,p_updated_on=>wwv_flow_imp.dz('20261221042836Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25995185314837687602)
,p_short_name=>'Commission'
,p_static_id=>'departments-2'
,p_link=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261221044642Z')
,p_updated_on=>wwv_flow_imp.dz('20261221063329Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25991524388472530429)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261221042031Z')
,p_updated_on=>wwv_flow_imp.dz('20261221042031Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
