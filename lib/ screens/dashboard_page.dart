import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unisync/state/ app_state.dart';
import 'package:unisync/core/routes.dart';
import 'package:unisync/widgets/glass_card.dart';
import 'package:unisync/widgets/percent_ring.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final firstSubject = appState.subjects.isNotEmpty
              ? appState.subjects.first
              : null;

          return GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(16),
            childAspectRatio: 1.1,
            children: [
              GlassCard(
                onTap: () => Navigator.pushNamed(context, Routes.attendance),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (firstSubject != null)
                      PercentRing(
                        percent: firstSubject.attendancePercent,
                        color: Colors.green,
                      )
                    else
                      const Icon(
                        Icons.assessment,
                        size: 40,
                        color: Colors.green,
                      ),
                    const SizedBox(height: 10),
                    const Text("Attendance"),
                  ],
                ),
              ),
              GlassCard(
                onTap: () => Navigator.pushNamed(context, Routes.timetable),
                child: const Center(child: Text("Timetable")),
              ),
              GlassCard(
                onTap: () => Navigator.pushNamed(context, Routes.events),
                child: const Center(child: Text("Events")),
              ),
            ],
          );
        },
      ),
    );
  }
}
