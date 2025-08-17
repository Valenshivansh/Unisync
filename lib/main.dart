import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'core/routes.dart';
import 'state/ app_state.dart';

void main() {
  runApp(const UniSyncApp());
}

class UniSyncApp extends StatelessWidget {
  const UniSyncApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MaterialApp(
        title: 'UniSync',
        theme: AppTheme.dark,
        initialRoute: Routes.login,
        onGenerateRoute: Routes.onGenerateRoute,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
