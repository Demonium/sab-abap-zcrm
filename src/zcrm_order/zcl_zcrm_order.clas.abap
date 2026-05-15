*"* ZCRM — CRM Business Transaction adapter. Generated (phase 2).
*"* Optional zif_zcrm_order_exit runs before/after each FM call.
CLASS zcl_zcrm_order DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zcrm_order.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zcrm_order_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zcrm_order_exit.
ENDCLASS.

CLASS zcl_zcrm_order IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zcrm_order~order_read.
    " CRM_ORDER_READ: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_order~busprocessnd_getdetailmulti.
    " BAPI_BUSPROCESSND_GETDETAILMULTI: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_order~activitygetdetail.
    " BAPI_ACTIVITYCRM_GETDETAIL: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_order~order_maintain.
    " CRM_ORDER_MAINTAIN: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_order~order_save.
    " CRM_ORDER_SAVE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_order~busprocessnd_createmulti.
    " BAPI_BUSPROCESSND_CREATEMULTI: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

ENDCLASS.
