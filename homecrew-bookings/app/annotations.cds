using JobService from '../srv/job-service';

annotate JobService.Bookings with @(
  UI.HeaderInfo: {
    TypeName      : 'Job',
    TypeNamePlural: 'Jobs',
    Title         : { Value: service.name },
    Description   : { Value: customer.name }
  },
  UI.Identification: [
    { $Type: 'UI.DataFieldForAction', Action: 'JobService.assign',    Label: 'Assign' },
    { $Type: 'UI.DataFieldForAction', Action: 'JobService.startWork', Label: 'Start work' },
    { $Type: 'UI.DataFieldForAction', Action: 'JobService.finish',    Label: 'Finish' },
    { $Type: 'UI.DataFieldForAction', Action: 'JobService.cancelJob', Label: 'Cancel job' }
  ],
  UI.HeaderFacets: [
    { $Type: 'UI.ReferenceFacet', Target: '@UI.DataPoint#Status' }
  ],
  UI.DataPoint #Status: { Value: status, Title: 'Status', Criticality: statusColor },
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'Job',      Target: '@UI.FieldGroup#Job' },
    { $Type: 'UI.ReferenceFacet', Label: 'Customer', Target: '@UI.FieldGroup#Customer' }
  ],
  UI.FieldGroup #Job: { Data: [
    { Value: ID },
    { Value: preferredDate },
    { Value: technician },
    { Value: problem }
  ] },
  UI.FieldGroup #Customer: { Data: [
    { Value: customer.name, Label: 'Name' },
    { Value: address },
    { Value: customer.city, Label: 'City' }
  ] },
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
  problem       @title: 'Problem' @UI.MultiLineText;
  statusColor   @UI.Hidden;
}

// Offer only the moves that are allowed right now.
annotate JobService.Bookings with actions {
  assign    @Core.OperationAvailable: ($self.status = 'NEW');
  startWork @Core.OperationAvailable: ($self.status = 'ASSIGNED');
  finish    @Core.OperationAvailable: ($self.status = 'IN_PROGRESS');
  cancelJob @Core.OperationAvailable: ($self.status = 'NEW' or $self.status = 'ASSIGNED')
            @Common.IsActionCritical;
};
