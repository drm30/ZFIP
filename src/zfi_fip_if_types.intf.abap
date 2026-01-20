interface ZFI_FIP_IF_TYPES
  public .


  TYPES: BEGIN OF ty_s_csv,
           document_type        TYPE blart,
           document_number      TYPE belnr_d,
           document_date        TYPE dats,
           due_date             TYPE dats,
           account_number       TYPE kunnr,
           company_name         TYPE string,
           contact_name         TYPE string,
           contact_email        TYPE string,
           billing_street       TYPE stras,
           billing_postal_code  TYPE pstlz,
           billing_city         TYPE ort01,
           billing_country      TYPE land1,
           vat_id               TYPE stcd1,
           campaign_id          TYPE string,
           campaign_name        TYPE string,
           template_name        TYPE string,
           start_date           TYPE dats,
           end_date             TYPE dats,
           landing_page_url     TYPE string,
           currency             TYPE waers,
           total_budget         TYPE wrbtr,
           retailer_share       TYPE wrbtr,
           manufacturer_share   TYPE wrbtr,
           net_amount           TYPE wrbtr,
           tax_rate             TYPE kbetr,
           tax_amount           TYPE wrbtr,
           gross_amount         TYPE wrbtr,
           sales_manager        TYPE string,
         END OF ty_s_csv.

tyPES ty_t_csv tyPE tABLE OF ty_s_csv WITH DEFAULT KEY.

  TYPES: BEGIN OF ty_s_error,
           document_number TYPE belnr_d,
           message         TYPE string,
         END OF ty_s_error.

  typES ty_t_error TYPE TABLE OF ty_s_error WITH DEFAULT KEY.

endinterface.
