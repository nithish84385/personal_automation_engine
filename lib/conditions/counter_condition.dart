import 'condition.dart';

class CounterCondition extends Condition {
  final int Function() getCurrentValue;
  final int requiredValue;

  CounterCondition({
    required this.getCurrentValue,
    required this.requiredValue,
  });

  @override
  bool evaluate() {
    return getCurrentValue() > requiredValue;
  }
}