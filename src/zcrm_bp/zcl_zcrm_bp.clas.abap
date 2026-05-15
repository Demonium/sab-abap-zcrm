*"* ZCRM — Business Partner (BUT000) adapter. Generated (phase 2).
*"* Optional zif_zcrm_bp_exit runs before/after each FM call.
CLASS zcl_zcrm_bp DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zcrm_bp.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zcrm_bp_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zcrm_bp_exit.
ENDCLASS.

CLASS zcl_zcrm_bp IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_get_detail.
    " BAPI_BUPA_GET_DETAIL: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_search.
    DATA l_addressdata TYPE BAPIBUS1006_ADDR_SEARCH.
    DATA l_businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNROLE.
    DATA l_centraldata TYPE BAPIBUS1006_CENTRAL_SEARCH.
    DATA l_country_for_telephone TYPE BAPIBUS1006_COMM-COUNTRY_FOR_TELEPHONE.
    DATA l_email TYPE BAPIBUS1006_COMM-E_MAIL.
    DATA l_fax_data TYPE BAPIBUS1006_FAX_DATA.
    DATA l_iv_req_mask TYPE BAPIBUS1006_MASK-IV_REQ_MASK.
    DATA l_others TYPE BAPIBUS1006_OTHER_DATA.
    DATA l_telephone TYPE BAPIBUS1006_COMM-TELEPHONE.
    DATA l_url TYPE BAPIBUS1006_COMM-URL.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    DATA l_searchresult TYPE zif_zcrm_types=>tt_bapibus1006_bp_addr.
    l_addressdata = addressdata.
    l_businesspartnerrole = businesspartnerrole.
    l_centraldata = centraldata.
    l_country_for_telephone = country_for_telephone.
    l_email = email.
    l_fax_data = fax_data.
    l_iv_req_mask = iv_req_mask.
    l_others = others.
    l_telephone = telephone.
    l_url = url.
    l_return = return.
    l_searchresult = searchresult.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_search( CHANGING
        addressdata = l_addressdata
        businesspartnerrole = l_businesspartnerrole
        centraldata = l_centraldata
        country_for_telephone = l_country_for_telephone
        email = l_email
        fax_data = l_fax_data
        iv_req_mask = l_iv_req_mask
        others = l_others
        telephone = l_telephone
        url = l_url
        return = l_return
        searchresult = l_searchresult ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_SEARCH'
      EXPORTING
        ADDRESSDATA           = l_addressdata
        BUSINESSPARTNERROLE   = l_businesspartnerrole
        CENTRALDATA           = l_centraldata
        COUNTRY_FOR_TELEPHONE = l_country_for_telephone
        EMAIL                 = l_email
        FAX_DATA              = l_fax_data
        IV_REQ_MASK           = l_iv_req_mask
        OTHERS                = l_others
        TELEPHONE             = l_telephone
        URL                   = l_url
      TABLES
        RETURN       = l_return
        SEARCHRESULT = l_searchresult.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_search( CHANGING
        addressdata = l_addressdata
        businesspartnerrole = l_businesspartnerrole
        centraldata = l_centraldata
        country_for_telephone = l_country_for_telephone
        email = l_email
        fax_data = l_fax_data
        iv_req_mask = l_iv_req_mask
        others = l_others
        telephone = l_telephone
        url = l_url
        return = l_return
        searchresult = l_searchresult ).
    ENDIF.

    return = l_return.
    searchresult = l_searchresult.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_create_from_data.
    DATA l_accept_error TYPE BAPI4001_1-ACCEPT_ERR.
    DATA l_addressdata TYPE BAPIBUS1006_ADDRESS.
    DATA l_businesspartnerextern TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_centraldata TYPE BAPIBUS1006_CENTRAL.
    DATA l_centraldatagroup TYPE BAPIBUS1006_CENTRAL_GROUP.
    DATA l_centraldataorganization TYPE BAPIBUS1006_CENTRAL_ORGAN.
    DATA l_centraldataperson TYPE BAPIBUS1006_CENTRAL_PERSON.
    DATA l_duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE.
    DATA l_partnercategory TYPE BAPIBUS1006_HEAD-PARTN_CAT.
    DATA l_partnergroup TYPE BAPIBUS1006_HEAD-PARTN_GRP.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates.
    DATA l_addressnotes TYPE zif_zcrm_types=>tt_bapiad_rem.
    DATA l_communicationnotes TYPE zif_zcrm_types=>tt_bapicomrem.
    DATA l_communicationnotesnonaddress TYPE zif_zcrm_types=>tt_bapicomrem.
    DATA l_communicationusage TYPE zif_zcrm_types=>tt_bapiaduse.
    DATA l_communicationusagenonaddress TYPE zif_zcrm_types=>tt_bapiaduse.
    DATA l_e_maildata TYPE zif_zcrm_types=>tt_bapiadsmtp.
    DATA l_e_maildatanonaddress TYPE zif_zcrm_types=>tt_bapiadsmtp.
    DATA l_faxdata TYPE zif_zcrm_types=>tt_bapiadfax.
    DATA l_faxdatanonaddress TYPE zif_zcrm_types=>tt_bapiadfax.
    DATA l_pagaddressdata TYPE zif_zcrm_types=>tt_bapiadpag.
    DATA l_pagaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadpag.
    DATA l_prtaddressdata TYPE zif_zcrm_types=>tt_bapiadprt.
    DATA l_prtaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadprt.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    DATA l_rfcaddressdata TYPE zif_zcrm_types=>tt_bapiadrfc.
    DATA l_rfcaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrfc.
    DATA l_rmladdressdata TYPE zif_zcrm_types=>tt_bapiadrml.
    DATA l_rmladdressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadrml.
    DATA l_ssfaddressdata TYPE zif_zcrm_types=>tt_bapiadssf.
    DATA l_ssfaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadssf.
    DATA l_telefondata TYPE zif_zcrm_types=>tt_bapiadtel.
    DATA l_telefondatanonaddress TYPE zif_zcrm_types=>tt_bapiadtel.
    DATA l_teletexdata TYPE zif_zcrm_types=>tt_bapiadttx.
    DATA l_teletexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadttx.
    DATA l_telexdata TYPE zif_zcrm_types=>tt_bapiadtlx.
    DATA l_telexdatanonaddress TYPE zif_zcrm_types=>tt_bapiadtlx.
    DATA l_uriaddressdata TYPE zif_zcrm_types=>tt_bapiaduri.
    DATA l_uriaddressdatanonaddress TYPE zif_zcrm_types=>tt_bapiaduri.
    DATA l_x400addressdata TYPE zif_zcrm_types=>tt_bapiadx400.
    DATA l_x400addressdatanonaddress TYPE zif_zcrm_types=>tt_bapiadx400.
    l_accept_error = accept_error.
    l_addressdata = addressdata.
    l_businesspartnerextern = businesspartnerextern.
    l_centraldata = centraldata.
    l_centraldatagroup = centraldatagroup.
    l_centraldataorganization = centraldataorganization.
    l_centraldataperson = centraldataperson.
    l_duplicate_message_type = duplicate_message_type.
    l_partnercategory = partnercategory.
    l_partnergroup = partnergroup.
    l_addressduplicates = addressduplicates.
    l_addressnotes = addressnotes.
    l_communicationnotes = communicationnotes.
    l_communicationnotesnonaddress = communicationnotesnonaddress.
    l_communicationusage = communicationusage.
    l_communicationusagenonaddress = communicationusagenonaddress.
    l_e_maildata = e_maildata.
    l_e_maildatanonaddress = e_maildatanonaddress.
    l_faxdata = faxdata.
    l_faxdatanonaddress = faxdatanonaddress.
    l_pagaddressdata = pagaddressdata.
    l_pagaddressdatanonaddress = pagaddressdatanonaddress.
    l_prtaddressdata = prtaddressdata.
    l_prtaddressdatanonaddress = prtaddressdatanonaddress.
    l_return = return.
    l_rfcaddressdata = rfcaddressdata.
    l_rfcaddressdatanonaddress = rfcaddressdatanonaddress.
    l_rmladdressdata = rmladdressdata.
    l_rmladdressdatanonaddress = rmladdressdatanonaddress.
    l_ssfaddressdata = ssfaddressdata.
    l_ssfaddressdatanonaddress = ssfaddressdatanonaddress.
    l_telefondata = telefondata.
    l_telefondatanonaddress = telefondatanonaddress.
    l_teletexdata = teletexdata.
    l_teletexdatanonaddress = teletexdatanonaddress.
    l_telexdata = telexdata.
    l_telexdatanonaddress = telexdatanonaddress.
    l_uriaddressdata = uriaddressdata.
    l_uriaddressdatanonaddress = uriaddressdatanonaddress.
    l_x400addressdata = x400addressdata.
    l_x400addressdatanonaddress = x400addressdatanonaddress.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_create_from_data( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        businesspartnerextern = l_businesspartnerextern
        centraldata = l_centraldata
        centraldatagroup = l_centraldatagroup
        centraldataorganization = l_centraldataorganization
        centraldataperson = l_centraldataperson
        duplicate_message_type = l_duplicate_message_type
        partnercategory = l_partnercategory
        partnergroup = l_partnergroup
        businesspartner = l_businesspartner
        addressduplicates = l_addressduplicates
        addressnotes = l_addressnotes
        communicationnotes = l_communicationnotes
        communicationnotesnonaddress = l_communicationnotesnonaddress
        communicationusage = l_communicationusage
        communicationusagenonaddress = l_communicationusagenonaddress
        e_maildata = l_e_maildata
        e_maildatanonaddress = l_e_maildatanonaddress
        faxdata = l_faxdata
        faxdatanonaddress = l_faxdatanonaddress
        pagaddressdata = l_pagaddressdata
        pagaddressdatanonaddress = l_pagaddressdatanonaddress
        prtaddressdata = l_prtaddressdata
        prtaddressdatanonaddress = l_prtaddressdatanonaddress
        return = l_return
        rfcaddressdata = l_rfcaddressdata
        rfcaddressdatanonaddress = l_rfcaddressdatanonaddress
        rmladdressdata = l_rmladdressdata
        rmladdressdatanonaddress = l_rmladdressdatanonaddress
        ssfaddressdata = l_ssfaddressdata
        ssfaddressdatanonaddress = l_ssfaddressdatanonaddress
        telefondata = l_telefondata
        telefondatanonaddress = l_telefondatanonaddress
        teletexdata = l_teletexdata
        teletexdatanonaddress = l_teletexdatanonaddress
        telexdata = l_telexdata
        telexdatanonaddress = l_telexdatanonaddress
        uriaddressdata = l_uriaddressdata
        uriaddressdatanonaddress = l_uriaddressdatanonaddress
        x400addressdata = l_x400addressdata
        x400addressdatanonaddress = l_x400addressdatanonaddress ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_CREATE_FROM_DATA'
      EXPORTING
        ACCEPT_ERROR            = l_accept_error
        ADDRESSDATA             = l_addressdata
        BUSINESSPARTNEREXTERN   = l_businesspartnerextern
        CENTRALDATA             = l_centraldata
        CENTRALDATAGROUP        = l_centraldatagroup
        CENTRALDATAORGANIZATION = l_centraldataorganization
        CENTRALDATAPERSON       = l_centraldataperson
        DUPLICATE_MESSAGE_TYPE  = l_duplicate_message_type
        PARTNERCATEGORY         = l_partnercategory
        PARTNERGROUP            = l_partnergroup
      IMPORTING
        BUSINESSPARTNER = l_businesspartner
      TABLES
        ADDRESSDUPLICATES            = l_addressduplicates
        ADDRESSNOTES                 = l_addressnotes
        COMMUNICATIONNOTES           = l_communicationnotes
        COMMUNICATIONNOTESNONADDRESS = l_communicationnotesnonaddress
        COMMUNICATIONUSAGE           = l_communicationusage
        COMMUNICATIONUSAGENONADDRESS = l_communicationusagenonaddress
        E_MAILDATA                   = l_e_maildata
        E_MAILDATANONADDRESS         = l_e_maildatanonaddress
        FAXDATA                      = l_faxdata
        FAXDATANONADDRESS            = l_faxdatanonaddress
        PAGADDRESSDATA               = l_pagaddressdata
        PAGADDRESSDATANONADDRESS     = l_pagaddressdatanonaddress
        PRTADDRESSDATA               = l_prtaddressdata
        PRTADDRESSDATANONADDRESS     = l_prtaddressdatanonaddress
        RETURN                       = l_return
        RFCADDRESSDATA               = l_rfcaddressdata
        RFCADDRESSDATANONADDRESS     = l_rfcaddressdatanonaddress
        RMLADDRESSDATA               = l_rmladdressdata
        RMLADDRESSDATANONADDRESS     = l_rmladdressdatanonaddress
        SSFADDRESSDATA               = l_ssfaddressdata
        SSFADDRESSDATANONADDRESS     = l_ssfaddressdatanonaddress
        TELEFONDATA                  = l_telefondata
        TELEFONDATANONADDRESS        = l_telefondatanonaddress
        TELETEXDATA                  = l_teletexdata
        TELETEXDATANONADDRESS        = l_teletexdatanonaddress
        TELEXDATA                    = l_telexdata
        TELEXDATANONADDRESS          = l_telexdatanonaddress
        URIADDRESSDATA               = l_uriaddressdata
        URIADDRESSDATANONADDRESS     = l_uriaddressdatanonaddress
        X400ADDRESSDATA              = l_x400addressdata
        X400ADDRESSDATANONADDRESS    = l_x400addressdatanonaddress.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_create_from_data( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        businesspartnerextern = l_businesspartnerextern
        centraldata = l_centraldata
        centraldatagroup = l_centraldatagroup
        centraldataorganization = l_centraldataorganization
        centraldataperson = l_centraldataperson
        duplicate_message_type = l_duplicate_message_type
        partnercategory = l_partnercategory
        partnergroup = l_partnergroup
        businesspartner = l_businesspartner
        addressduplicates = l_addressduplicates
        addressnotes = l_addressnotes
        communicationnotes = l_communicationnotes
        communicationnotesnonaddress = l_communicationnotesnonaddress
        communicationusage = l_communicationusage
        communicationusagenonaddress = l_communicationusagenonaddress
        e_maildata = l_e_maildata
        e_maildatanonaddress = l_e_maildatanonaddress
        faxdata = l_faxdata
        faxdatanonaddress = l_faxdatanonaddress
        pagaddressdata = l_pagaddressdata
        pagaddressdatanonaddress = l_pagaddressdatanonaddress
        prtaddressdata = l_prtaddressdata
        prtaddressdatanonaddress = l_prtaddressdatanonaddress
        return = l_return
        rfcaddressdata = l_rfcaddressdata
        rfcaddressdatanonaddress = l_rfcaddressdatanonaddress
        rmladdressdata = l_rmladdressdata
        rmladdressdatanonaddress = l_rmladdressdatanonaddress
        ssfaddressdata = l_ssfaddressdata
        ssfaddressdatanonaddress = l_ssfaddressdatanonaddress
        telefondata = l_telefondata
        telefondatanonaddress = l_telefondatanonaddress
        teletexdata = l_teletexdata
        teletexdatanonaddress = l_teletexdatanonaddress
        telexdata = l_telexdata
        telexdatanonaddress = l_telexdatanonaddress
        uriaddressdata = l_uriaddressdata
        uriaddressdatanonaddress = l_uriaddressdatanonaddress
        x400addressdata = l_x400addressdata
        x400addressdatanonaddress = l_x400addressdatanonaddress ).
    ENDIF.

    businesspartner = l_businesspartner.
    addressduplicates = l_addressduplicates.
    addressnotes = l_addressnotes.
    communicationnotes = l_communicationnotes.
    communicationnotesnonaddress = l_communicationnotesnonaddress.
    communicationusage = l_communicationusage.
    communicationusagenonaddress = l_communicationusagenonaddress.
    e_maildata = l_e_maildata.
    e_maildatanonaddress = l_e_maildatanonaddress.
    faxdata = l_faxdata.
    faxdatanonaddress = l_faxdatanonaddress.
    pagaddressdata = l_pagaddressdata.
    pagaddressdatanonaddress = l_pagaddressdatanonaddress.
    prtaddressdata = l_prtaddressdata.
    prtaddressdatanonaddress = l_prtaddressdatanonaddress.
    return = l_return.
    rfcaddressdata = l_rfcaddressdata.
    rfcaddressdatanonaddress = l_rfcaddressdatanonaddress.
    rmladdressdata = l_rmladdressdata.
    rmladdressdatanonaddress = l_rmladdressdatanonaddress.
    ssfaddressdata = l_ssfaddressdata.
    ssfaddressdatanonaddress = l_ssfaddressdatanonaddress.
    telefondata = l_telefondata.
    telefondatanonaddress = l_telefondatanonaddress.
    teletexdata = l_teletexdata.
    teletexdatanonaddress = l_teletexdatanonaddress.
    telexdata = l_telexdata.
    telexdatanonaddress = l_telexdatanonaddress.
    uriaddressdata = l_uriaddressdata.
    uriaddressdatanonaddress = l_uriaddressdatanonaddress.
    x400addressdata = l_x400addressdata.
    x400addressdatanonaddress = l_x400addressdatanonaddress.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_address_add.
    DATA l_accept_error TYPE BAPI4001_1-ACCEPT_ERR.
    DATA l_addressdata TYPE BAPIBUS1006_ADDRESS.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE.
    DATA l_addressguid TYPE BUT020-GUID.
    DATA l_addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates.
    DATA l_addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage.
    DATA l_bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax.
    DATA l_bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag.
    DATA l_bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt.
    DATA l_bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc.
    DATA l_bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml.
    DATA l_bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp.
    DATA l_bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf.
    DATA l_bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel.
    DATA l_bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx.
    DATA l_bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx.
    DATA l_bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri.
    DATA l_bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse.
    DATA l_bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400.
    DATA l_bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem.
    DATA l_bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_accept_error = accept_error.
    l_addressdata = addressdata.
    l_businesspartner = businesspartner.
    l_duplicate_message_type = duplicate_message_type.
    l_addressduplicates = addressduplicates.
    l_addressusage = addressusage.
    l_bapiadfax = bapiadfax.
    l_bapiadpag = bapiadpag.
    l_bapiadprt = bapiadprt.
    l_bapiadrfc = bapiadrfc.
    l_bapiadrml = bapiadrml.
    l_bapiadsmtp = bapiadsmtp.
    l_bapiadssf = bapiadssf.
    l_bapiadtel = bapiadtel.
    l_bapiadtlx = bapiadtlx.
    l_bapiadttx = bapiadttx.
    l_bapiaduri = bapiaduri.
    l_bapiaduse = bapiaduse.
    l_bapiadx400 = bapiadx400.
    l_bapiad_rem = bapiad_rem.
    l_bapicomrem = bapicomrem.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_address_add( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        businesspartner = l_businesspartner
        duplicate_message_type = l_duplicate_message_type
        addressguid = l_addressguid
        addressduplicates = l_addressduplicates
        addressusage = l_addressusage
        bapiadfax = l_bapiadfax
        bapiadpag = l_bapiadpag
        bapiadprt = l_bapiadprt
        bapiadrfc = l_bapiadrfc
        bapiadrml = l_bapiadrml
        bapiadsmtp = l_bapiadsmtp
        bapiadssf = l_bapiadssf
        bapiadtel = l_bapiadtel
        bapiadtlx = l_bapiadtlx
        bapiadttx = l_bapiadttx
        bapiaduri = l_bapiaduri
        bapiaduse = l_bapiaduse
        bapiadx400 = l_bapiadx400
        bapiad_rem = l_bapiad_rem
        bapicomrem = l_bapicomrem
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_ADDRESS_ADD'
      EXPORTING
        ACCEPT_ERROR           = l_accept_error
        ADDRESSDATA            = l_addressdata
        BUSINESSPARTNER        = l_businesspartner
        DUPLICATE_MESSAGE_TYPE = l_duplicate_message_type
      IMPORTING
        ADDRESSGUID = l_addressguid
      TABLES
        ADDRESSDUPLICATES = l_addressduplicates
        ADDRESSUSAGE      = l_addressusage
        BAPIADFAX         = l_bapiadfax
        BAPIADPAG         = l_bapiadpag
        BAPIADPRT         = l_bapiadprt
        BAPIADRFC         = l_bapiadrfc
        BAPIADRML         = l_bapiadrml
        BAPIADSMTP        = l_bapiadsmtp
        BAPIADSSF         = l_bapiadssf
        BAPIADTEL         = l_bapiadtel
        BAPIADTLX         = l_bapiadtlx
        BAPIADTTX         = l_bapiadttx
        BAPIADURI         = l_bapiaduri
        BAPIADUSE         = l_bapiaduse
        BAPIADX400        = l_bapiadx400
        BAPIAD_REM        = l_bapiad_rem
        BAPICOMREM        = l_bapicomrem
        RETURN            = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_address_add( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        businesspartner = l_businesspartner
        duplicate_message_type = l_duplicate_message_type
        addressguid = l_addressguid
        addressduplicates = l_addressduplicates
        addressusage = l_addressusage
        bapiadfax = l_bapiadfax
        bapiadpag = l_bapiadpag
        bapiadprt = l_bapiadprt
        bapiadrfc = l_bapiadrfc
        bapiadrml = l_bapiadrml
        bapiadsmtp = l_bapiadsmtp
        bapiadssf = l_bapiadssf
        bapiadtel = l_bapiadtel
        bapiadtlx = l_bapiadtlx
        bapiadttx = l_bapiadttx
        bapiaduri = l_bapiaduri
        bapiaduse = l_bapiaduse
        bapiadx400 = l_bapiadx400
        bapiad_rem = l_bapiad_rem
        bapicomrem = l_bapicomrem
        return = l_return ).
    ENDIF.

    addressguid = l_addressguid.
    addressduplicates = l_addressduplicates.
    addressusage = l_addressusage.
    bapiadfax = l_bapiadfax.
    bapiadpag = l_bapiadpag.
    bapiadprt = l_bapiadprt.
    bapiadrfc = l_bapiadrfc.
    bapiadrml = l_bapiadrml.
    bapiadsmtp = l_bapiadsmtp.
    bapiadssf = l_bapiadssf.
    bapiadtel = l_bapiadtel.
    bapiadtlx = l_bapiadtlx.
    bapiadttx = l_bapiadttx.
    bapiaduri = l_bapiaduri.
    bapiaduse = l_bapiaduse.
    bapiadx400 = l_bapiadx400.
    bapiad_rem = l_bapiad_rem.
    bapicomrem = l_bapicomrem.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_address_change.
    DATA l_accept_error TYPE BAPI4001_1-ACCEPT_ERR.
    DATA l_addressdata TYPE BAPIBUS1006_ADDRESS.
    DATA l_addressdata_x TYPE BAPIBUS1006_ADDRESS_X.
    DATA l_addressguid TYPE BUT020-GUID.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_duplicate_message_type TYPE BAPIBUS1006_HEAD-CONTROLDUPLICATEMESSAGE.
    DATA l_addressduplicates TYPE zif_zcrm_types=>tt_bapibus1006_address_duplicates.
    DATA l_addressusage TYPE zif_zcrm_types=>tt_bapibus1006_addressusage.
    DATA l_addressusage_x TYPE zif_zcrm_types=>tt_bapibus1006_addressusage_x.
    DATA l_bapiadfax TYPE zif_zcrm_types=>tt_bapiadfax.
    DATA l_bapiadfax_x TYPE zif_zcrm_types=>tt_bapiadfaxx.
    DATA l_bapiadpag TYPE zif_zcrm_types=>tt_bapiadpag.
    DATA l_bapiadpag_x TYPE zif_zcrm_types=>tt_bapiadpagx.
    DATA l_bapiadprt TYPE zif_zcrm_types=>tt_bapiadprt.
    DATA l_bapiadprt_x TYPE zif_zcrm_types=>tt_bapiadprtx.
    DATA l_bapiadrfc TYPE zif_zcrm_types=>tt_bapiadrfc.
    DATA l_bapiadrfc_x TYPE zif_zcrm_types=>tt_bapiadrfcx.
    DATA l_bapiadrml TYPE zif_zcrm_types=>tt_bapiadrml.
    DATA l_bapiadrml_x TYPE zif_zcrm_types=>tt_bapiadrmlx.
    DATA l_bapiadsmtp TYPE zif_zcrm_types=>tt_bapiadsmtp.
    DATA l_bapiadsmt_x TYPE zif_zcrm_types=>tt_bapiadsmtx.
    DATA l_bapiadssf TYPE zif_zcrm_types=>tt_bapiadssf.
    DATA l_bapiadssf_x TYPE zif_zcrm_types=>tt_bapiadssfx.
    DATA l_bapiadtel TYPE zif_zcrm_types=>tt_bapiadtel.
    DATA l_bapiadtel_x TYPE zif_zcrm_types=>tt_bapiadtelx.
    DATA l_bapiadtlx TYPE zif_zcrm_types=>tt_bapiadtlx.
    DATA l_bapiadtlx_x TYPE zif_zcrm_types=>tt_bapiadtlxx.
    DATA l_bapiadttx TYPE zif_zcrm_types=>tt_bapiadttx.
    DATA l_bapiadttx_x TYPE zif_zcrm_types=>tt_bapiadttxx.
    DATA l_bapiaduri TYPE zif_zcrm_types=>tt_bapiaduri.
    DATA l_bapiaduri_x TYPE zif_zcrm_types=>tt_bapiadurix.
    DATA l_bapiaduse TYPE zif_zcrm_types=>tt_bapiaduse.
    DATA l_bapiaduse_x TYPE zif_zcrm_types=>tt_bapiadusex.
    DATA l_bapiadversorg TYPE zif_zcrm_types=>tt_bapiad1vd.
    DATA l_bapiadversorg_x TYPE zif_zcrm_types=>tt_bapiad1vdx.
    DATA l_bapiadverspers TYPE zif_zcrm_types=>tt_bapiad2vd.
    DATA l_bapiadverspers_x TYPE zif_zcrm_types=>tt_bapiad2vdx.
    DATA l_bapiadx400 TYPE zif_zcrm_types=>tt_bapiadx400.
    DATA l_bapiadx40_x TYPE zif_zcrm_types=>tt_bapiadx40x.
    DATA l_bapiad_rem TYPE zif_zcrm_types=>tt_bapiad_rem.
    DATA l_bapiad_re_x TYPE zif_zcrm_types=>tt_bapiad_rex.
    DATA l_bapicomrem TYPE zif_zcrm_types=>tt_bapicomrem.
    DATA l_bapicomre_x TYPE zif_zcrm_types=>tt_bapicomrex.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_accept_error = accept_error.
    l_addressdata = addressdata.
    l_addressdata_x = addressdata_x.
    l_addressguid = addressguid.
    l_businesspartner = businesspartner.
    l_duplicate_message_type = duplicate_message_type.
    l_addressduplicates = addressduplicates.
    l_addressusage = addressusage.
    l_addressusage_x = addressusage_x.
    l_bapiadfax = bapiadfax.
    l_bapiadfax_x = bapiadfax_x.
    l_bapiadpag = bapiadpag.
    l_bapiadpag_x = bapiadpag_x.
    l_bapiadprt = bapiadprt.
    l_bapiadprt_x = bapiadprt_x.
    l_bapiadrfc = bapiadrfc.
    l_bapiadrfc_x = bapiadrfc_x.
    l_bapiadrml = bapiadrml.
    l_bapiadrml_x = bapiadrml_x.
    l_bapiadsmtp = bapiadsmtp.
    l_bapiadsmt_x = bapiadsmt_x.
    l_bapiadssf = bapiadssf.
    l_bapiadssf_x = bapiadssf_x.
    l_bapiadtel = bapiadtel.
    l_bapiadtel_x = bapiadtel_x.
    l_bapiadtlx = bapiadtlx.
    l_bapiadtlx_x = bapiadtlx_x.
    l_bapiadttx = bapiadttx.
    l_bapiadttx_x = bapiadttx_x.
    l_bapiaduri = bapiaduri.
    l_bapiaduri_x = bapiaduri_x.
    l_bapiaduse = bapiaduse.
    l_bapiaduse_x = bapiaduse_x.
    l_bapiadversorg = bapiadversorg.
    l_bapiadversorg_x = bapiadversorg_x.
    l_bapiadverspers = bapiadverspers.
    l_bapiadverspers_x = bapiadverspers_x.
    l_bapiadx400 = bapiadx400.
    l_bapiadx40_x = bapiadx40_x.
    l_bapiad_rem = bapiad_rem.
    l_bapiad_re_x = bapiad_re_x.
    l_bapicomrem = bapicomrem.
    l_bapicomre_x = bapicomre_x.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_address_change( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        addressdata_x = l_addressdata_x
        addressguid = l_addressguid
        businesspartner = l_businesspartner
        duplicate_message_type = l_duplicate_message_type
        addressduplicates = l_addressduplicates
        addressusage = l_addressusage
        addressusage_x = l_addressusage_x
        bapiadfax = l_bapiadfax
        bapiadfax_x = l_bapiadfax_x
        bapiadpag = l_bapiadpag
        bapiadpag_x = l_bapiadpag_x
        bapiadprt = l_bapiadprt
        bapiadprt_x = l_bapiadprt_x
        bapiadrfc = l_bapiadrfc
        bapiadrfc_x = l_bapiadrfc_x
        bapiadrml = l_bapiadrml
        bapiadrml_x = l_bapiadrml_x
        bapiadsmtp = l_bapiadsmtp
        bapiadsmt_x = l_bapiadsmt_x
        bapiadssf = l_bapiadssf
        bapiadssf_x = l_bapiadssf_x
        bapiadtel = l_bapiadtel
        bapiadtel_x = l_bapiadtel_x
        bapiadtlx = l_bapiadtlx
        bapiadtlx_x = l_bapiadtlx_x
        bapiadttx = l_bapiadttx
        bapiadttx_x = l_bapiadttx_x
        bapiaduri = l_bapiaduri
        bapiaduri_x = l_bapiaduri_x
        bapiaduse = l_bapiaduse
        bapiaduse_x = l_bapiaduse_x
        bapiadversorg = l_bapiadversorg
        bapiadversorg_x = l_bapiadversorg_x
        bapiadverspers = l_bapiadverspers
        bapiadverspers_x = l_bapiadverspers_x
        bapiadx400 = l_bapiadx400
        bapiadx40_x = l_bapiadx40_x
        bapiad_rem = l_bapiad_rem
        bapiad_re_x = l_bapiad_re_x
        bapicomrem = l_bapicomrem
        bapicomre_x = l_bapicomre_x
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_ADDRESS_CHANGE'
      EXPORTING
        ACCEPT_ERROR           = l_accept_error
        ADDRESSDATA            = l_addressdata
        ADDRESSDATA_X          = l_addressdata_x
        ADDRESSGUID            = l_addressguid
        BUSINESSPARTNER        = l_businesspartner
        DUPLICATE_MESSAGE_TYPE = l_duplicate_message_type
      TABLES
        ADDRESSDUPLICATES = l_addressduplicates
        ADDRESSUSAGE      = l_addressusage
        ADDRESSUSAGE_X    = l_addressusage_x
        BAPIADFAX         = l_bapiadfax
        BAPIADFAX_X       = l_bapiadfax_x
        BAPIADPAG         = l_bapiadpag
        BAPIADPAG_X       = l_bapiadpag_x
        BAPIADPRT         = l_bapiadprt
        BAPIADPRT_X       = l_bapiadprt_x
        BAPIADRFC         = l_bapiadrfc
        BAPIADRFC_X       = l_bapiadrfc_x
        BAPIADRML         = l_bapiadrml
        BAPIADRML_X       = l_bapiadrml_x
        BAPIADSMTP        = l_bapiadsmtp
        BAPIADSMT_X       = l_bapiadsmt_x
        BAPIADSSF         = l_bapiadssf
        BAPIADSSF_X       = l_bapiadssf_x
        BAPIADTEL         = l_bapiadtel
        BAPIADTEL_X       = l_bapiadtel_x
        BAPIADTLX         = l_bapiadtlx
        BAPIADTLX_X       = l_bapiadtlx_x
        BAPIADTTX         = l_bapiadttx
        BAPIADTTX_X       = l_bapiadttx_x
        BAPIADURI         = l_bapiaduri
        BAPIADURI_X       = l_bapiaduri_x
        BAPIADUSE         = l_bapiaduse
        BAPIADUSE_X       = l_bapiaduse_x
        BAPIADVERSORG     = l_bapiadversorg
        BAPIADVERSORG_X   = l_bapiadversorg_x
        BAPIADVERSPERS    = l_bapiadverspers
        BAPIADVERSPERS_X  = l_bapiadverspers_x
        BAPIADX400        = l_bapiadx400
        BAPIADX40_X       = l_bapiadx40_x
        BAPIAD_REM        = l_bapiad_rem
        BAPIAD_RE_X       = l_bapiad_re_x
        BAPICOMREM        = l_bapicomrem
        BAPICOMRE_X       = l_bapicomre_x
        RETURN            = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_address_change( CHANGING
        accept_error = l_accept_error
        addressdata = l_addressdata
        addressdata_x = l_addressdata_x
        addressguid = l_addressguid
        businesspartner = l_businesspartner
        duplicate_message_type = l_duplicate_message_type
        addressduplicates = l_addressduplicates
        addressusage = l_addressusage
        addressusage_x = l_addressusage_x
        bapiadfax = l_bapiadfax
        bapiadfax_x = l_bapiadfax_x
        bapiadpag = l_bapiadpag
        bapiadpag_x = l_bapiadpag_x
        bapiadprt = l_bapiadprt
        bapiadprt_x = l_bapiadprt_x
        bapiadrfc = l_bapiadrfc
        bapiadrfc_x = l_bapiadrfc_x
        bapiadrml = l_bapiadrml
        bapiadrml_x = l_bapiadrml_x
        bapiadsmtp = l_bapiadsmtp
        bapiadsmt_x = l_bapiadsmt_x
        bapiadssf = l_bapiadssf
        bapiadssf_x = l_bapiadssf_x
        bapiadtel = l_bapiadtel
        bapiadtel_x = l_bapiadtel_x
        bapiadtlx = l_bapiadtlx
        bapiadtlx_x = l_bapiadtlx_x
        bapiadttx = l_bapiadttx
        bapiadttx_x = l_bapiadttx_x
        bapiaduri = l_bapiaduri
        bapiaduri_x = l_bapiaduri_x
        bapiaduse = l_bapiaduse
        bapiaduse_x = l_bapiaduse_x
        bapiadversorg = l_bapiadversorg
        bapiadversorg_x = l_bapiadversorg_x
        bapiadverspers = l_bapiadverspers
        bapiadverspers_x = l_bapiadverspers_x
        bapiadx400 = l_bapiadx400
        bapiadx40_x = l_bapiadx40_x
        bapiad_rem = l_bapiad_rem
        bapiad_re_x = l_bapiad_re_x
        bapicomrem = l_bapicomrem
        bapicomre_x = l_bapicomre_x
        return = l_return ).
    ENDIF.

    addressduplicates = l_addressduplicates.
    addressusage = l_addressusage.
    addressusage_x = l_addressusage_x.
    bapiadfax = l_bapiadfax.
    bapiadfax_x = l_bapiadfax_x.
    bapiadpag = l_bapiadpag.
    bapiadpag_x = l_bapiadpag_x.
    bapiadprt = l_bapiadprt.
    bapiadprt_x = l_bapiadprt_x.
    bapiadrfc = l_bapiadrfc.
    bapiadrfc_x = l_bapiadrfc_x.
    bapiadrml = l_bapiadrml.
    bapiadrml_x = l_bapiadrml_x.
    bapiadsmtp = l_bapiadsmtp.
    bapiadsmt_x = l_bapiadsmt_x.
    bapiadssf = l_bapiadssf.
    bapiadssf_x = l_bapiadssf_x.
    bapiadtel = l_bapiadtel.
    bapiadtel_x = l_bapiadtel_x.
    bapiadtlx = l_bapiadtlx.
    bapiadtlx_x = l_bapiadtlx_x.
    bapiadttx = l_bapiadttx.
    bapiadttx_x = l_bapiadttx_x.
    bapiaduri = l_bapiaduri.
    bapiaduri_x = l_bapiaduri_x.
    bapiaduse = l_bapiaduse.
    bapiaduse_x = l_bapiaduse_x.
    bapiadversorg = l_bapiadversorg.
    bapiadversorg_x = l_bapiadversorg_x.
    bapiadverspers = l_bapiadverspers.
    bapiadverspers_x = l_bapiadverspers_x.
    bapiadx400 = l_bapiadx400.
    bapiadx40_x = l_bapiadx40_x.
    bapiad_rem = l_bapiad_rem.
    bapiad_re_x = l_bapiad_re_x.
    bapicomrem = l_bapicomrem.
    bapicomre_x = l_bapicomre_x.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_role_add.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_businesspartnerrole TYPE BAPIBUS1006_HEAD-PARTNERROLE.
    DATA l_differentiationtypevalue TYPE BAPIBUS1006_ROLES-DIFFTYPEVALUE.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_businesspartner = businesspartner.
    l_businesspartnerrole = businesspartnerrole.
    l_differentiationtypevalue = differentiationtypevalue.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_role_add( CHANGING
        businesspartner = l_businesspartner
        businesspartnerrole = l_businesspartnerrole
        differentiationtypevalue = l_differentiationtypevalue
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_ROLE_ADD'
      EXPORTING
        BUSINESSPARTNER          = l_businesspartner
        BUSINESSPARTNERROLE      = l_businesspartnerrole
        DIFFERENTIATIONTYPEVALUE = l_differentiationtypevalue
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_role_add( CHANGING
        businesspartner = l_businesspartner
        businesspartnerrole = l_businesspartnerrole
        differentiationtypevalue = l_differentiationtypevalue
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_role_remove.
    DATA l_all_businesspartnerroles TYPE BAPIBUS1006_X-MARK.
    DATA l_all_differentiationtypevalues TYPE BAPIBUS1006_X-MARK.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_businesspartnerrole TYPE BAPIBUS1006_BPROLES-PARTNERROLE.
    DATA l_businesspartnerrolecategory TYPE BAPIBUS1006_BPROLES-PARTNERROLECATEGORY.
    DATA l_differentiationtypevalue TYPE BAPIBUS1006_BPROLES-DIFFTYPEVALUE.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_all_businesspartnerroles = all_businesspartnerroles.
    l_all_differentiationtypevalues = all_differentiationtypevalues.
    l_businesspartner = businesspartner.
    l_businesspartnerrole = businesspartnerrole.
    l_businesspartnerrolecategory = businesspartnerrolecategory.
    l_differentiationtypevalue = differentiationtypevalue.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_role_remove( CHANGING
        all_businesspartnerroles = l_all_businesspartnerroles
        all_differentiationtypevalues = l_all_differentiationtypevalues
        businesspartner = l_businesspartner
        businesspartnerrole = l_businesspartnerrole
        businesspartnerrolecategory = l_businesspartnerrolecategory
        differentiationtypevalue = l_differentiationtypevalue
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_ROLE_REMOVE'
      EXPORTING
        ALL_BUSINESSPARTNERROLES      = l_all_businesspartnerroles
        ALL_DIFFERENTIATIONTYPEVALUES = l_all_differentiationtypevalues
        BUSINESSPARTNER               = l_businesspartner
        BUSINESSPARTNERROLE           = l_businesspartnerrole
        BUSINESSPARTNERROLECATEGORY   = l_businesspartnerrolecategory
        DIFFERENTIATIONTYPEVALUE      = l_differentiationtypevalue
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_role_remove( CHANGING
        all_businesspartnerroles = l_all_businesspartnerroles
        all_differentiationtypevalues = l_all_differentiationtypevalues
        businesspartner = l_businesspartner
        businesspartnerrole = l_businesspartnerrole
        businesspartnerrolecategory = l_businesspartnerrolecategory
        differentiationtypevalue = l_differentiationtypevalue
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_relationship_create.
    " BAPI_BUPA_RELATIONSHIP_CREATE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_tax_add.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_taxnumber TYPE BAPIBUS1006TAX-TAXNUMBER.
    DATA l_taxtype TYPE BAPIBUS1006TAX-TAXTYPE.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_businesspartner = businesspartner.
    l_taxnumber = taxnumber.
    l_taxtype = taxtype.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_tax_add( CHANGING
        businesspartner = l_businesspartner
        taxnumber = l_taxnumber
        taxtype = l_taxtype
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_TAX_ADD'
      EXPORTING
        BUSINESSPARTNER = l_businesspartner
        TAXNUMBER       = l_taxnumber
        TAXTYPE         = l_taxtype
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_tax_add( CHANGING
        businesspartner = l_businesspartner
        taxnumber = l_taxnumber
        taxtype = l_taxtype
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_bankdetail_add.
    DATA l_bankdetaildata TYPE BAPIBUS1006_BANKDETAIL.
    DATA l_bankdetailid TYPE BAPIBUS1006_HEAD-BANKDETAILID.
    DATA l_businesspartner TYPE BAPIBUS1006_HEAD-BPARTNER.
    DATA l_bankdetailidout TYPE BAPIBUS1006_HEAD-BANKDETAILID.
    DATA l_return TYPE zif_zcrm_types=>tt_bapiret2.
    l_bankdetaildata = bankdetaildata.
    l_bankdetailid = bankdetailid.
    l_businesspartner = businesspartner.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_bupa_bankdetail_add( CHANGING
        bankdetaildata = l_bankdetaildata
        bankdetailid = l_bankdetailid
        businesspartner = l_businesspartner
        bankdetailidout = l_bankdetailidout
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_BUPA_BANKDETAIL_ADD'
      EXPORTING
        BANKDETAILDATA  = l_bankdetaildata
        BANKDETAILID    = l_bankdetailid
        BUSINESSPARTNER = l_businesspartner
      IMPORTING
        BANKDETAILIDOUT = l_bankdetailidout
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_bupa_bankdetail_add( CHANGING
        bankdetaildata = l_bankdetaildata
        bankdetailid = l_bankdetailid
        businesspartner = l_businesspartner
        bankdetailidout = l_bankdetailidout
        return = l_return ).
    ENDIF.

    bankdetailidout = l_bankdetailidout.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zcrm_bp~bupa_fs_change_from_data.
    " BAPI_BUPA_FS_CHANGE_FROM_DATA: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zcrm_error( ).
  ENDMETHOD.

ENDCLASS.
