import 'package:flutter/material.dart';
import '../ models/event.dart';


class EventDetailPage extends StatelessWidget {
  final Event event;

  const EventDetailPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(event.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Date: ${event.date}", style: const TextStyle(fontSize: 18)),
            Text("Location: ${event.location}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text(event.description),
          ],
        ),
      ),
    );
  }
}