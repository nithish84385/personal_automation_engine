abstract class Trigger {
  void start(void Function() onTriggered);
  void stop();
}