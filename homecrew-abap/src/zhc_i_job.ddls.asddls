@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'HomeCrew: jobs'
define view entity ZHC_I_Job
  as select from zhc_job as Job
    left outer join zhc_tech as Technician on Technician.tech_id = Job.tech_id
{
  key Job.job_id      as JobID,
      Job.plant       as Plant,
      Job.trade       as Trade,
      Job.status      as Status,
      Job.tech_id     as TechnicianID,
      Technician.name as TechnicianName,
      Job.hours       as Hours
}
