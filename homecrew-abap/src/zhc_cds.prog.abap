REPORT zhc_cds.

TYPES: BEGIN OF ty_plant,
         plant TYPE zhc_job-plant,
         jobs  TYPE i,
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

SELECT JobID, Trade, Status, TechnicianName
  FROM ZHC_C_OpenJobs
  ORDER BY JobID
  INTO TABLE @DATA(jobs).
WRITE / |Open jobs: { lines( jobs ) }|.
LOOP AT jobs INTO DATA(job).
  WRITE / |  { job-jobid } { job-trade } { job-status } { COND #( WHEN job-technicianname IS INITIAL THEN `nobody yet` ELSE job-technicianname ) }|.
ENDLOOP.

SELECT Plant, COUNT( * ) AS jobs
  FROM ZHC_C_OpenJobs
  GROUP BY Plant
  ORDER BY Plant
  INTO TABLE @per_plant.
LOOP AT per_plant INTO DATA(p).
  WRITE / |{ p-plant }: { p-jobs }|.
ENDLOOP.
