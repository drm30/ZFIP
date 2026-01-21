INTERFACE zfi_fip_if_types
  PUBLIC .

  TYPES: BEGIN OF ty_s_file,
           document_type       TYPE blart,
           document_number     TYPE string,
           document_date       TYPE dats,
           due_date            TYPE dats,
           account_number      TYPE kunnr,
           company_name        TYPE string,
           contact_name        TYPE string,
           contact_email       TYPE string,
           billing_street      TYPE stras,
           billing_postal_code TYPE pstlz,
           billing_city        TYPE ort01,
           billing_country     TYPE land1,
           vat_id              TYPE stcd1,
           campaign_id         TYPE string,
           campaign_name       TYPE string,
           template_name       TYPE string,
           start_date          TYPE dats,
           end_date            TYPE dats,
           landing_page_url    TYPE string,
           currency            TYPE waers,
           total_budget        TYPE wrbtr,
           retailer_share      TYPE wrbtr,
           manufacturer_share  TYPE wrbtr,
           net_amount          TYPE wrbtr,
           tax_rate            TYPE kbetr,
           tax_amount          TYPE wrbtr,
           gross_amount        TYPE wrbtr,
           sales_manager       TYPE string,
           company_code        TYPE bukrs,
           gl_account          TYPE saknr,
         END OF ty_s_file.

  TYPES: BEGIN OF ty_s_bel,
           bukrs TYPE bsid-bukrs,
           belnr TYPE bsid-belnr,
           gjahr TYPE bsid-gjahr,
           xblnr TYPE bsid-xblnr,
           cpudt TYPE bsid-cpudt,
         END OF ty_s_bel.

  TYPES: BEGIN OF ty_s_data.
           INCLUDE TYPE ty_s_file.
           INCLUDE TYPE ty_s_bel.
         TYPES:  END OF ty_s_data.

  TYPES ty_t_data TYPE TABLE OF ty_s_data WITH DEFAULT KEY.

  TYPES: BEGIN OF ty_s_log,
           document_number TYPE ty_s_data-document_number,
           belnr           TYPE belnr_d,
           s_return        TYPE bapiret2,
         END OF ty_s_log.

  TYPES ty_t_log TYPE TABLE OF ty_s_log WITH DEFAULT KEY.

ENDINTERFACE.
