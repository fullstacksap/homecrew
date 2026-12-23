import cds from '@sap/cds'

// Where a job may go next, from where it is now.
const NEXT = {
  NEW:         ['ASSIGNED', 'CANCELLED'],
  ASSIGNED:    ['IN_PROGRESS', 'CANCELLED'],
  IN_PROGRESS: ['DONE'],
  DONE:        [],
  CANCELLED:   [],
}

export default class JobService extends cds.ApplicationService {
  init() {
    const { Bookings } = this.entities

    this.before('UPDATE', Bookings, async (req) => {
      const { status } = req.data
      if (!status) return

      const job = await SELECT.one.from(req.subject).columns('status', 'technician')
      if (!job) return req.reject(404, 'No such job.')
      if (!NEXT[job.status].includes(status))
        return req.reject(409, `A job in status ${job.status} can't move to ${status}.`, 'status')

      if (status === 'ASSIGNED' && !(req.data.technician ?? job.technician))
        req.error(400, 'Name the technician when you assign the job.', 'technician')
    })

    return super.init()
  }
}
