import '../models/rule.dart';

class AutomationEngine {
  final List<Rule> _rules = [];

  void addRule(Rule rule) {
    _rules.add(rule);

    rule.trigger.start(() {
      if (!rule.enabled) return;

      bool conditionsPassed = true;

      for (var condition in rule.conditions) {
        if (!condition.evaluate()) {
          conditionsPassed = false;
          break;
        }
      }

      if (conditionsPassed) {
        for (var action in rule.actions) {
          action.execute();
        }
      }
    });
  }

  void toggleRule(String id, bool value) {
    for (var rule in _rules) {
      if (rule.id == id) {
        rule.enabled = value;
        break;
      }
    }
  }

  void removeRule(String id) {
    _rules.removeWhere((rule) => rule.id == id);
  }

  List<Rule> get rules => _rules;
}