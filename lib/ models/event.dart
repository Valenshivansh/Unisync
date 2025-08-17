import 'package:intl/intl.dart';

class Event {
  final String id;
  final String title;
  final DateTime dateTime;
  final String bannerPath; // assets path
  final String venue;
  final String organizer;
  final String description;

  Event({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.bannerPath,
    required this.venue,
    required this.organizer,
    required this.description,
  });

  String get date => DateFormat('MMM dd, yyyy').format(dateTime);
  String get location => venue;
}
