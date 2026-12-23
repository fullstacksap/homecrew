REPORT zhc_classes.

INTERFACE lif_price.
  METHODS total IMPORTING hours TYPE i RETURNING VALUE(result) TYPE i.
ENDINTERFACE.

CLASS lcl_standard DEFINITION.
  PUBLIC SECTION.
    INTERFACES lif_price.
    METHODS constructor IMPORTING rate TYPE i.
  PRIVATE SECTION.
    DATA rate TYPE i.
ENDCLASS.

CLASS lcl_standard IMPLEMENTATION.
  METHOD constructor.
    me->rate = rate.
  ENDMETHOD.
  METHOD lif_price~total.
    result = hours * rate.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_emergency DEFINITION.
  PUBLIC SECTION.
    INTERFACES lif_price.
ENDCLASS.

CLASS lcl_emergency IMPLEMENTATION.
  METHOD lif_price~total.
    result = 120 + hours * 100.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA prices TYPE STANDARD TABLE OF REF TO lif_price WITH EMPTY KEY.
  APPEND NEW lcl_standard( rate = 90 ) TO prices.
  APPEND NEW lcl_emergency( ) TO prices.

  LOOP AT prices INTO DATA(price).
    WRITE / |3 hours cost { price->total( 3 ) }|.
  ENDLOOP.
