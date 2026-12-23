namespace homecrew;

using { managed } from '@sap/cds/common';

type BookingStatus : String(12) enum { NEW; ASSIGNED; IN_PROGRESS; DONE; CANCELLED; }

entity Customers {
  key ID   : String(10);
      name : String(80);
      city : String(40);
}

entity Services {
  key ID       : String(20);
      name     : String(80);
      trade    : String(10);
      price    : Decimal(9,2);
      currency : String(3);
}

entity Bookings : managed {
  key ID            : Integer;
      customer      : Association to Customers @mandatory @assert.target;
      service       : Association to Services  @mandatory @assert.target;
      address       : String(200)              @mandatory;
      preferredDate : Date                     @mandatory;
      problem       : String(500);
      status        : BookingStatus default 'NEW' @assert.range;
      technician    : String(80);
}

// What HomeCrew promises its customers, one sentence per row.
entity Facts {
  key ID   : String(4);
      text : String(300);
}
