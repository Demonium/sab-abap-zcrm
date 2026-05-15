*"* ZCRM — CRM Business Transaction port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zcrm_order PUBLIC.

  "! Wraps CRM_ORDER_READ.
  "! No introspection JSON yet — stub signature.
  METHODS order_read RAISING zcx_zcrm_error.

  "! Wraps BAPI_BUSPROCESSND_GETDETAILMULTI.
  "! No introspection JSON yet — stub signature.
  METHODS busprocessnd_getdetailmulti RAISING zcx_zcrm_error.

  "! Wraps BAPI_ACTIVITYCRM_GETDETAIL.
  "! No introspection JSON yet — stub signature.
  METHODS activitygetdetail RAISING zcx_zcrm_error.

  "! Wraps CRM_ORDER_MAINTAIN.
  "! No introspection JSON yet — stub signature.
  METHODS order_maintain RAISING zcx_zcrm_error.

  "! Wraps CRM_ORDER_SAVE.
  "! No introspection JSON yet — stub signature.
  METHODS order_save RAISING zcx_zcrm_error.

  "! Wraps BAPI_BUSPROCESSND_CREATEMULTI.
  "! No introspection JSON yet — stub signature.
  METHODS busprocessnd_createmulti RAISING zcx_zcrm_error.

ENDINTERFACE.
