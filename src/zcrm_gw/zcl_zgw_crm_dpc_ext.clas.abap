*"* ZCRM — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zcrm_<area>) and calls its port method.
CLASS zcl_zgw_crm_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_crm_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_bp TYPE REF TO zcl_zcrm_bp.
    DATA lo_order TYPE REF TO zcl_zcrm_order.
    CASE iv_entity_set_name.
      WHEN 'CrmOrderSet'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; read FM: CRM_ORDER_READ
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_order->zif_zcrm_order~order_read( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'BusinessTransactionSet'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; read FM: BAPI_BUSPROCESSND_GETDETAILMULTI
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_order->zif_zcrm_order~busprocessnd_getdetailmulti( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'CrmActivitySet'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; read FM: BAPI_ACTIVITYCRM_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_order->zif_zcrm_order~activitygetdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'BusinessPartnerSet'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; read FM: BAPI_BUPA_GET_DETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_get_detail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_bp TYPE REF TO zcl_zcrm_bp.
    DATA lo_order TYPE REF TO zcl_zcrm_order.
    CASE iv_action_name.
      WHEN 'OrderMaintain'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; write FM: CRM_ORDER_MAINTAIN
        " TODO bind it_parameter -> adapter params
        " lo_order->zif_zcrm_order~order_maintain( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'OrderSave'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; write FM: CRM_ORDER_SAVE
        " TODO bind it_parameter -> adapter params
        " lo_order->zif_zcrm_order~order_save( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BusProcessCreate'.
        CREATE OBJECT lo_order.
        " assistance class: zcl_zcrm_order ; write FM: BAPI_BUSPROCESSND_CREATEMULTI
        " TODO bind it_parameter -> adapter params
        " lo_order->zif_zcrm_order~busprocessnd_createmulti( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpCreate'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_CREATE_FROM_DATA
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_create_from_data( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpAddressAdd'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_ADDRESS_ADD
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_address_add( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpAddressChange'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_ADDRESS_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_address_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpRoleAdd'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_ROLE_ADD
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_role_add( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpRoleRemove'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_ROLE_REMOVE
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_role_remove( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpRelationshipCreate'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_RELATIONSHIP_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_relationship_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpTaxAdd'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_TAX_ADD
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_tax_add( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpBankDetailAdd'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_BANKDETAIL_ADD
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_bankdetail_add( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'BpFsChange'.
        CREATE OBJECT lo_bp.
        " assistance class: zcl_zcrm_bp ; write FM: BAPI_BUPA_FS_CHANGE_FROM_DATA
        " TODO bind it_parameter -> adapter params
        " lo_bp->zif_zcrm_bp~bupa_fs_change_from_data( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
