REPORT zhc_first_table.

DATA job TYPE zhc_job.
job-job_id = 1.
job-trade  = 'PLUMBING'.
job-plant  = 'HCPG'.
job-hours  = 2.
job-status = 'NEW'.

INSERT zhc_job FROM job.
WRITE / |First insert:  sy-subrc = { sy-subrc }|.

INSERT zhc_job FROM job.
WRITE / |Same key again: sy-subrc = { sy-subrc }|.

job-status = 'ASSIGNED'.
job-tech_id = 'T01'.
UPDATE zhc_job FROM job.
WRITE / |Update:        sy-subrc = { sy-subrc }|.

job-job_id = 2.
MODIFY zhc_job FROM job.
WRITE / |Modify job 2:  sy-subrc = { sy-subrc }|.

SELECT COUNT( * ) FROM zhc_job INTO @DATA(count).
WRITE / |Rows: { count }|.

SELECT SINGLE * FROM zhc_job WHERE job_id = '000001' INTO @DATA(stored).
WRITE / |Job { stored-job_id }: { stored-status }, technician { stored-tech_id }|.
