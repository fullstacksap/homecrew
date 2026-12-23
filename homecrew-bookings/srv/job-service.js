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

    // Each button is an update through this service, so the rules above always run.
    const move = (status) => async (req) => {
      const { ID } = req.params[0]
      await this.update(Bookings, ID).with({ status, ...req.data })
      return this.read(Bookings, ID)
    }
    this.on('assign', Bookings, move('ASSIGNED'))
    this.on('startWork', Bookings, move('IN_PROGRESS'))
    this.on('finish', Bookings, move('DONE'))
    this.on('cancelJob', Bookings, move('CANCELLED'))

    return super.init()
  }
}
