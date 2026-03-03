import '../triggers/trigger.dart';
import '../conditions/condition.dart';
import '../actions/action_base.dart';

class Rule {
  final String id;
  String name;
  bool enabled;
  Trigger trigger;
  List<Condition> conditions;
  List<ActionBase> actions;

  Rule({
    required this.id,
    required this.name,
    required this.enabled,
    required this.trigger,
    required this.conditions,
    required this.actions,
  });
}