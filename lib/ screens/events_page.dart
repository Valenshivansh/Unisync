import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/ app_state.dart';
import '../core/routes.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Events")),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appState.events.length,
            itemBuilder: (context, index) {
              final event = appState.events[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(event.title),
                  subtitle: Text("${event.date} - ${event.location}"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      Routes.eventDetail,
                      arguments: event,
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
