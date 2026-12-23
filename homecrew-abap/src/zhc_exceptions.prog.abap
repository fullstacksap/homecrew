REPORT zhc_exceptions.

CLASS lcx_wrong_move DEFINITION INHERITING FROM cx_static_check.
  PUBLIC SECTION.
    DATA from TYPE string READ-ONLY.
    DATA to   TYPE string READ-ONLY.
    METHODS constructor IMPORTING from TYPE string to TYPE string.
ENDCLASS.

CLASS lcx_wrong_move IMPLEMENTATION.
  METHOD constructor.
    super->constructor( ).
    me->from = from.
    me->to   = to.
  ENDMETHOD.
ENDCLASS.

CLASS lcl_job DEFINITION.
  PUBLIC SECTION.
    DATA status TYPE string READ-ONLY VALUE `NEW`.
    METHODS move IMPORTING to TYPE string RAISING lcx_wrong_move.
ENDCLASS.

CLASS lcl_job IMPLEMENTATION.
  METHOD move.
    DATA(allowed) = SWITCH string( status
      WHEN `NEW`         THEN `ASSIGNED`
      WHEN `ASSIGNED`    THEN `IN_PROGRESS`
      WHEN `IN_PROGRESS` THEN `DONE` ).
    IF to <> allowed.
      RAISE EXCEPTION NEW lcx_wrong_move( from = status to = to ).
    ENDIF.
    status = to.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA(job) = NEW lcl_job( ).
  TRY.
      job->move( `ASSIGNED` ).
      WRITE / |Now { job->status }|.
      job->move( `DONE` ).
      WRITE / `Never printed`.
    CATCH lcx_wrong_move INTO DATA(error).
      WRITE / |Can't go from { error->from } to { error->to }|.
  ENDTRY.
  WRITE / |Still { job->status }|.

  TRY.
      DATA(zero) = 0.
      DATA(per_job) = 10 / zero.
    CATCH cx_sy_zerodivide.
      WRITE / `Divided by zero, caught`.
  ENDTRY.
