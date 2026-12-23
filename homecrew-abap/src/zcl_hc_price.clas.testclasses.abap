CLASS ltcl_price DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.
  PRIVATE SECTION.
    DATA cut TYPE REF TO zcl_hc_price.
    METHODS setup.
    METHODS normal_job FOR TESTING.
    METHODS emergency_adds_callout FOR TESTING.
    METHODS less_than_an_hour_bills_one FOR TESTING.
ENDCLASS.

CLASS ltcl_price IMPLEMENTATION.
  METHOD setup.
    cut = NEW #( ).
  ENDMETHOD.

  METHOD normal_job.
    cl_abap_unit_assert=>assert_equals( act = cut->total( hours = 3 )
                                        exp = 270 ).
  ENDMETHOD.

  METHOD emergency_adds_callout.
    cl_abap_unit_assert=>assert_equals( act = cut->total( hours = 3 emergency = abap_true )
                                        exp = 390 ).
  ENDMETHOD.

  METHOD less_than_an_hour_bills_one.
    cl_abap_unit_assert=>assert_equals( act = cut->total( hours = 0 )
                                        exp = 90
                                        msg = 'The minimum is one hour' ).
  ENDMETHOD.
ENDCLASS.
