import 'package:flutter/material.dart';
import '../engine/automation_engine.dart';
import '../models/rule.dart';
import '../triggers/manual_trigger.dart';
import '../triggers/time_trigger.dart';
import '../triggers/app_start_trigger.dart';
import '../actions/log_action.dart';
import '../actions/increment_action.dart';
import '../actions/snackbar_action.dart';
import '../services/log_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AutomationEngine engine = AutomationEngine();

  late ManualTrigger manualTrigger;

  int counter = 0;
  bool colorToggle = false;
  int ruleCounter = 4; // For new rule IDs

  @override
  void initState() {
    super.initState();

    manualTrigger = ManualTrigger();

    engine.addRule(
      Rule(
        id: "1",
        name: "Manual Increment Rule",
        enabled: true,
        trigger: manualTrigger,
        conditions: [],
        actions: [
          IncrementAction(() {
            setState(() {
              counter++;
            });
          }),
          LogAction("Manual rule executed"),
        ],
      ),
    );

    engine.addRule(
      Rule(
        id: "2",
        name: "Time Snackbar Rule (5 sec)",
        enabled: true,
        trigger: TimeTrigger(const Duration(seconds: 5)),
        conditions: [],
        actions: [
          SnackbarAction(context, "Time rule fired!"),
          LogAction("Time rule executed"),
        ],
      ),
    );

    engine.addRule(
      Rule(
        id: "3",
        name: "App Start Color Toggle Rule",
        enabled: true,
        trigger: AppStartTrigger(),
        conditions: [],
        actions: [
          IncrementAction(() {
            setState(() {
              colorToggle = !colorToggle;
            });
          }),
          LogAction("App start rule executed"),
        ],
      ),
    );
  }

  void addSimpleRule() {
    engine.addRule(
      Rule(
        id: ruleCounter.toString(),
        name: "New Manual Rule $ruleCounter",
        enabled: true,
        trigger: ManualTrigger(),
        conditions: [],
        actions: [
          LogAction("New manual rule executed"),
        ],
      ),
    );

    ruleCounter++;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorToggle ? Colors.blue[50] : Colors.white,
      appBar: AppBar(
        title: const Text('Automation Rules'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: addSimpleRule,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          Text(
            "Counter: $counter",
            style: const TextStyle(fontSize: 20),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              manualTrigger.triggerNow();
            },
            child: const Text("Trigger Manual Rule"),
          ),

          const Divider(),

          const Text(
            "Rules",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          Expanded(
            flex: 1,
            child: ListView.builder(
              itemCount: engine.rules.length,
              itemBuilder: (context, index) {
                final rule = engine.rules[index];
                return ListTile(
                  title: Text(rule.name),
                  leading: Switch(
                    value: rule.enabled,
                    onChanged: (value) {
                      setState(() {
                        engine.toggleRule(rule.id, value);
                      });
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        engine.removeRule(rule.id);
                      });
                    },
                  ),
                );
              },
            ),
          ),

          const Divider(),

          const Text(
            "Execution Logs",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          Expanded(
            flex: 1,
            child: ListView.builder(
              itemCount: LogService().logs.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(LogService().logs[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}