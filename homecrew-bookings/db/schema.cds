namespace homecrew;

using { managed } from '@sap/cds/common';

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
      status        : String(12) default 'NEW';
      technician    : String(80);
}
