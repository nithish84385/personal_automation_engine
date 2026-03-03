import 'action_base.dart';
import '../services/log_service.dart';

class LogAction extends ActionBase {
  final String message;

  LogAction(this.message);

  @override
  void execute() {
    LogService().addLog(message);
    print("Action Executed: $message");
  }
}