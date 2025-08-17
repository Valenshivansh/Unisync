import 'package:flutter/material.dart';
import 'package:unisync/ models/ subject.dart';
import 'package:unisync/ models/attendance_session.dart';
import 'package:unisync/ models/event.dart';
import 'package:unisync/ models/timetable.dart';

class AppState extends ChangeNotifier {
  // Sample data - in a real app, this would come from a service or API
  List<Subject> get subjects {
    DateTime base = DateTime.now().subtract(const Duration(days: 14));
    List<AttendanceSession> mk(String code) => List.generate(16, (i) {
      final start = DateTime(
        base.year,
        base.month,
        base.day + i,
        9 + (i % 4),
        0,
      );
      return AttendanceSession(
        start: start,
        end: start.add(const Duration(hours: 1)),
        present: (i % (code.hashCode % 3 + 2)) != 0,
      );
    });

    return [
      Subject(
        code: 'MAT111',
        name: 'Mathematics-II',
        faculty: 'Dr. Rao',
        sessions: mk('M'),
      ),
      Subject(
        code: 'PHY110',
        name: 'Basic Electrical Engineering',
        faculty: 'Prof. Nisha',
        sessions: mk('P'),
      ),
      Subject(
        code: 'CSE110',
        name: 'Basic Engineering Mechanics',
        faculty: 'Dr. Ajay',
        sessions: mk('C'),
      ),
      Subject(
        code: 'ENV106',
        name: 'Environmental Studies 2',
        faculty: 'Prof. Kiran',
        sessions: mk('E'),
      ),
      Subject(
        code: 'FOL103',
        name: 'French Grammar',
        faculty: 'Mme. Léa',
        sessions: mk('F'),
      ),
      Subject(
        code: 'CHE112',
        name: 'General Chemistry',
        faculty: 'Dr. Mehta',
        sessions: mk('H'),
      ),
      Subject(
        code: 'INL106',
        name: 'History & Culture of Punjab',
        faculty: 'Prof. Singh',
        sessions: mk('I'),
      ),
    ];
  }

  List<Slot> get timetable {
    DateTime d = DateTime.now();
    DateTime base = DateTime(d.year, d.month, d.day, 9, 0);
    List<String> order = [
      'MAT111',
      'PHY110',
      'ENV106',
      'FOL103',
      'CHE112',
      'INL106',
    ];
    return [
      Slot(
        subjectCode: order[0],
        start: base,
        end: base.add(const Duration(hours: 1)),
      ),
      Slot(
        subjectCode: order[1],
        start: base.add(const Duration(hours: 1)),
        end: base.add(const Duration(hours: 2)),
      ),
      Slot(
        subjectCode: 'LUNCH',
        start: base.add(const Duration(hours: 2)),
        end: base.add(const Duration(hours: 3)),
        isBreak: true,
      ),
      Slot(
        subjectCode: order[2],
        start: base.add(const Duration(hours: 3)),
        end: base.add(const Duration(hours: 4)),
      ),
      Slot(
        subjectCode: order[3],
        start: base.add(const Duration(hours: 4)),
        end: base.add(const Duration(hours: 5)),
      ),
    ];
  }

  List<Event> get events => [
    Event(
      id: '1',
      title: 'Workshop on AI',
      dateTime: DateTime.now().add(const Duration(days: 2, hours: 15)),
      bannerPath: 'assets/img/ai.jpg',
      venue: 'Auditorium A',
      organizer: 'Dept. of CSE',
      description: 'Hands-on session on modern AI tooling.',
    ),
    Event(
      id: '2',
      title: 'Literature Meetup',
      dateTime: DateTime.now().add(const Duration(days: 4, hours: 11)),
      bannerPath: 'assets/img/lit.jpg',
      venue: 'Hall 2',
      organizer: 'Arts Club',
      description: 'Poetry readings and discussion.',
    ),
  ];

  Subject? get currentSubject {
    final subs = subjects;
    final slots = timetable.where((s) => !s.isBreak).toList();
    final now = DateTime.now();

    for (final s in slots) {
      if (now.isAfter(s.start) && now.isBefore(s.end)) {
        return subs.firstWhere(
          (x) => x.code == s.subjectCode,
          orElse: () => subs.first,
        );
      }
    }

    // fallback to next slot
    for (final s in slots) {
      if (now.isBefore(s.start)) {
        return subs.firstWhere(
          (x) => x.code == s.subjectCode,
          orElse: () => subs.first,
        );
      }
    }
    return subs.first;
  }
}
