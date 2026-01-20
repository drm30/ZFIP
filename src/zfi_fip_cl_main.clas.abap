class ZFI_FIP_CL_MAIN definition
  public
  create public .

public section.

  methods RUN
    importing
      !I_FILE type RLGRAP-FILENAME
      !I_SHOW type ABAP_BOOL
      !I_CHECK type ABAP_BOOL
      !I_POST type ABAP_BOOL .
ENDCLASS.



CLASS ZFI_FIP_CL_MAIN IMPLEMENTATION.


  METHOD run.

    DATA(lo_reader) = NEW zfi_fip_cl_reader( ).
    DATA(lo_poster) = NEW zfi_fip_cl_fi_poster( ).
    DATA(lo_view_error)   = NEW zfi_fip_cl_error_view( ).
    DATA(lo_view_data)   = NEW zfi_fip_cl_data_view( ).


    DATA(lt_csv) = lo_reader->read( i_file ).

    IF i_show = abap_true.
      lo_view_data->show( lt_csv ).
    ELSE.

      lo_poster->post(
        it_csv = lt_csv
        iv_test = i_check ).

      lo_view_error->show( lo_poster->get_errors( ) ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.

