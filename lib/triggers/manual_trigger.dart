import 'trigger.dart';

class ManualTrigger extends Trigger {
  late void Function() _onTriggered;

  @override
  void start(void Function() onTriggered) {
    _onTriggered = onTriggered;
  }

  void triggerNow() {
    _onTriggered();
  }

  @override
  void stop() {}
}