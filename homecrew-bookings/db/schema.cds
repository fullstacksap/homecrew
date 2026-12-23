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
      customer      : Association to Customers;
      service       : Association to Services;
      address       : String(200);
      preferredDate : Date;
      problem       : String(500);
      status        : String(12) default 'NEW';
      technician    : String(80);
}
