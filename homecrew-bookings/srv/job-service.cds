using { homecrew as hc } from '../db/schema';

@requires: 'Dispatcher'
service JobService {
  @restrict: [{
    grant: ['READ', 'UPDATE', 'assign', 'startWork', 'finish', 'cancelJob'],
    to   : 'Dispatcher'
  }]
  entity Bookings as select from hc.Bookings {
    *,
    // 1 red, 2 orange, 3 green, 5 blue: the colours Fiori knows
    case status
      when 'NEW'         then 2
      when 'IN_PROGRESS' then 5
      when 'DONE'        then 3
      when 'CANCELLED'   then 1
      else 0
    end as statusColor : Integer
  } actions {
    action assign(technician : String(80) @mandatory @title: 'Technician') returns Bookings;
    action startWork() returns Bookings;
    action finish()    returns Bookings;
    action cancelJob() returns Bookings;
  };

  @readonly entity Customers as projection on hc.Customers;
  @readonly entity Services  as projection on hc.Services;
}
