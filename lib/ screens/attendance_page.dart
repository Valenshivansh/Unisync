import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unisync/state/ app_state.dart';
import 'package:unisync/widgets/glass_card.dart';
import 'package:unisync/widgets/percent_ring.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appState.subjects.length,
            itemBuilder: (context, index) {
              final subject = appState.subjects[index];
              return GlassCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subject.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                subject.code,
                                style: TextStyle(
                                  color: Colors.grey[400],
                                ),
                              ),
                              Text(
                                subject.faculty,
                                style: TextStyle(
                                  color: Colors.grey[400],
                                ),
                              ),
                            ],
                          ),
                        ),
                        PercentRing(
                          percent: subject.attendancePercent,
                          color: subject.attendancePercent >= 0.75
                              ? Colors.green
                              : subject.attendancePercent >= 0.6
                                  ? Colors.orange
                                  : Colors.red,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${subject.attended}/${subject.total} sessions attended',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
