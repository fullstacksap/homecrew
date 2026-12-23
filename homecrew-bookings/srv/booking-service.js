import cds from '@sap/cds'

// HomeCrew works in Malaysia and Singapore, both UTC+8.
const today = () => new Date().toLocaleDateString('en-CA', { timeZone: 'Asia/Kuala_Lumpur' })

export default class BookingService extends cds.ApplicationService {
  init() {
    const { Bookings } = this.entities

    this.before('CREATE', Bookings, async (req) => {
      const { preferredDate, service_ID } = req.data
      const emergency = service_ID === 'SVC-PLUMB-CALLOUT'

      if (preferredDate < today() || (preferredDate === today() && !emergency))
        req.error(400, 'Choose a date from tomorrow. Only emergency call-outs can be booked for today.', 'preferredDate')

      const { max } = await SELECT.one.from(Bookings).columns('max(ID) as max')
      req.data.ID = (max ?? 0) + 1
    })

    return super.init()
  }
}
