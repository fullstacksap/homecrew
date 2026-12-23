using { homecrew as hc } from '../db/schema';

service BookingService {
  @readonly entity Services as projection on hc.Services;

  @restrict: [{ grant: ['READ', 'CREATE'], to: 'Customer' }]
  entity Bookings as projection on hc.Bookings;
}

// Customers book. HomeCrew's dispatchers decide status and technician.
annotate BookingService.Bookings with {
  status     @readonly;
  technician @readonly;
}
