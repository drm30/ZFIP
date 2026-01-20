CLASS zfi_fip_cl_fi_mapper DEFINITION PUBLIC CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS:
      map IMPORTING is_csv TYPE ZFI_FIP_IF_TYPES=>ty_s_csv
          EXPORTING es_header TYPE bapiache09
                    et_acc    TYPE bapiacap09_tab
                    et_gl     TYPE bapiacgl09_tab.
ENDCLASS.

CLASS zfi_fip_cl_fi_mapper IMPLEMENTATION.

  METHOD map.

    CLEAR: es_header, et_acc, et_gl.

    es_header-obj_type   = 'BKPFF'.
    es_header-obj_key    = is_csv-document_number.
    es_header-obj_sys    = sy-sysid.
    es_header-doc_date   = is_csv-document_date.
    es_header-pstng_date = is_csv-document_date.
    es_header-fisc_year  = is_csv-document_date(4).
    es_header-fis_period = is_csv-document_date+4(2).
    es_header-doc_type   = is_csv-document_type.
    es_header-ref_doc_no = is_csv-document_number.
    es_header-header_txt = is_csv-campaign_name.
    es_header-comp_code  = '1000'.
    "es_header-currency   = is_csv-currency.

    APPEND VALUE bapiacap09(
      itemno_acc = '0000000001'
      vendor_no  = is_csv-account_number
      alloc_nmbr = is_csv-campaign_id
      item_text  = is_csv-campaign_name
      bline_date = is_csv-due_date
      pmnttrms   = '0000'
      ref_key_1  = is_csv-company_name
      ref_key_2  = is_csv-contact_name
      ref_key_3  = is_csv-contact_email
    ) TO et_acc.

    APPEND VALUE bapiacgl09(
      itemno_acc = '0000000002'
      gl_account = '840000'
      item_text  = is_csv-campaign_name
      "amount     = is_csv-net_amount
      tax_code   = 'A1'
      ref_key_1  = is_csv-template_name
      ref_key_2  = is_csv-start_date
      ref_key_3  = is_csv-end_date
    ) TO et_gl.

    APPEND VALUE bapiacgl09(
      itemno_acc = '0000000003'
      item_text  = is_csv-campaign_name
      "amount     = is_csv-tax_amount
      tax_code   = 'A1'
    ) TO et_gl.

  ENDMETHOD.

ENDCLASS.
