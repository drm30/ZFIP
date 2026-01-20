class ZFI_FIP_CL_READER definition
  public
  create public .

public section.

  methods CONSTRUCTOR .
  methods READ
    importing
      !IV_FILE type RLGRAP-FILENAME
    returning
      value(RT_CSV) type ZFI_FIP_IF_TYPES=>TY_T_CSV .
  PRIVATE SECTION.

ENDCLASS.



CLASS ZFI_FIP_CL_READER IMPLEMENTATION.


  METHOD CONSTRUCTOR.
  ENDMETHOD.


  METHOD READ.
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

  CALL METHOD cl_gui_frontend_services=>gui_upload
    EXPORTING
      filename = CONV #( iv_file )
      filetype = 'ASC'
      codepage = '4110'
    CHANGING
      data_tab = lt_lines.

  LOOP AT lt_lines INTO lv_line.
    IF sy-tabix = 1.
      CONTINUE. "Header Ã¼berspringen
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

    DATA(ls_csv) = VALUE zfi_fip_if_types=>ty_s_csv(  ).

    "Direkte Zuweisungen
    ls_csv-document_type        = ls_raw-document_type.
    ls_csv-document_number      = ls_raw-document_number.
    REPLACE ALL OCCURRENCES OF '-' IN ls_raw-document_date WITH ''.
    CONDENSE ls_raw-document_date NO-GAPS.
    ls_csv-document_date        = ls_raw-document_date.
    REPLACE ALL OCCURRENCES OF '-' IN ls_raw-due_date WITH ''.
    CONDENSE ls_raw-due_date NO-GAPS.
    ls_csv-due_date             = ls_raw-due_date.
    ls_csv-account_number       = ls_raw-account_number.
    ls_csv-company_name         = ls_raw-company_name.
    ls_csv-contact_name         = ls_raw-contact_name.
    ls_csv-contact_email        = ls_raw-contact_email.
    ls_csv-billing_street       = ls_raw-billing_street.
    ls_csv-billing_postal_code  = ls_raw-billing_postal_code.
    ls_csv-billing_city         = ls_raw-billing_city.
    ls_csv-billing_country      = ls_raw-billing_country.
    ls_csv-vat_id               = ls_raw-vat_id.
    ls_csv-campaign_id          = ls_raw-campaign_id.
    ls_csv-campaign_name        = ls_raw-campaign_name.
    ls_csv-template_name        = ls_raw-template_name.

    REPLACE ALL OCCURRENCES OF '-' IN ls_raw-start_date WITH ''.
    CONDENSE ls_raw-start_date NO-GAPS.

    ls_csv-start_date           = ls_raw-start_date.

        REPLACE ALL OCCURRENCES OF '-' IN ls_raw-end_date WITH ''.
    CONDENSE ls_raw-end_date NO-GAPS.

    ls_csv-end_date             = ls_raw-end_date.
    ls_csv-landing_page_url     = ls_raw-landing_page_url.
    ls_csv-currency             = ls_raw-currency.
    ls_csv-sales_manager        = ls_raw-sales_manager.

    "Zahlen konvertieren (ABAP macht das automatisch)
    ls_csv-total_budget         = ls_raw-total_budget.
    ls_csv-retailer_share       = ls_raw-retailer_share.
    ls_csv-manufacturer_share   = ls_raw-manufacturer_share.
    ls_csv-net_amount           = ls_raw-net_amount.
    ls_csv-tax_rate             = ls_raw-tax_rate.
    ls_csv-tax_amount           = ls_raw-tax_amount.
    ls_csv-gross_amount         = ls_raw-gross_amount.

    APPEND ls_csv TO rt_csv.

  ENDLOOP.

    ENDMETHOD.
ENDCLASS.
