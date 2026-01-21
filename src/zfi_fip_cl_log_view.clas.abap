class ZFI_FIP_CL_LOG_VIEW definition
  public
  create public .

public section.

  methods SHOW
    importing
      !IT_LOG type ZFI_FIP_IF_TYPES=>TY_T_LOG .
protected section.
private section.
ENDCLASS.



CLASS ZFI_FIP_CL_LOG_VIEW IMPLEMENTATION.


  METHOD SHOW.

    DATA lo_alv TYPE REF TO cl_salv_table.

    DATA lt_log TYPE zfi_fip_if_types=>ty_t_log.
    lt_log = it_log.  " lokale Kopie, da FACTORY CHANGING erwartet

    cl_salv_table=>factory(
      IMPORTING r_salv_table = lo_alv
      CHANGING  t_table      = lt_log ).

    lo_alv->get_columns( )->set_optimize( abap_true ).
    lo_alv->get_display_settings( )->set_striped_pattern( abap_true ).
    lo_alv->get_functions( )->set_all( abap_true ).

    lo_alv->display( ).

  ENDMETHOD.
ENDCLASS.
