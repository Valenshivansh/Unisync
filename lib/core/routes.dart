import 'package:flutter/material.dart';
import 'package:unisync/ screens/login_page.dart';
import 'package:unisync/ screens/dashboard_page.dart';
import 'package:unisync/ screens/attendance_page.dart';
import 'package:unisync/ screens/timetable_page.dart';
import 'package:unisync/ screens/events_page.dart';
import 'package:unisync/ screens/event_detail_page.dart';
import 'package:unisync/ models/event.dart';

class Routes {
  static const login = '/';
  static const dashboard = '/dashboard';
  static const attendance = '/attendance';
  static const timetable = '/timetable';
  static const events = '/events';
  static const eventDetail = '/event-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings s) {
    switch (s.name) {
      case login:
        return _slide(LoginPage());
      case dashboard:
        return _fade(const DashboardPage());
      case attendance:
        return _slide(const AttendancePage());
      case timetable:
        return _slide(const TimetablePage());
      case events:
        return _slide(const EventsPage());
      case eventDetail:
        return _slide(EventDetailPage(event: s.arguments as Event));
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('Unknown route'))));
    }
  }

  static PageRouteBuilder _slide(Widget child) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => child,
    transitionsBuilder: (_, anim, __, c) => SlideTransition(position: Tween(begin: const Offset(0, 0.06), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)), child: FadeTransition(opacity: anim, child: c)),
  );
  static PageRouteBuilder _fade(Widget child) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => child,
    transitionsBuilder: (_, anim, __, c) => FadeTransition(opacity: anim, child: c),
  );
}