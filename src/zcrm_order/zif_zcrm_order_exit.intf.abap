*"* ZCRM — CRM Business Transaction BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zcrm_order constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zcrm_order_exit PUBLIC.

  METHODS before_order_read.
  METHODS after_order_read.

  METHODS before_busprocessnd_getdetailmulti.
  METHODS after_busprocessnd_getdetailmulti.

  METHODS before_activitygetdetail.
  METHODS after_activitygetdetail.

  METHODS before_order_maintain.
  METHODS after_order_maintain.

  METHODS before_order_save.
  METHODS after_order_save.

  METHODS before_busprocessnd_createmulti.
  METHODS after_busprocessnd_createmulti.

ENDINTERFACE.
