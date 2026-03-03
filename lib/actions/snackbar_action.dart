import 'package:flutter/material.dart';
import 'action_base.dart';

class SnackbarAction extends ActionBase {
  final BuildContext context;
  final String message;

  SnackbarAction(this.context, this.message);

  @override
  void execute() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}