prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>51874
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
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
wwv_flow_imp.component_end;
end;
/
