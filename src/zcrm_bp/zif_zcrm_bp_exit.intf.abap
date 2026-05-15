*"* ZCRM — Business Partner (BUT000) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zcrm_bp constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zcrm_bp_exit PUBLIC.

  METHODS before_bupa_get_detail.
  METHODS after_bupa_get_detail.

  METHODS before_bupa_search
    CHANGING
      !addressdata TYPE BAPIBUS1006_ADDR_SEARCH
      !businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNROLE
      !centraldata TYPE BAPIBUS1006_CENTRAL_SEARCH
      !country_for_telephone TYPE BAPIBUS1006_COMM-COUNTRY_FOR_TELEPHONE
      !email TYPE BAPIBUS1006_COMM-E_MAIL
      !fax_data TYPE BAPIBUS1006_FAX_DATA
      !iv_req_mask TYPE BAPIBUS1006_MASK-IV_REQ_MASK
      !others TYPE BAPIBUS1006_OTHER_DATA
      !telephone TYPE BAPIBUS1006_COMM-TELEPHONE
      !url TYPE BAPIBUS1006_COMM-URL
      !return TYPE zif_zcrm_types=>tt_bapiret2
      !searchresult TYPE zif_zcrm_types=>tt_bapibus1006_bp_addr.
  METHODS after_bupa_search
    CHANGING
      !addressdata TYPE BAPIBUS1006_ADDR_SEARCH
      !businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNROLE
      !centraldata TYPE BAPIBUS1006_CENTRAL_SEARCH
      !country_for_telephone TYPE BAPIBUS1006_COMM-COUNTRY_FOR_TELEPHONE
      !email TYPE BAPIBUS1006_COMM-E_MAIL
      !fax_data TYPE BAPIBUS1006_FAX_DATA
      !iv_req_mask TYPE BAPIBUS1006_MASK-IV_REQ_MASK
      !others TYPE BAPIBUS1006_OTHER_DATA
      !telephone TYPE BAPIBUS1006_COMM-TELEPHONE
      !url TYPE BAPIBUS1006_COMM-URL
      !return TYPE zif_zcrm_types=>tt_bapiret2
      !searchresult TYPE zif_zcrm_types=>tt_bapibus1006_bp_addr.

  METHODS before_bupa_create_from_data
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !businesspartnerextern TYPE BAPIBUS1006_HEAD-BPARTNER
      !centraldata TYPE BAPIBUS1006_CENTRAL
      !centraldatagroup TYPE BAPIBUS1006_CENTRAL_GROUP
      !centraldataorganization TYPE BAPIBUS1006_CENTRAL_ORGAN
      !centraldataperson TYPE BAPIBUS1006_CENTRAL_PERSON
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !partnercategory TYPE BAPIBUS1006_HEAD-PARTN_CAT
      !partnergroup TYPE BAPIBUS1006_HEAD-PARTN_GRP
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressnotes TYPE zif_zcrm_types=>tt_bapiad_rem
      !communicationnotes TYPE zif_zcrm_types=>tt_bapicomrem
      !communicationnotesnonaddress TYPE zif_zcrm_types=>tt_bapicomrem
      !communicationusage TYPE zif_zcrm_types=>tt_bapiaduse
      !communicationusagenonaddress TYPE zif_zcrm_types=>tt_bapiaduse
      !e_maildata TYPE zif_zcrm_types=>tt_bapiadsmtp
      !e_maildatanonaddress TYPE zif_zcrm_types=>tt_bapiadsmtp
      !faxdata TYPE zif_zcrm_types=>tt_bapiadfax
      !faxdatanonaddress TYPE zif_zcrm_types=>tt_bapiadfax
      !pagaddressdata TYPE zif_zcrm_types=>tt_bapiadpag
      !pagaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadpag
      !prtaddressdata TYPE zif_zcrm_types=>tt_bapiadprt
      !prtaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadprt
      !return TYPE zif_zcrm_types=>tt_bapiret2
      !rfcaddressdata TYPE zif_zcrm_types=>tt_bapiadrfc
      !rfcaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrfc
      !rmladdressdata TYPE zif_zcrm_types=>tt_bapiadrml
      !rmladdressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrml
      !ssfaddressdata TYPE zif_zcrm_types=>tt_bapiadssf
      !ssfaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadssf
      !telefondata TYPE zif_zcrm_types=>tt_bapiadtel
      !telefondatanonaddress TYPE zif_zcrm_types=>tt_bapiadtel
      !teletexdata TYPE zif_zcrm_types=>tt_bapiadttx
      !teletexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadttx
      !telexdata TYPE zif_zcrm_types=>tt_bapiadtlx
      !telexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadtlx
      !uriaddressdata TYPE zif_zcrm_types=>tt_bapiaduri
      !uriaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiaduri
      !x400addressdata TYPE zif_zcrm_types=>tt_bapiadx400
      !x400addressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadx400.
  METHODS after_bupa_create_from_data
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !businesspartnerextern TYPE BAPIBUS1006_HEAD-BPARTNER
      !centraldata TYPE BAPIBUS1006_CENTRAL
      !centraldatagroup TYPE BAPIBUS1006_CENTRAL_GROUP
      !centraldataorganization TYPE BAPIBUS1006_CENTRAL_ORGAN
      !centraldataperson TYPE BAPIBUS1006_CENTRAL_PERSON
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !partnercategory TYPE BAPIBUS1006_HEAD-PARTN_CAT
      !partnergroup TYPE BAPIBUS1006_HEAD-PARTN_GRP
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressnotes TYPE zif_zcrm_types=>tt_bapiad_rem
      !communicationnotes TYPE zif_zcrm_types=>tt_bapicomrem
      !communicationnotesnonaddress TYPE zif_zcrm_types=>tt_bapicomrem
      !communicationusage TYPE zif_zcrm_types=>tt_bapiaduse
      !communicationusagenonaddress TYPE zif_zcrm_types=>tt_bapiaduse
      !e_maildata TYPE zif_zcrm_types=>tt_bapiadsmtp
      !e_maildatanonaddress TYPE zif_zcrm_types=>tt_bapiadsmtp
      !faxdata TYPE zif_zcrm_types=>tt_bapiadfax
      !faxdatanonaddress TYPE zif_zcrm_types=>tt_bapiadfax
      !pagaddressdata TYPE zif_zcrm_types=>tt_bapiadpag
      !pagaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadpag
      !prtaddressdata TYPE zif_zcrm_types=>tt_bapiadprt
      !prtaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadprt
      !return TYPE zif_zcrm_types=>tt_bapiret2
      !rfcaddressdata TYPE zif_zcrm_types=>tt_bapiadrfc
      !rfcaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrfc
      !rmladdressdata TYPE zif_zcrm_types=>tt_bapiadrml
      !rmladdressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrml
      !ssfaddressdata TYPE zif_zcrm_types=>tt_bapiadssf
      !ssfaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadssf
      !telefondata TYPE zif_zcrm_types=>tt_bapiadtel
      !telefondatanonaddress TYPE zif_zcrm_types=>tt_bapiadtel
      !teletexdata TYPE zif_zcrm_types=>tt_bapiadttx
      !teletexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadttx
      !telexdata TYPE zif_zcrm_types=>tt_bapiadtlx
      !telexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadtlx
      !uriaddressdata TYPE zif_zcrm_types=>tt_bapiaduri
      !uriaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiaduri
      !x400addressdata TYPE zif_zcrm_types=>tt_bapiadx400
      !x400addressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadx400.

  METHODS before_bupa_address_add
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !addressguid TYPE BUT020-GUID
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage
      !bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax
      !bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag
      !bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt
      !bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc
      !bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml
      !bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp
      !bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf
      !bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel
      !bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx
      !bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx
      !bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri
      !bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse
      !bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400
      !bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem
      !bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_address_add
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !addressguid TYPE BUT020-GUID
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage
      !bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax
      !bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag
      !bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt
      !bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc
      !bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml
      !bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp
      !bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf
      !bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel
      !bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx
      !bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx
      !bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri
      !bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse
      !bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400
      !bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem
      !bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_address_change
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !addressdata_x TYPE BAPIBUS1006_ADDRESS_X
      !addressguid TYPE BUT020-GUID
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage
      !addressusage_x TYPE zif_zcrm_types=>tt_bapibus1006_addressusage_x
      !bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax
      !bapiadfax_x TYPE zif_zcrm_types=>tt_bapiadfaxx
      !bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag
      !bapiadpag_x TYPE zif_zcrm_types=>tt_bapiadpagx
      !bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt
      !bapiadprt_x TYPE zif_zcrm_types=>tt_bapiadprtx
      !bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc
      !bapiadrfc_x TYPE zif_zcrm_types=>tt_bapiadrfcx
      !bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml
      !bapiadrml_x TYPE zif_zcrm_types=>tt_bapiadrmlx
      !bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp
      !bapiadsmt_x TYPE zif_zcrm_types=>tt_bapiadsmtx
      !bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf
      !bapiadssf_x TYPE zif_zcrm_types=>tt_bapiadssfx
      !bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel
      !bapiadtel_x TYPE zif_zcrm_types=>tt_bapiadtelx
      !bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx
      !bapiadtlx_x TYPE zif_zcrm_types=>tt_bapiadtlxx
      !bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx
      !bapiadttx_x TYPE zif_zcrm_types=>tt_bapiadttxx
      !bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri
      !bapiaduri_x TYPE zif_zcrm_types=>tt_bapiadurix
      !bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse
      !bapiaduse_x TYPE zif_zcrm_types=>tt_bapiadusex
      !bapiadversorg TYPE zif_zcrm_types=>tt_bapiad1vd
      !bapiadversorg_x TYPE zif_zcrm_types=>tt_bapiad1vdx
      !bapiadverspers TYPE zif_zcrm_types=>tt_bapiad2vd
      !bapiadverspers_x TYPE zif_zcrm_types=>tt_bapiad2vdx
      !bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400
      !bapiadx40_x TYPE zif_zcrm_types=>tt_bapiadx40x
      !bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem
      !bapiad_re_x TYPE zif_zcrm_types=>tt_bapiad_rex
      !bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem
      !bapicomre_x TYPE zif_zcrm_types=>tt_bapicomrex
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_address_change
    CHANGING
      !accept_error TYPE BAPI4001_1-ACCEPT_ERR
      !addressdata TYPE BAPIBUS1006_ADDRESS
      !addressdata_x TYPE BAPIBUS1006_ADDRESS_X
      !addressguid TYPE BUT020-GUID
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE
      !addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates
      !addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage
      !addressusage_x TYPE zif_zcrm_types=>tt_bapibus1006_addressusage_x
      !bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax
      !bapiadfax_x TYPE zif_zcrm_types=>tt_bapiadfaxx
      !bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag
      !bapiadpag_x TYPE zif_zcrm_types=>tt_bapiadpagx
      !bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt
      !bapiadprt_x TYPE zif_zcrm_types=>tt_bapiadprtx
      !bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc
      !bapiadrfc_x TYPE zif_zcrm_types=>tt_bapiadrfcx
      !bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml
      !bapiadrml_x TYPE zif_zcrm_types=>tt_bapiadrmlx
      !bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp
      !bapiadsmt_x TYPE zif_zcrm_types=>tt_bapiadsmtx
      !bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf
      !bapiadssf_x TYPE zif_zcrm_types=>tt_bapiadssfx
      !bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel
      !bapiadtel_x TYPE zif_zcrm_types=>tt_bapiadtelx
      !bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx
      !bapiadtlx_x TYPE zif_zcrm_types=>tt_bapiadtlxx
      !bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx
      !bapiadttx_x TYPE zif_zcrm_types=>tt_bapiadttxx
      !bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri
      !bapiaduri_x TYPE zif_zcrm_types=>tt_bapiadurix
      !bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse
      !bapiaduse_x TYPE zif_zcrm_types=>tt_bapiadusex
      !bapiadversorg TYPE zif_zcrm_types=>tt_bapiad1vd
      !bapiadversorg_x TYPE zif_zcrm_types=>tt_bapiad1vdx
      !bapiadverspers TYPE zif_zcrm_types=>tt_bapiad2vd
      !bapiadverspers_x TYPE zif_zcrm_types=>tt_bapiad2vdx
      !bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400
      !bapiadx40_x TYPE zif_zcrm_types=>tt_bapiadx40x
      !bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem
      !bapiad_re_x TYPE zif_zcrm_types=>tt_bapiad_rex
      !bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem
      !bapicomre_x TYPE zif_zcrm_types=>tt_bapicomrex
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_role_add
    CHANGING
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNERROLE
      !differentiationtypevalue TYPE BAPIBUS1006_ROLES-DIFFTYPEVALUE
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_role_add
    CHANGING
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNERROLE
      !differentiationtypevalue TYPE BAPIBUS1006_ROLES-DIFFTYPEVALUE
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_role_remove
    CHANGING
      !all_businesspartnerroles TYPE BAPIBUS1006_X-MARK
      !all_differentiationtypevalues TYPE BAPIBUS1006_X-MARK
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !businesspartnerrole TYPE BAPIBUS1006_BPROLES-PARTNERROLE
      !businesspartnerrolecategory TYPE BAPIBUS1006_BPROLES-PARTNERROLECATEGORY
      !differentiationtypevalue TYPE BAPIBUS1006_BPROLES-DIFFTYPEVALUE
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_role_remove
    CHANGING
      !all_businesspartnerroles TYPE BAPIBUS1006_X-MARK
      !all_differentiationtypevalues TYPE BAPIBUS1006_X-MARK
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !businesspartnerrole TYPE BAPIBUS1006_BPROLES-PARTNERROLE
      !businesspartnerrolecategory TYPE BAPIBUS1006_BPROLES-PARTNERROLECATEGORY
      !differentiationtypevalue TYPE BAPIBUS1006_BPROLES-DIFFTYPEVALUE
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_relationship_create.
  METHODS after_bupa_relationship_create.

  METHODS before_bupa_tax_add
    CHANGING
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !taxnumber TYPE BAPIBUS1006TAX-TAXNUMBER
      !taxtype TYPE BAPIBUS1006TAX-TAXTYPE
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_tax_add
    CHANGING
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !taxnumber TYPE BAPIBUS1006TAX-TAXNUMBER
      !taxtype TYPE BAPIBUS1006TAX-TAXTYPE
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_bankdetail_add
    CHANGING
      !bankdetaildata TYPE BAPIBUS1006_BANKDETAIL
      !bankdetailid TYPE BAPIBUS1006_HEAD-BANKDETAILID
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !bankdetailidout TYPE BAPIBUS1006_HEAD-BANKDETAILID
      !return TYPE zif_zcrm_types=>tt_bapiret2.
  METHODS after_bupa_bankdetail_add
    CHANGING
      !bankdetaildata TYPE BAPIBUS1006_BANKDETAIL
      !bankdetailid TYPE BAPIBUS1006_HEAD-BANKDETAILID
      !businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER
      !bankdetailidout TYPE BAPIBUS1006_HEAD-BANKDETAILID
      !return TYPE zif_zcrm_types=>tt_bapiret2.

  METHODS before_bupa_fs_change_from_data.
  METHODS after_bupa_fs_change_from_data.

ENDINTERFACE.
