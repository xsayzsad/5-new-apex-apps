prompt --application/shared_components/navigation/lists/onboard_new_employee
begin
--   Manifest
--     LIST: Onboard New Employee
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>125034
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26159444278492024760)
,p_name=>'Onboard New Employee'
,p_static_id=>'onboard-new-employee'
,p_version_scn=>'SH256:xJtkyWdJwx9ZyDx2nkrDwdRQVqZvfgV-llVCvNQaebY'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26159452865412024809)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Assets &amp; Review'
,p_static_id=>'assets-amp-review'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26159448986512024806)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Job &amp; Pay'
,p_static_id=>'job-amp-pay'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26159445722736024765)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Personal Details'
,p_static_id=>'personal-details'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261221154721Z')
,p_updated_on=>wwv_flow_imp.dz('20261221154721Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
