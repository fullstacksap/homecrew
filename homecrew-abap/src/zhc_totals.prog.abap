REPORT zhc_totals.

TYPES: BEGIN OF ty_job,
         id    TYPE i,
         trade TYPE string,
         hours TYPE i,
       END OF ty_job,
       ty_jobs TYPE STANDARD TABLE OF ty_job WITH EMPTY KEY.

DATA(jobs) = VALUE ty_jobs( ( id = 1 trade = `PLUMBING` hours = 2 )
                            ( id = 2 trade = `AIRCON`   hours = 3 )
                            ( id = 3 trade = `AIRCON`   hours = 6 )
                            ( id = 4 trade = `CLEANING` hours = 4 )
                            ( id = 5 trade = `PLUMBING` hours = 1 ) ).

SORT jobs BY hours DESCENDING.
WRITE / |Longest job: { jobs[ 1 ]-id } with { jobs[ 1 ]-hours } h|.

DATA(total) = REDUCE i( INIT sum = 0 FOR j IN jobs NEXT sum = sum + j-hours ).
WRITE / |All jobs: { total } h|.

LOOP AT jobs INTO DATA(job) GROUP BY job-trade ASCENDING INTO DATA(trade).
  DATA(hours) = 0.
  DATA(count) = 0.
  LOOP AT GROUP trade INTO DATA(member).
    hours = hours + member-hours.
    count = count + 1.
  ENDLOOP.
  WRITE / |{ trade WIDTH = 10 }{ count } jobs, { hours } h|.
ENDLOOP.

DATA(ids) = VALUE string_table( FOR j IN jobs WHERE ( hours >= 3 ) ( |{ j-id }| ) ).
WRITE / |3 hours or more: { concat_lines_of( table = ids sep = `, ` ) }|.

DELETE jobs WHERE trade = `CLEANING`.
WRITE / |After DELETE: { lines( jobs ) } jobs|.
