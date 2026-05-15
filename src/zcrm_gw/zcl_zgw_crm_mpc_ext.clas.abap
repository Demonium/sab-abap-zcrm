*"* ZCRM — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_crm_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_crm_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType CrmOrder ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'CrmOrder' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'CrmOrderSet' iv_entity_type_name = 'CrmOrder' ).

    " --- EntityType BusinessTransaction ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'BusinessTransaction' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'BusinessTransactionSet' iv_entity_type_name = 'BusinessTransaction' ).

    " --- EntityType CrmActivity ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'CrmActivity' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'CrmActivitySet' iv_entity_type_name = 'CrmActivity' ).

    " --- EntityType BusinessPartner ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'BusinessPartner' ).
    " TODO no introspected structure — add properties after phase 1
    model->create_entity_set( iv_entity_set_name = 'BusinessPartnerSet' iv_entity_type_name = 'BusinessPartner' ).

    " --- FunctionImport OrderMaintain (CRM_ORDER_MAINTAIN) ---
    lo_action = model->create_action( iv_action_name = 'OrderMaintain' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport OrderSave (CRM_ORDER_SAVE) ---
    lo_action = model->create_action( iv_action_name = 'OrderSave' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport BusProcessCreate (BAPI_BUSPROCESSND_CREATEMULTI) ---
    lo_action = model->create_action( iv_action_name = 'BusProcessCreate' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport BpCreate (BAPI_BUPA_CREATE_FROM_DATA) ---
    lo_action = model->create_action( iv_action_name = 'BpCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AcceptError' iv_abap_fieldname = 'ACCEPT_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addressdata' iv_abap_fieldname = 'ADDRESSDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartnerextern' iv_abap_fieldname = 'BUSINESSPARTNEREXTERN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Centraldata' iv_abap_fieldname = 'CENTRALDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Centraldatagroup' iv_abap_fieldname = 'CENTRALDATAGROUP' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Centraldataorganization' iv_abap_fieldname = 'CENTRALDATAORGANIZATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Centraldataperson' iv_abap_fieldname = 'CENTRALDATAPERSON' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DuplicateMessageType' iv_abap_fieldname = 'DUPLICATE_MESSAGE_TYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Partnercategory' iv_abap_fieldname = 'PARTNERCATEGORY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Partnergroup' iv_abap_fieldname = 'PARTNERGROUP' )->set_type_edm_string( ).

    " --- FunctionImport BpAddressAdd (BAPI_BUPA_ADDRESS_ADD) ---
    lo_action = model->create_action( iv_action_name = 'BpAddressAdd' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AcceptError' iv_abap_fieldname = 'ACCEPT_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addressdata' iv_abap_fieldname = 'ADDRESSDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DuplicateMessageType' iv_abap_fieldname = 'DUPLICATE_MESSAGE_TYPE' )->set_type_edm_string( ).

    " --- FunctionImport BpAddressChange (BAPI_BUPA_ADDRESS_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'BpAddressChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AcceptError' iv_abap_fieldname = 'ACCEPT_ERROR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addressdata' iv_abap_fieldname = 'ADDRESSDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'AddressdataX' iv_abap_fieldname = 'ADDRESSDATA_X' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Addressguid' iv_abap_fieldname = 'ADDRESSGUID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'DuplicateMessageType' iv_abap_fieldname = 'DUPLICATE_MESSAGE_TYPE' )->set_type_edm_string( ).

    " --- FunctionImport BpRoleAdd (BAPI_BUPA_ROLE_ADD) ---
    lo_action = model->create_action( iv_action_name = 'BpRoleAdd' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartnerrole' iv_abap_fieldname = 'BUSINESSPARTNERROLE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Differentiationtypevalue' iv_abap_fieldname = 'DIFFERENTIATIONTYPEVALUE' )->set_type_edm_string( ).

    " --- FunctionImport BpRoleRemove (BAPI_BUPA_ROLE_REMOVE) ---
    lo_action = model->create_action( iv_action_name = 'BpRoleRemove' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'AllBusinesspartnerroles' iv_abap_fieldname = 'ALL_BUSINESSPARTNERROLES' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'AllDifferentiationtypevalues' iv_abap_fieldname = 'ALL_DIFFERENTIATIONTYPEVALUES' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartnerrole' iv_abap_fieldname = 'BUSINESSPARTNERROLE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartnerrolecategory' iv_abap_fieldname = 'BUSINESSPARTNERROLECATEGORY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Differentiationtypevalue' iv_abap_fieldname = 'DIFFERENTIATIONTYPEVALUE' )->set_type_edm_string( ).

    " --- FunctionImport BpRelationshipCreate (BAPI_BUPA_RELATIONSHIP_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'BpRelationshipCreate' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport BpTaxAdd (BAPI_BUPA_TAX_ADD) ---
    lo_action = model->create_action( iv_action_name = 'BpTaxAdd' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Taxnumber' iv_abap_fieldname = 'TAXNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Taxtype' iv_abap_fieldname = 'TAXTYPE' )->set_type_edm_string( ).

    " --- FunctionImport BpBankDetailAdd (BAPI_BUPA_BANKDETAIL_ADD) ---
    lo_action = model->create_action( iv_action_name = 'BpBankDetailAdd' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Bankdetaildata' iv_abap_fieldname = 'BANKDETAILDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Bankdetailid' iv_abap_fieldname = 'BANKDETAILID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Businesspartner' iv_abap_fieldname = 'BUSINESSPARTNER' )->set_type_edm_string( ).

    " --- FunctionImport BpFsChange (BAPI_BUPA_FS_CHANGE_FROM_DATA) ---
    lo_action = model->create_action( iv_action_name = 'BpFsChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

  ENDMETHOD.
ENDCLASS.
