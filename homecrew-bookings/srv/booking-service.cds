using { homecrew as hc } from '../db/schema';

service BookingService {
  @readonly entity Services as projection on hc.Services;
            entity Bookings as projection on hc.Bookings;
}
