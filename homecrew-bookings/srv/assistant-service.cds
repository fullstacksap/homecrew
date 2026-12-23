@requires: 'Dispatcher'
service AssistantService {
  action triage(problem : String(500) @mandatory) returns {
    trade       : String(10);
    urgency     : String(10);
    summary     : String(200);
    needsReview : Boolean;
    reason      : String;
  };

  action answer(question : String(500) @mandatory) returns {
    answer      : String(1000);
    source      : String(4);
    needsReview : Boolean;
  };
}
