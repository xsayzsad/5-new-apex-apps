prompt --application/pages/page_00002
begin
--   Manifest
--     PAGE: 00002
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>25991151980843501013
,p_default_application_id=>2767
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PL'
);
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'My Jobs'
,p_alias=>'MY-JOBS'
,p_step_title=>'My Jobs'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'23'
,p_created_on=>wwv_flow_imp.dz('20261222030055Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_last_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246444460618066234)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(26246223248212040401)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261222030056Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030056Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(26246445553708066570)
,p_plug_name=>'My Jobs'
,p_static_id=>'my-jobs'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'SELECT * FROM fot_job WHERE /*assigned_to = :APP_USER AND*/ status <> ''DONE'''
,p_query_order_by_type=>'ITEM'
,p_query_order_by=>'{ "itemName": "P2_ORDER_BY", "orderBys": [{"key":"JOB_ID","expr":"\"JOB_ID\" asc"}]}'
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_created_on=>wwv_flow_imp.dz('20261222030059Z')
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(26246445873135066572)
,p_region_id=>wwv_flow_imp.id(26246445553708066570)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'JOB_REF'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'CUSTOMER'
,p_body_adv_formatting=>false
,p_body_column_name=>'ADDRESS'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(26247201502183706806)
,p_card_id=>wwv_flow_imp.id(26246445873135066572)
,p_action_type=>'BUTTON'
,p_position=>'PRIMARY'
,p_display_sequence=>10
,p_label=>'Full Card'
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_JOB_ID:&JOB_ID.'
,p_button_display_type=>'TEXT'
,p_is_hot=>false
,p_updated_on=>wwv_flow_imp.dz('20261223141844Z')
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(26246446786900066574)
,p_name=>'P2_ORDER_BY'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(26246445553708066570)
,p_item_display_point=>'ORDER_BY_ITEM'
,p_item_default=>'JOB_ID'
,p_prompt=>'Order By'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC2:Job Id;JOB_ID'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_warn_on_unsaved_changes=>'I'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261222030059Z')
,p_updated_on=>wwv_flow_imp.dz('20261222030059Z')
,p_created_by=>'JSAYURUSADEEPA@GMAIL.COM'
,p_updated_by=>'JSAYURUSADEEPA@GMAIL.COM'
);
wwv_flow_imp.component_end;
end;
/
