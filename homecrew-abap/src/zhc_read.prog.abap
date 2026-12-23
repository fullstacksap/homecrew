REPORT zhc_read.

TYPES: BEGIN OF ty_job,
         id     TYPE i,
         city   TYPE string,
         status TYPE string,
       END OF ty_job.
DATA jobs TYPE SORTED TABLE OF ty_job WITH UNIQUE KEY id.

jobs = VALUE #( ( id = 1 city = `George Town`   status = `DONE` )
                ( id = 2 city = `Petaling Jaya` status = `ASSIGNED` )
                ( id = 3 city = `Petaling Jaya` status = `NEW` ) ).

WRITE / |Job 2 is in { jobs[ id = 2 ]-city }|.

IF line_exists( jobs[ id = 9 ] ).
  WRITE / `Job 9 exists`.
ELSE.
  WRITE / `No job 9`.
ENDIF.

TRY.
    WRITE / |Job 9 is in { jobs[ id = 9 ]-city }|.
  CATCH cx_sy_itab_line_not_found.
    WRITE / `Reading job 9 raised cx_sy_itab_line_not_found`.
ENDTRY.

READ TABLE jobs INTO DATA(found) WITH KEY id = 3.
WRITE / |READ TABLE job 3: sy-subrc = { sy-subrc }, status { found-status }|.
READ TABLE jobs INTO found WITH KEY id = 9.
WRITE / |READ TABLE job 9: sy-subrc = { sy-subrc }, status still { found-status }|.

LOOP AT jobs INTO DATA(copy).
  copy-status = `CANCELLED`.
ENDLOOP.
WRITE / |After changing the copy: { jobs[ id = 3 ]-status }|.

LOOP AT jobs ASSIGNING FIELD-SYMBOL(<job>) WHERE status = `NEW`.
  <job>-status = `CANCELLED`.
ENDLOOP.
WRITE / |After changing through a field symbol: { jobs[ id = 3 ]-status }|.
