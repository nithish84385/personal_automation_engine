import 'dart:async';
import 'trigger.dart';

class TimeTrigger extends Trigger {
  final Duration interval;
  Timer? _timer;

  TimeTrigger(this.interval);

  @override
  void start(void Function() onTriggered) {
    _timer = Timer.periodic(interval, (timer) {
      onTriggered();
    });
  }

  @override
  void stop() {
    _timer?.cancel();
  }
}