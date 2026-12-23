CLASS zcl_hc_price DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS total
      IMPORTING hours         TYPE i
                emergency     TYPE abap_bool DEFAULT abap_false
      RETURNING VALUE(result) TYPE i.
ENDCLASS.

CLASS zcl_hc_price IMPLEMENTATION.
  METHOD total.
    result = nmax( val1 = hours val2 = 1 ) * 90.
    IF emergency = abap_true.
      result = result + 120.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
