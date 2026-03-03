class LogService {
  static final LogService _instance = LogService._internal();
  factory LogService() => _instance;

  LogService._internal();

  final List<String> _logs = [];

  List<String> get logs => _logs;

  void addLog(String message) {
    _logs.add("${DateTime.now()} - $message");
  }
}