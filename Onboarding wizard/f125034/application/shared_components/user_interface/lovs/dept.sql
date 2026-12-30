prompt --application/shared_components/user_interface/lovs/dept
begin
--   Manifest
--     DEPT
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>125034
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(26245705137965989287)
,p_lov_name=>'DEPT'
,p_static_id=>'dept'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select dname, deptno',
'from CM_DEPT'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'DEPTNO'
,p_display_column_name=>'DNAME'
,p_default_sort_column_name=>'DNAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:CkXASqOzeQ2Lhq8BTcoWuJmPgcsXNAJbPhYfMU2_vgA'
,p_created_on=>wwv_flow_imp.dz('20261222024806Z')
,p_updated_on=>wwv_flow_imp.dz('20261222024806Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
