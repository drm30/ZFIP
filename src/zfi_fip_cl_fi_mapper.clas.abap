class ZFI_FIP_CL_FI_MAPPER definition
  public
  create public .

public section.

  methods MAP
    importing
      !IS_DATA type ZFI_FIP_IF_TYPES=>TY_S_DATA
    exporting
      !ES_HEADER type BAPIACHE09
      !ET_ACCOUNT_GL type BAPIACGL09_TAB
      !ET_RECEIVABLE type BAPIACAR09_TAB
      !ET_TAX type BAPIACTX09_TAB
      !ET_AMOUNT type BAPIACCR09_TAB .
protected section.
private section.
ENDCLASS.



CLASS ZFI_FIP_CL_FI_MAPPER IMPLEMENTATION.


  METHOD map.


    CLEAR: es_header,
           et_account_gl,
           et_receivable,
           et_tax,
           et_amount.

    es_header-comp_code  = is_data-company_code.
    es_header-doc_type   = 'DR'.
    es_header-username = sy-uname.
    es_header-doc_date   = is_data-document_date.
    es_header-pstng_date = is_data-document_date.
    es_header-fisc_year  = is_data-document_date(4).
    es_header-fis_period = is_data-document_date+4(2).

    "es_header-obj_type   = 'BKPFF'.
    "es_header-obj_key    = is_data-document_number.
    "es_header-obj_sys    = sy-sysid.

    es_header-ref_doc_no = is_data-document_number.
    es_header-header_txt = is_data-campaign_name.

    "es_header-currency   = is_data-currency.

    DATA l_itemno TYPE posnr_acc.

    l_itemno = 1.

    " 1. Position Customer
    INSERT VALUE bapiacar09(
      itemno_acc = l_itemno
      customer  = CONV kunnr( |{ is_data-account_number ALPHA = IN }| )
      alloc_nmbr = is_data-campaign_id
      item_text  = is_data-campaign_name
      "bline_date = is_data-due_date
      "pmnttrms   = '0000'

      "ref_key_1  = is_data-company_name
      "ref_key_2  = is_data-contact_name
      "ref_key_3  = is_data-contact_email
    ) INTO TABLE et_receivable.


    INSERT VALUE bapiaccr09(
      itemno_acc = l_itemno
      currency = is_data-currency
      amt_doccur = - is_data-gross_amount
      amt_base = - is_data-gross_amount
      tax_amt = - is_data-tax_amount
    ) INTO TABLE et_amount.

    "-curr_type  = curtp10.

    l_itemno = l_itemno + 1.

    " 2. Position GL account
    INSERT VALUE bapiacgl09(
      itemno_acc = l_itemno
      gl_account = is_data-gl_account
      item_text  = is_data-campaign_name
      "tax_code   = 'AC'
      alloc_nmbr = is_data-campaign_id
    ) INTO TABLE et_account_gl.


    INSERT VALUE bapiaccr09(
      itemno_acc = l_itemno
      currency = is_data-currency
      amt_doccur = is_data-net_amount
      amt_base = is_data-net_amount
      ) INTO TABLE et_amount.


    " 3. Position Tax
    l_itemno = l_itemno + 1.

    INSERT VALUE bapiactx09(
      itemno_acc = l_itemno
      tax_code   = 'AC'

    ) INTO TABLE et_tax.

    INSERT VALUE bapiaccr09(
      itemno_acc = l_itemno
      currency = is_data-currency
      amt_doccur = is_data-tax_amount
      amt_base = is_data-tax_amount
      ) INTO TABLE et_amount.

  ENDMETHOD.
ENDCLASS.
