import 'package:intl/intl.dart';

class Slot {
  final String subjectCode;
  final DateTime start;
  final DateTime end;
  final bool isBreak;
  const Slot({
    required this.subjectCode,
    required this.start,
    required this.end,
    this.isBreak = false,
  });

  String get day => DateFormat('EEEE').format(start);
  String get subjectName => subjectCode;
  String get startTime => DateFormat('HH:mm').format(start);
  String get endTime => DateFormat('HH:mm').format(end);
}
