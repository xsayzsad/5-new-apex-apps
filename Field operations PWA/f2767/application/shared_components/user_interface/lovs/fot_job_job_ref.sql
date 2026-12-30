prompt --application/shared_components/user_interface/lovs/fot_job_job_ref
begin
--   Manifest
--     FOT_JOB.JOB_REF
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>2767
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
