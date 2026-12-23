REPORT zhc_jobs.

TYPES: BEGIN OF ty_job,
         id    TYPE i,
         trade TYPE string,
         city  TYPE string,
         hours TYPE i,
       END OF ty_job.
TYPES ty_jobs TYPE STANDARD TABLE OF ty_job WITH EMPTY KEY.

DATA(job) = VALUE ty_job( id = 1 trade = `PLUMBING` city = `George Town` hours = 2 ).
WRITE / |One job: { job-id }, { job-trade } in { job-city }|.

DATA(jobs) = VALUE ty_jobs(
  ( job )
  ( id = 2 trade = `AIRCON`   city = `Petaling Jaya` hours = 3 )
  ( id = 3 trade = `AIRCON`   city = `Johor Bahru`   hours = 6 ) ).

APPEND VALUE #( id = 4 trade = `CLEANING` city = `Singapore` hours = 4 ) TO jobs.
WRITE / |{ lines( jobs ) } jobs|.

LOOP AT jobs INTO DATA(row) WHERE trade = `AIRCON`.
  WRITE / |{ sy-tabix }: job { row-id } in { row-city }, { row-hours } h|.
ENDLOOP.

LOOP AT jobs INTO row WHERE city = `Ipoh`.
  WRITE / `Never printed`.
ENDLOOP.
IF sy-subrc <> 0.
  WRITE / `No jobs in Ipoh`.
ENDIF.
