import 'package:flutter/material.dart';

class GlobalWsListener extends StatefulWidget {
  final Widget child;
  const GlobalWsListener({super.key, required this.child});

  @override
  State<GlobalWsListener> createState() => _GlobalWsListenerState();
}

class _GlobalWsListenerState extends State<GlobalWsListener> {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
