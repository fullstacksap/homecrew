using JobService from '../srv/job-service';

annotate JobService.Bookings with @(
  UI.LineItem: [
    { Value: ID,            Label: 'Booking' },
    { Value: customer.name, Label: 'Customer' },
    { Value: service.name,  Label: 'Service' },
    { Value: preferredDate, Label: 'Date' },
    { Value: status,        Label: 'Status' },
    { Value: technician,    Label: 'Technician' }
  ]
);
