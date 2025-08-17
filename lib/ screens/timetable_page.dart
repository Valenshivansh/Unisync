import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/ app_state.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Timetable")),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appState.timetable.length,
            itemBuilder: (context, index) {
              final slot = appState.timetable[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    slot.isBreak ? slot.subjectName : slot.subjectName,
                  ),
                  subtitle: slot.isBreak
                      ? const Text("Break")
                      : Text("${slot.startTime} - ${slot.endTime}"),
                  leading: Icon(
                    slot.isBreak ? Icons.restaurant : Icons.schedule,
                    color: slot.isBreak ? Colors.orange : Colors.blue,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
