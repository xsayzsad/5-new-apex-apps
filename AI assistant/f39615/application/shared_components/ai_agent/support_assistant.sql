prompt --application/shared_components/ai_agent/support_assistant
begin
--   Manifest
--     AI AGENT: Support Assistant
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>39615
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_shared.create_ai_agent(
 p_id=>wwv_flow_imp.id(26839191338960924026)
,p_name=>'Support Assistant'
,p_static_id=>'support-assistant'
,p_remote_server_id=>26838894072663900416
,p_system_prompt=>'You are the internal support assistant for the billing and logistics ERP. Answer only from the knowledge-base articles and the user''s own tickets supplied in the system context. If the answer is not present, say so and suggest raising a ticket. Never'
||' reveal other users'' tickets.'
,p_welcome_message=>'Hi &APP_USER., ask me about billing or logistics procedures.'
,p_version_scn=>'SH256:iuh_tY0TNq9-eVRVAtp9NBBUgPxG925LfrQdH9Iabio'
,p_created_on=>wwv_flow_imp.dz('20261224043713Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044046Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_ai_agent_tool(
 p_id=>wwv_flow_imp.id(26839063709786564354)
,p_tool_name=>'kb_context'
,p_static_id=>'kb-context'
,p_tool_type=>'NATIVE_RETRIEVE_DATA'
,p_execution_point=>'AUGMENT_SYSTEM_PROMPT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'max_tokens', '2000',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'WITH kw AS (',
    '  SELECT DISTINCT UPPER(column_value) AS w',
    '    FROM TABLE(apex_string.split(',
    '           DBMS_LOB.SUBSTR(:APEX$AI_LAST_USER_PROMPT, 4000, 1), '' ''))',
    '   WHERE LENGTH(column_value) > 3)',
    'SELECT a.title, a.category, DBMS_LOB.SUBSTR(a.body, 3000, 1) AS body',
    '  FROM kb_article a',
    ' WHERE a.is_published = ''Y''',
    '   AND EXISTS (SELECT 1 FROM kw',
    '                WHERE UPPER(a.title) LIKE ''%'' || kw.w || ''%''',
    '                   OR DBMS_LOB.INSTR(UPPER(a.body), kw.w) > 0)',
    ' ORDER BY a.updated_on DESC',
    ' FETCH FIRST 5 ROWS ONLY')),
  'type', 'SQL_QUERY')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261224043930Z')
,p_updated_on=>wwv_flow_imp.dz('20261224043930Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_ai_agent_tool(
 p_id=>wwv_flow_imp.id(26839333474077571961)
,p_tool_name=>'my_tickets'
,p_static_id=>'my-tickets'
,p_tool_type=>'NATIVE_RETRIEVE_DATA'
,p_execution_point=>'AUGMENT_SYSTEM_PROMPT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT ticket_id, subject, status, priority, TO_CHAR(created_on,''YYYY-MM-DD'') AS created',
    '  FROM support_ticket',
    ' WHERE created_by = :APP_USER            -- NOT :CURRENT_USER_ID',
    ' ORDER BY created_on DESC',
    ' FETCH FIRST 5 ROWS ONLY')),
  'type', 'SQL_QUERY')).to_clob
,p_condition_type=>'LAST_AI_USER_PROMPT_CONTAINS'
,p_condition_expr1=>'ticket,status,my,issue'
,p_created_on=>wwv_flow_imp.dz('20261224044046Z')
,p_updated_on=>wwv_flow_imp.dz('20261224044046Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
