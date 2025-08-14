import 'package:flutter/material.dart';

class ConsultationtrackingScreen extends StatefulWidget {
  const ConsultationtrackingScreen({super.key});

  @override
  State<ConsultationtrackingScreen> createState() =>
      _ConsultationtrackingScreenState();
}

class _ConsultationtrackingScreenState
    extends State<ConsultationtrackingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Consultation Tracking"),
      ),
    );
  }
}
