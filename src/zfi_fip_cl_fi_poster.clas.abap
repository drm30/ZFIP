CLASS zfi_fip_cl_fi_poster DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS:
      constructor,
      post IMPORTING it_csv TYPE  zfi_fip_if_types=>ty_t_csv
                 iv_test TYPE abap_bool,
      get_errors RETURNING VALUE(rt_err) TYPE zfi_fip_if_types=>ty_t_error.
  PRIVATE SECTION.
    DATA mt_errors TYPE zfi_fip_if_types=>ty_t_error.
ENDCLASS.

CLASS zfi_fip_cl_fi_poster IMPLEMENTATION.

  METHOD constructor.
    CLEAR mt_errors.
  ENDMETHOD.

  METHOD post.

    DATA lo_mapper TYPE REF TO zfi_fip_cl_fi_mapper.
    DATA ls_header TYPE bapiache09.
    DATA lt_acc    TYPE TABLE OF bapiacap09.
    DATA lt_gl     TYPE TABLE OF bapiacgl09.
    DATA lt_return TYPE TABLE OF bapiret2.

    CREATE OBJECT lo_mapper.

    LOOP AT it_csv INTO DATA(ls_csv).

      lo_mapper->map(
        EXPORTING is_csv = ls_csv
        IMPORTING es_header = ls_header
                  et_acc    = lt_acc
                  et_gl     = lt_gl ).

      IF iv_test = abap_true.
        CALL FUNCTION 'BAPI_ACC_DOCUMENT_CHECK'
          EXPORTING documentheader = ls_header
          TABLES accountreceivable = lt_acc
                 accountgl         = lt_gl
                 return            = lt_return.
      ELSE.
        CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
          EXPORTING documentheader = ls_header
          TABLES accountreceivable = lt_acc
                 accountgl         = lt_gl
                 return            = lt_return.

        IF NOT line_exists( lt_return[ type = 'E' ] ).
          CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
            EXPORTING wait = abap_true.
        ENDIF.
      ENDIF.

      LOOP AT lt_return INTO DATA(ls_ret) WHERE type = 'E' OR type = 'A'.
        APPEND VALUE zfi_fip_if_types=>ty_s_error(
          document_number = ls_csv-document_number
          message         = ls_ret-message
        ) TO mt_errors.
      ENDLOOP.

    ENDLOOP.

  ENDMETHOD.

  METHOD get_errors.
    rt_err = mt_errors.
  ENDMETHOD.

ENDCLASS.
