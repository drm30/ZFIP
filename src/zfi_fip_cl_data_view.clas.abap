class ZFI_FIP_CL_DATA_VIEW definition
  public
  final
  create public .

public section.

    METHODS show
      IMPORTING
        it_data TYPE ZFI_FIP_IF_TYPES=>TY_T_CSV. "Die Tabelle vom Main / Mapper / Poster

protected section.
private section.
ENDCLASS.



CLASS ZFI_FIP_CL_DATA_VIEW IMPLEMENTATION.


  method SHOW.

    " Lokale Kopie anlegen

    data(lt_data_local) = it_data.

    DATA lr_alv TYPE REF TO cl_salv_table.

    TRY.
        " SALV Factory aufrufen, lokale Kopie übergeben
        cl_salv_table=>factory(
          IMPORTING
            r_salv_table = lr_alv
          CHANGING
            t_table       = lt_data_local
        ).

        " Optional: Layout anpassen
        lr_alv->get_columns( )->set_optimize( 'X' ). " Spaltenbreite automatisch
        lr_alv->get_functions( )->set_all( abap_true ). " alle ALV-Funktionen aktivieren

        " Optional: Spalten formatieren
        DATA lr_column TYPE REF TO cl_salv_column.
        "lr_column = lr_alv->get_columns( )->get_column( 'BETRAG' ).
        "lr_column->set_cell_type( cl_salv_column=>cell_type_currency ).

        " ALV anzeigen
        lr_alv->display( ).

      CATCH cx_salv_msg INTO DATA(lx_msg).
        MESSAGE lx_msg TYPE 'E'.
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
