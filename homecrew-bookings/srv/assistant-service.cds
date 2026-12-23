@requires: 'Dispatcher'
service AssistantService {
  action triage(problem : String(500) @mandatory) returns {
    trade       : String(10);
    urgency     : String(10);
    summary     : String(200);
    needsReview : Boolean;
    reason      : String;
  };
}
