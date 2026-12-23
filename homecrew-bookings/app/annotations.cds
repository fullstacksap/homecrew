using JobService from '../srv/job-service';

annotate JobService.Bookings with @(
  UI.HeaderInfo: {
    TypeName      : 'Job',
    TypeNamePlural: 'Jobs'
  },
  UI.SelectionFields: [ status, preferredDate, technician ],
  UI.LineItem: [
    { Value: ID,            Label: 'Booking' },
    { Value: customer.name, Label: 'Customer' },
    { Value: service.name,  Label: 'Service' },
    { Value: preferredDate },
    { Value: status, Criticality: statusColor },
    { Value: technician }
  ],
  UI.PresentationVariant: {
    SortOrder     : [ { Property: preferredDate, Descending: false } ],
    Visualizations: [ '@UI.LineItem' ]
  },
  Capabilities.DeleteRestrictions.Deletable: false
) {
  ID            @title: 'Booking';
  preferredDate @title: 'Date';
  status        @title: 'Status';
  technician    @title: 'Technician';
  address       @title: 'Address';
  problem       @title: 'Problem';
  statusColor   @UI.Hidden;
}
