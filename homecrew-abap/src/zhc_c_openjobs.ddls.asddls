@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'HomeCrew: open jobs'
define view entity ZHC_C_OpenJobs
  as select from ZHC_I_Job
{
  key JobID,
      Plant,
      Trade,
      Status,
      TechnicianName,
      Hours
}
where Status <> 'DONE'
