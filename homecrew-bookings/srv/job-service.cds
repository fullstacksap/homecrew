using { homecrew as hc } from '../db/schema';

@requires: 'Dispatcher'
service JobService {
  @restrict: [{ grant: ['READ', 'UPDATE'], to: 'Dispatcher' }]
  entity Bookings as projection on hc.Bookings;

  @readonly entity Customers as projection on hc.Customers;
  @readonly entity Services  as projection on hc.Services;
}
