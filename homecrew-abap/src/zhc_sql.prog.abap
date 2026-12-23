REPORT zhc_sql.

TYPES: BEGIN OF ty_plant,
         plant TYPE zhc_job-plant,
         jobs  TYPE i,
         hours TYPE i,
       END OF ty_plant.
DATA per_plant TYPE STANDARD TABLE OF ty_plant WITH EMPTY KEY.

DATA techs TYPE STANDARD TABLE OF zhc_tech WITH EMPTY KEY.
DATA rows  TYPE STANDARD TABLE OF zhc_job WITH EMPTY KEY.

techs = VALUE #( ( tech_id = 'T01' name = 'Faizal' ) ( tech_id = 'T02' name = 'Kumar' ) ).
rows  = VALUE #(
  ( job_id = '000001' trade = 'PLUMBING' plant = 'HCPG' tech_id = 'T01' hours = 2 status = 'DONE' )
  ( job_id = '000002' trade = 'AIRCON'   plant = 'HCKL' tech_id = 'T02' hours = 3 status = 'ASSIGNED' )
  ( job_id = '000003' trade = 'AIRCON'   plant = 'HCKL'                 hours = 6 status = 'NEW' )
  ( job_id = '000004' trade = 'CLEANING' plant = 'HCSG' tech_id = 'T01' hours = 4 status = 'ASSIGNED' ) ).
INSERT zhc_tech FROM TABLE techs.
INSERT zhc_job FROM TABLE rows.

SELECT job_id, trade, hours
  FROM zhc_job
  WHERE status <> 'DONE'
  ORDER BY hours DESCENDING
  INTO TABLE @DATA(open).
WRITE / |Open jobs: { lines( open ) }|.
LOOP AT open INTO DATA(o).
  WRITE / |  { o-job_id } { o-trade } { o-hours } h|.
ENDLOOP.

SELECT j~job_id, t~name
  FROM zhc_job AS j
  INNER JOIN zhc_tech AS t ON t~tech_id = j~tech_id
  ORDER BY j~job_id
  INTO TABLE @DATA(assigned).
WRITE / |INNER JOIN: { lines( assigned ) } rows|.

SELECT j~job_id, t~name
  FROM zhc_job AS j
  LEFT OUTER JOIN zhc_tech AS t ON t~tech_id = j~tech_id
  ORDER BY j~job_id
  INTO TABLE @DATA(everything).
WRITE / |LEFT OUTER JOIN: { lines( everything ) } rows|.
LOOP AT everything INTO DATA(e).
  WRITE / |  { e-job_id } { COND #( WHEN e-name IS INITIAL THEN `nobody yet` ELSE e-name ) }|.
ENDLOOP.

SELECT plant, COUNT( * ) AS jobs, SUM( hours ) AS hours
  FROM zhc_job
  GROUP BY plant
  ORDER BY plant
  INTO TABLE @per_plant.
LOOP AT per_plant INTO DATA(p).
  WRITE / |{ p-plant }: { p-jobs } jobs, { p-hours } h|.
ENDLOOP.

SELECT SINGLE status FROM zhc_job WHERE job_id = '000099' INTO @DATA(status).
WRITE / |Job 99: sy-subrc = { sy-subrc }|.
