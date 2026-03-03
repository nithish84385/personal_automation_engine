import 'action_base.dart';

class IncrementAction extends ActionBase {
  final void Function() onIncrement;

  IncrementAction(this.onIncrement);

  @override
  void execute() {
    onIncrement();
  }
}