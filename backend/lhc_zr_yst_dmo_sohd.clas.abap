CLASS lhc_zr_yst_dmo_sohd DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Header
        RESULT result,
      ChkCreateAuth FOR MODIFY
            IMPORTING keys FOR ACTION Header~ChkCreateAuth RESULT result,
      get_global_features FOR GLOBAL FEATURES
            IMPORTING REQUEST requested_features FOR Header RESULT result.
ENDCLASS.

CLASS lhc_zr_yst_dmo_sohd IMPLEMENTATION.
  METHOD get_global_authorizations.

*    IF requested_authorizations-%create = if_abap_behv=>mk-on.
*
*      IF sy-uname = 'test'.
*        result-%create = if_abap_behv=>auth-allowed.
*      ELSE.
*        result-%create = if_abap_behv=>auth-unauthorized.
*        APPEND INITIAL LINE TO reported-header
*          ASSIGNING FIELD-SYMBOL(<lfs_header>).
*        <lfs_header>-%msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                   text = 'You are not authorized to create SOHD' ).
*
*      ENDIF.
*    ENDIF.
  ENDMETHOD.
  METHOD ChkCreateAuth.

    APPEND INITIAL LINE TO result
      ASSIGNING FIELD-SYMBOL(<lfs_result>).
    IF sy-uname = 'test'.
        <lfs_result>-%param-IsAuth = abap_on.
    ELSE.
        <lfs_result>-%param-IsAuth = abap_off.
    ENDIF.

  ENDMETHOD.

  METHOD get_global_features.

*    result-%create = if_abap_behv=>fc-o-disabled.

  ENDMETHOD.

ENDCLASS.