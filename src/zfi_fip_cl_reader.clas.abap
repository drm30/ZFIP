class ZFI_FIP_CL_READER definition
  public
  create public .

public section.

  methods CONSTRUCTOR .
  methods READ
    importing
      !I_FILE type RLGRAP-FILENAME
      !I_BUKRS type BUKRS
      !I_SAKNR type SAKNR
    returning
      value(RT_DATA) type ZFI_FIP_IF_TYPES=>TY_T_DATA .



protected section.
  PRIVATE SECTION.

ENDCLASS.



CLASS ZFI_FIP_CL_READER IMPLEMENTATION.


  METHOD CONSTRUCTOR.
  ENDMETHOD.


  METHOD read.
    TYPES: BEGIN OF ty_csv_raw,
             document_type       TYPE string,
             document_number     TYPE string,
             document_date       TYPE string,
             due_date            TYPE string,
             account_number      TYPE string,
             company_name        TYPE string,
             contact_name        TYPE string,
             contact_email       TYPE string,
             billing_street      TYPE string,
             billing_postal_code TYPE string,
             billing_city        TYPE string,
             billing_country     TYPE string,
             vat_id              TYPE string,
             campaign_id         TYPE string,
             campaign_name       TYPE string,
             template_name       TYPE string,
             start_date          TYPE string,
             end_date            TYPE string,
             landing_page_url    TYPE string,
             currency            TYPE string,
             total_budget        TYPE string,
             retailer_share      TYPE string,
             manufacturer_share  TYPE string,
             net_amount          TYPE string,
             tax_rate            TYPE string,
             tax_amount          TYPE string,
             gross_amount        TYPE string,
             sales_manager       TYPE string,
           END OF ty_csv_raw.

    TYPES ty_t_csv_raw TYPE STANDARD TABLE OF ty_csv_raw WITH DEFAULT KEY.

    DATA lt_lines TYPE STANDARD TABLE OF string.
    DATA lv_line  TYPE string.
    DATA lt_raw   TYPE ty_t_csv_raw.

    DATA ls_bsd TYPE zfi_fip_if_types=>ty_s_bel.

    CALL METHOD cl_gui_frontend_services=>gui_upload
      EXPORTING
        filename = CONV #( i_file )
        filetype = 'ASC'
        codepage = '4110'
      CHANGING
        data_tab = lt_lines.

    LOOP AT lt_lines INTO lv_line.
      IF sy-tabix = 1.
        CONTINUE.
      ENDIF.

      DATA(ls_raw) = VALUE ty_csv_raw( ).

      SPLIT lv_line AT ',' INTO
        ls_raw-document_type
        ls_raw-document_number
        ls_raw-document_date
        ls_raw-due_date
        ls_raw-account_number
        ls_raw-company_name
        ls_raw-contact_name
        ls_raw-contact_email
        ls_raw-billing_street
        ls_raw-billing_postal_code
        ls_raw-billing_city
        ls_raw-billing_country
        ls_raw-vat_id
        ls_raw-campaign_id
        ls_raw-campaign_name
        ls_raw-template_name
        ls_raw-start_date
        ls_raw-end_date
        ls_raw-landing_page_url
        ls_raw-currency
        ls_raw-total_budget
        ls_raw-retailer_share
        ls_raw-manufacturer_share
        ls_raw-net_amount
        ls_raw-tax_rate
        ls_raw-tax_amount
        ls_raw-gross_amount
        ls_raw-sales_manager.

      APPEND ls_raw TO lt_raw.
    ENDLOOP.


    LOOP AT lt_raw INTO ls_raw.

      DATA(ls_data) = VALUE zfi_fip_if_types=>ty_s_data(  ).

      ls_data-company_code = i_bukrs.
      ls_data-gl_account = i_saknr.

      "Direkte Zuweisungen
      ls_data-document_type        = ls_raw-document_type.
      ls_data-document_number      = ls_raw-document_number.
      REPLACE ALL OCCURRENCES OF '-' IN ls_raw-document_date WITH ''.
      CONDENSE ls_raw-document_date NO-GAPS.
      ls_data-document_date        = ls_raw-document_date.
      REPLACE ALL OCCURRENCES OF '-' IN ls_raw-due_date WITH ''.
      CONDENSE ls_raw-due_date NO-GAPS.
      ls_data-due_date             = ls_raw-due_date.
      ls_data-account_number       = ls_raw-account_number.
      ls_data-company_name         = ls_raw-company_name.
      ls_data-contact_name         = ls_raw-contact_name.
      ls_data-contact_email        = ls_raw-contact_email.
      ls_data-billing_street       = ls_raw-billing_street.
      ls_data-billing_postal_code  = ls_raw-billing_postal_code.
      ls_data-billing_city         = ls_raw-billing_city.
      ls_data-billing_country      = ls_raw-billing_country.
      ls_data-vat_id               = ls_raw-vat_id.
      ls_data-campaign_id          = ls_raw-campaign_id.
      ls_data-campaign_name        = ls_raw-campaign_name.
      ls_data-template_name        = ls_raw-template_name.

      REPLACE ALL OCCURRENCES OF '-' IN ls_raw-start_date WITH ''.
      CONDENSE ls_raw-start_date NO-GAPS.

      ls_data-start_date           = ls_raw-start_date.

      REPLACE ALL OCCURRENCES OF '-' IN ls_raw-end_date WITH ''.
      CONDENSE ls_raw-end_date NO-GAPS.

      ls_data-end_date             = ls_raw-end_date.
      ls_data-landing_page_url     = ls_raw-landing_page_url.
      ls_data-currency             = ls_raw-currency.
      ls_data-sales_manager        = ls_raw-sales_manager.

      "Zahlen konvertieren (ABAP macht das automatisch)
      ls_data-total_budget         = ls_raw-total_budget.
      ls_data-retailer_share       = ls_raw-retailer_share.
      ls_data-manufacturer_share   = ls_raw-manufacturer_share.
      ls_data-net_amount           = ls_raw-net_amount.
      ls_data-tax_rate             = ls_raw-tax_rate.
      ls_data-tax_amount           = ls_raw-tax_amount.
      ls_data-gross_amount         = ls_raw-gross_amount.

      APPEND ls_data TO rt_data.

    ENDLOOP.

    LOOP AT  rt_data ASSIGNING FIELD-SYMBOL(<s_data>).

      CLEAR ls_bsd.

      SELECT SINGLE * FROM bsid
                      INTO CORRESPONDING FIELDS OF ls_bsd
                     WHERE bukrs = <s_data>-bukrs
                          AND kunnr = <s_data>-account_number
                          AND xblnr = <s_data>-document_number.
      IF sy-subrc <> 0.
        SELECT SINGLE * FROM bsad
                       INTO CORRESPONDING FIELDS OF ls_bsd
                      WHERE bukrs = <s_data>-bukrs
                           AND kunnr = <s_data>-account_number
                           AND xblnr = <s_data>-document_number.
      ENDIF.
      MOVE-CORRESPONDING     ls_bsd TO <s_data>.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
