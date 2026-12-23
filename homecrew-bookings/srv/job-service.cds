using { homecrew as hc } from '../db/schema';

service JobService {
            entity Bookings  as projection on hc.Bookings;
  @readonly entity Customers as projection on hc.Customers;
  @readonly entity Services  as projection on hc.Services;
}
