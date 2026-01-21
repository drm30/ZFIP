class ZFI_FIP_CL_MAIN definition
  public
  create public .

public section.

  methods RUN
    importing
      !I_FILE type RLGRAP-FILENAME
      !I_BUKRS type BUKRS
      !I_SAKNR type SAKNR
      !I_SHOW type ABAP_BOOL
      !I_CHECK type ABAP_BOOL
      !I_POST type ABAP_BOOL .
protected section.
private section.
ENDCLASS.



CLASS ZFI_FIP_CL_MAIN IMPLEMENTATION.


  METHOD run.

    DATA(lo_reader) = NEW zfi_fip_cl_reader( ).
    DATA(lo_poster) = NEW zfi_fip_cl_fi_poster( ).
    DATA(lo_log_view)   = NEW zfi_fip_cl_log_view( ).
    DATA(lo_data_view)   = NEW zfi_fip_cl_data_view( ).


    DATA(lt_data) = lo_reader->read(
        i_file = i_file
        i_bukrs = i_bukrs
        i_saknr = i_saknr ).

    IF i_show = abap_true.
      lo_data_view->show( lt_data ).
    ELSE.

      lo_poster->post(
        it_data = lt_data
        iv_test = i_check ).


      lo_log_view->show( lo_poster->get_log( ) ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
