class ZFI_FIP_CL_FI_POSTER definition
  public
  create public .

public section.

  methods CONSTRUCTOR .
  methods POST
    importing
      !IT_DATA type ZFI_FIP_IF_TYPES=>TY_T_DATA
      !IV_TEST type ABAP_BOOL .
  methods GET_LOG
    returning
      value(RT_LOG) type ZFI_FIP_IF_TYPES=>TY_T_LOG .
protected section.
  PRIVATE SECTION.
    DATA mt_log TYPE zfi_fip_if_types=>ty_t_log.
ENDCLASS.



CLASS ZFI_FIP_CL_FI_POSTER IMPLEMENTATION.


  METHOD constructor.
    CLEAR mt_log.
  ENDMETHOD.


  METHOD get_log.

    rt_log = mt_log.

  ENDMETHOD.


  METHOD post.

    DATA:
      l_obj_type TYPE bapiache09-obj_type,  "Objekttyp
      l_obj_key  TYPE bapiache09-obj_key,   "Objektschlüssel
      l_obj_sys  TYPE bapiache09-obj_sys.   "log. System

    DATA lo_mapper TYPE REF TO zfi_fip_cl_fi_mapper.

    DATA lt_return TYPE TABLE OF bapiret2.

    CREATE OBJECT lo_mapper.

    LOOP AT it_data INTO DATA(ls_data).

      lo_mapper->map(
        EXPORTING is_data = ls_data
        IMPORTING es_header = DATA(ls_header)
                  et_account_gl = DATA(t_account_gl)
                  et_receivable = DATA(t_receivable)
                  et_tax        = DATA(t_tax)
                  et_amount     = DATA(t_amount)
                  ).

      IF iv_test = abap_true.
        CALL FUNCTION 'BAPI_ACC_DOCUMENT_CHECK'
          EXPORTING
            documentheader    = ls_header
          TABLES
            accountreceivable = t_receivable
            accountgl         = t_account_gl
            accounttax        = t_tax
            currencyamount    = t_amount
            return            = lt_return.

      ELSE.
        CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
          EXPORTING
            documentheader    = ls_header
          IMPORTING
            obj_type          = l_obj_type
            obj_key           = l_obj_key
            obj_sys           = l_obj_sys
          TABLES
            accountreceivable = t_receivable
            accountgl         = t_account_gl
            accounttax        = t_tax
            currencyamount    = t_amount
            return            = lt_return.

        IF NOT line_exists( lt_return[ type = 'E' ] ).
          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
            EXPORTING
              wait = abap_true.
        ENDIF.
      ENDIF.

      IF lt_return IS NOT INITIAL.
        LOOP AT lt_return ASSIGNING FIELD-SYMBOL(<return>).
          INSERT VALUE zfi_fip_if_types=>ty_s_log(
            document_number = ls_data-document_number
            s_return         = <return>
          ) INTO TABLE mt_log.
        ENDLOOP.

      ELSE.
        IF l_obj_key IS NOT INITIAL.
          DATA(l_belnr) = l_obj_key(10).
        ENDIF.
        INSERT VALUE zfi_fip_if_types=>ty_s_log(
       document_number = ls_data-document_number
       belnr = l_belnr
     ) INTO TABLE mt_log.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
