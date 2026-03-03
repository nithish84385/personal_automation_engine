import 'trigger.dart';

class AppStartTrigger extends Trigger {
  @override
  void start(void Function() onTriggered) {
    // Fires immediately when registered
    onTriggered();
  }

  @override
  void stop() {}
}