import 'package:flutter/material.dart';

import '../services/session_service.dart';
import 'login_screen.dart';
import 'main_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: SessionService().getUsername(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final username = snapshot.data;
        if (username == null || username.isEmpty) {
          return const LoginScreen();
        }

        return MainScreen(username: username);
      },
    );
  }
}
