@requires: 'Dispatcher'
service AssistantService {
  action triage(problem : String(500) @mandatory) returns {
    answer : String;
  };
}
