*&---------------------------------------------------------------------*
*& Report zfi_fip_posting
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zfi_fip_posting.

SELECTION-SCREEN BEGIN OF BLOCK b10 WITH FRAME TITLE text-b10.

PARAMETERS p_file TYPE rlgrap-filename OBLIGATORY.
PARAMETERS: p_show  RADIOBUTTON GROUP r1,
            p_check RADIOBUTTON GROUP r1,
            p_post  RADIOBUTTON GROUP r1.
SELECTION-SCREEN END OF BLOCK b10.
SELECTION-SCREEN BEGIN OF BLOCK b20 WITH FRAME TITLE text-b20.
PARAMETERS: p_bukrs TYPE bkpf-bukrs DEFAULT 'DE19',
            p_saknr TYPE bseg-saknr DEFAULT '0063190000'.
SELECTION-SCREEN END OF BLOCK b20.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  CALL FUNCTION 'F4_FILENAME'
    IMPORTING
      file_name = p_file.

START-OF-SELECTION.

  DATA(lo_main) = NEW zfi_fip_cl_main( ).
  lo_main->run(
    i_file = p_file
    i_bukrs = p_bukrs
    i_saknr = p_saknr
    i_show  = p_show
    i_check = p_check
    i_post = p_post ).
