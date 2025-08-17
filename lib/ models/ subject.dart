import 'attendance_session.dart';

class Subject {
  final String code;
  final String name;
  final String faculty;
  final List<AttendanceSession> sessions;

  Subject({
    required this.code,
    required this.name,
    required this.faculty,
    required this.sessions,
  });

  int get attended => sessions.where((s) => s.present).length;
  int get total => sessions.length;
  double get percent => total == 0 ? 0 : (attended / total) * 100.0;
  double get attendancePercent =>
      percent / 100.0; // Convert to 0-1 range for PercentRing
}
